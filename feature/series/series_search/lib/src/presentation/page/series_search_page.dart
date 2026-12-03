// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:series_search/src/domain/model/run.dart';
import 'package:series_search/src/domain/model/run_facets.dart';
import 'package:series_search/src/l10n/series_search_l10n.dart';
import 'package:series_search/src/presentation/bloc/series_search_bloc.dart';
import 'package:series_search/src/presentation/widget/empty_search_message.dart';
import 'package:series_search/src/presentation/widget/failure_message.dart';
import 'package:series_search/src/presentation/widget/run_result_tile.dart';
import 'package:series_search/src/presentation/widget/search_facets.dart';
import 'package:series_search/src/presentation/widget/search_history_view.dart';

/// Key of the search field, for tests.
const searchFieldKey = ValueKey<String>('series_search.field');

/// Key of the results list, for tests.
const searchResultsKey = ValueKey<String>('series_search.results');

/// The search page: provides its bloc and nothing else (Tide).
class SeriesSearchPage extends StatelessWidget {
  const SeriesSearchPage({this.initialQuery, super.key});

  /// The text the field starts with (the flow's argument).
  final String? initialQuery;

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (context) => context.di<SeriesSearchBloc>(),
    child: _SeriesSearchPageContent(initialQuery: initialQuery),
  );
}

/// The field, the facets, then each bloc state mapped to UI. Stateful only
/// for the field's controller: the text lives in the field, what it found in
/// the bloc.
class _SeriesSearchPageContent extends StatefulWidget {
  const _SeriesSearchPageContent({this.initialQuery});

  final String? initialQuery;

  @override
  State<_SeriesSearchPageContent> createState() =>
      _SeriesSearchPageContentState();
}

class _SeriesSearchPageContentState extends State<_SeriesSearchPageContent> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialQuery,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changed(String text) => context.read<SeriesSearchBloc>().add(
    SeriesSearchEvent.queryChanged(text),
  );

  /// A recent search goes back into the field and is searched at once.
  void _searchAgain(String query) {
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    context.read<SeriesSearchBloc>().add(
      SeriesSearchEvent.submitted(query),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesSearchL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<SeriesSearchBloc>();
    void retry() => bloc.add(const SeriesSearchEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.seriesSearchTitle,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              McSpacing.lg,
              McSpacing.sm,
              McSpacing.lg,
              McSpacing.sm,
            ),
            child: McSearchField(
              key: searchFieldKey,
              controller: _controller,
              label: l10n.seriesSearchFieldLabel,
              clearLabel: l10n.seriesSearchClearQuery,
              onChanged: _changed,
              // The keyboard's Search key: search now, not after the
              // debounce.
              onSubmitted: (text) => bloc.add(
                SeriesSearchEvent.submitted(text),
              ),
              // Opened to type: the keyboard comes up. Opened with a query
              // (a link): the results are what the user came for.
              autofocus: widget.initialQuery == null,
            ),
          ),
          BlocBuilder<SeriesSearchBloc, SeriesSearchState>(
            // The facets stay mounted (and keep their scroll position)
            // while a search goes from searching to results and back.
            buildWhen: (before, after) => _facetsOf(before) != _facetsOf(after),
            builder: (context, state) {
              final facets = _facetsOf(state);
              return facets == null
                  ? const SizedBox.shrink()
                  : SearchFacets(facets: facets);
            },
          ),
          Expanded(
            child: BlocBuilder<SeriesSearchBloc, SeriesSearchState>(
              builder: (context, state) => state.when(
                idle: (history, clearFailed) => SearchHistoryView(
                  history: history,
                  clearFailed: clearFailed,
                  onPick: _searchAgain,
                ),
                searching: (_, _) =>
                    McLoading(semanticLabel: l10n.seriesSearchSearching),
                // A new query or new facets start a new list: keyed by them,
                // it starts at the top instead of keeping the old scroll
                // position (which would be past the load-more threshold and
                // ask for page 2 at once).
                results: (query, page, facets) => KeyedSubtree(
                  key: ValueKey((query, facets)),
                  child: McPagedList<Run>(
                    key: searchResultsKey,
                    state: page,
                    padding: EdgeInsets.zero,
                    separator: const SizedBox.shrink(),
                    itemBuilder: (context, run, _) => RunResultTile(run: run),
                    onLoadMore: () =>
                        bloc.add(const SeriesSearchEvent.loadMore()),
                    onRetry: retry,
                    onRefresh: () {
                      final done = Completer<void>();
                      bloc.add(SeriesSearchEvent.refresh(done));
                      return done.future;
                    },
                    emptyTitle: l10n.seriesSearchEmptyTitle,
                    emptyMessage: emptySearchMessage(l10n, query),
                    errorTitle: l10n.seriesSearchErrorTitle,
                    footerErrorMessage: l10n.seriesSearchLoadMoreFailed,
                    retryLabel: core.commonRetry,
                    loadingLabel: l10n.seriesSearchLoading,
                  ),
                ),
                empty: (query, facets) => McEmptyView(
                  title: l10n.seriesSearchEmptyTitle,
                  message: emptySearchMessage(l10n, query),
                ),
                failure: (_, _, error, _) => McErrorView(
                  title: l10n.seriesSearchErrorTitle,
                  message: failureMessage(error, core),
                  retryLabel: core.commonRetry,
                  onRetry: retry,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The facets a search shows, null while the recent searches show.
  static RunFacets? _facetsOf(SeriesSearchState state) => state.when(
    idle: (_, _) => null,
    searching: (_, facets) => facets,
    results: (_, _, facets) => facets,
    empty: (_, facets) => facets,
    failure: (_, facets, _, _) => facets,
  );
}

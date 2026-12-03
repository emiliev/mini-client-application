// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:comics_search/src/domain/model/issue.dart';
import 'package:comics_search/src/domain/model/issue_facets.dart';
import 'package:comics_search/src/l10n/comics_search_l10n.dart';
import 'package:comics_search/src/presentation/bloc/comics_search_bloc.dart';
import 'package:comics_search/src/presentation/widget/empty_search_message.dart';
import 'package:comics_search/src/presentation/widget/failure_message.dart';
import 'package:comics_search/src/presentation/widget/issue_result_tile.dart';
import 'package:comics_search/src/presentation/widget/search_facets.dart';
import 'package:comics_search/src/presentation/widget/search_history_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the search field, for tests.
const searchFieldKey = ValueKey<String>('comics_search.field');

/// Key of the results list, for tests.
const searchResultsKey = ValueKey<String>('comics_search.results');

/// The search page: provides its bloc and nothing else (Tide).
class ComicsSearchPage extends StatelessWidget {
  const ComicsSearchPage({this.initialQuery, super.key});

  /// The text the field starts with (the flow's argument).
  final String? initialQuery;

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (context) => context.di<ComicsSearchBloc>(),
    child: _ComicsSearchPageContent(initialQuery: initialQuery),
  );
}

/// The field, the facets, then each bloc state mapped to UI. Stateful only
/// for the field's controller: the text lives in the field, what it found in
/// the bloc.
class _ComicsSearchPageContent extends StatefulWidget {
  const _ComicsSearchPageContent({this.initialQuery});

  final String? initialQuery;

  @override
  State<_ComicsSearchPageContent> createState() =>
      _ComicsSearchPageContentState();
}

class _ComicsSearchPageContentState extends State<_ComicsSearchPageContent> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialQuery,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changed(String text) => context.read<ComicsSearchBloc>().add(
    ComicsSearchEvent.queryChanged(text),
  );

  /// A recent search goes back into the field and is searched at once.
  void _searchAgain(String query) {
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    context.read<ComicsSearchBloc>().add(
      ComicsSearchEvent.submitted(query),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsSearchL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<ComicsSearchBloc>();
    void retry() => bloc.add(const ComicsSearchEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.comicsSearchTitle,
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
              label: l10n.comicsSearchFieldLabel,
              clearLabel: l10n.comicsSearchClearQuery,
              onChanged: _changed,
              // The keyboard's Search key: search now, not after the
              // debounce.
              onSubmitted: (text) => bloc.add(
                ComicsSearchEvent.submitted(text),
              ),
              // Opened to type: the keyboard comes up. Opened with a query
              // (a link): the results are what the user came for.
              autofocus: widget.initialQuery == null,
            ),
          ),
          BlocBuilder<ComicsSearchBloc, ComicsSearchState>(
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
            child: BlocBuilder<ComicsSearchBloc, ComicsSearchState>(
              builder: (context, state) => state.when(
                idle: (history, clearFailed) => SearchHistoryView(
                  history: history,
                  clearFailed: clearFailed,
                  onPick: _searchAgain,
                ),
                searching: (_, _) =>
                    McLoading(semanticLabel: l10n.comicsSearchSearching),
                // A new query or new facets start a new list: keyed by them,
                // it starts at the top instead of keeping the old scroll
                // position (which would be past the load-more threshold and
                // ask for page 2 at once).
                results: (query, page, facets) => KeyedSubtree(
                  key: ValueKey((query, facets)),
                  child: McPagedList<Issue>(
                    key: searchResultsKey,
                    state: page,
                    padding: EdgeInsets.zero,
                    separator: const SizedBox.shrink(),
                    itemBuilder: (context, issue, _) =>
                        IssueResultTile(issue: issue),
                    onLoadMore: () =>
                        bloc.add(const ComicsSearchEvent.loadMore()),
                    onRetry: retry,
                    onRefresh: () {
                      final done = Completer<void>();
                      bloc.add(ComicsSearchEvent.refresh(done));
                      return done.future;
                    },
                    emptyTitle: l10n.comicsSearchEmptyTitle,
                    emptyMessage: emptySearchMessage(l10n, query),
                    errorTitle: l10n.comicsSearchErrorTitle,
                    footerErrorMessage: l10n.comicsSearchLoadMoreFailed,
                    retryLabel: core.commonRetry,
                    loadingLabel: l10n.comicsSearchLoading,
                  ),
                ),
                empty: (query, facets) => McEmptyView(
                  title: l10n.comicsSearchEmptyTitle,
                  message: emptySearchMessage(l10n, query),
                ),
                failure: (_, _, error, _) => McErrorView(
                  title: l10n.comicsSearchErrorTitle,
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
  static IssueFacets? _facetsOf(ComicsSearchState state) => state.when(
    idle: (_, _) => null,
    searching: (_, facets) => facets,
    results: (_, _, facets) => facets,
    empty: (_, facets) => facets,
    failure: (_, facets, _, _) => facets,
  );
}

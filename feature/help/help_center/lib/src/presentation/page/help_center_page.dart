// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_center/src/domain/model/topic.dart';
import 'package:help_center/src/domain/model/topic_facets.dart';
import 'package:help_center/src/l10n/help_center_l10n.dart';
import 'package:help_center/src/presentation/bloc/help_center_bloc.dart';
import 'package:help_center/src/presentation/widget/empty_search_message.dart';
import 'package:help_center/src/presentation/widget/failure_message.dart';
import 'package:help_center/src/presentation/widget/search_facets.dart';
import 'package:help_center/src/presentation/widget/search_history_view.dart';
import 'package:help_center/src/presentation/widget/topic_result_tile.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the search field, for tests.
const searchFieldKey = ValueKey<String>('help_center.field');

/// Key of the results list, for tests.
const searchResultsKey = ValueKey<String>('help_center.results');

/// The search page: provides its bloc and nothing else (Tide).
class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({this.initialQuery, super.key});

  /// The text the field starts with (the flow's argument).
  final String? initialQuery;

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (context) => context.di<HelpCenterBloc>(),
    child: _HelpCenterPageContent(initialQuery: initialQuery),
  );
}

/// The field, the facets, then each bloc state mapped to UI. Stateful only
/// for the field's controller: the text lives in the field, what it found in
/// the bloc.
class _HelpCenterPageContent extends StatefulWidget {
  const _HelpCenterPageContent({this.initialQuery});

  final String? initialQuery;

  @override
  State<_HelpCenterPageContent> createState() => _HelpCenterPageContentState();
}

class _HelpCenterPageContentState extends State<_HelpCenterPageContent> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialQuery,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changed(String text) => context.read<HelpCenterBloc>().add(
    HelpCenterEvent.queryChanged(text),
  );

  /// A recent search goes back into the field and is searched at once.
  void _searchAgain(String query) {
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    context.read<HelpCenterBloc>().add(
      HelpCenterEvent.submitted(query),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HelpCenterL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<HelpCenterBloc>();
    void retry() => bloc.add(const HelpCenterEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.helpCenterTitle,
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
              label: l10n.helpCenterFieldLabel,
              clearLabel: l10n.helpCenterClearQuery,
              onChanged: _changed,
              // The keyboard's Search key: search now, not after the
              // debounce.
              onSubmitted: (text) => bloc.add(
                HelpCenterEvent.submitted(text),
              ),
              // Opened to type: the keyboard comes up. Opened with a query
              // (a link): the results are what the user came for.
              autofocus: widget.initialQuery == null,
            ),
          ),
          BlocBuilder<HelpCenterBloc, HelpCenterState>(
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
            child: BlocBuilder<HelpCenterBloc, HelpCenterState>(
              builder: (context, state) => state.when(
                idle: (history, clearFailed) => SearchHistoryView(
                  history: history,
                  clearFailed: clearFailed,
                  onPick: _searchAgain,
                ),
                searching: (_, _) =>
                    McLoading(semanticLabel: l10n.helpCenterSearching),
                // A new query or new facets start a new list: keyed by them,
                // it starts at the top instead of keeping the old scroll
                // position (which would be past the load-more threshold and
                // ask for page 2 at once).
                results: (query, page, facets) => KeyedSubtree(
                  key: ValueKey((query, facets)),
                  child: McPagedList<Topic>(
                    key: searchResultsKey,
                    state: page,
                    padding: EdgeInsets.zero,
                    separator: const SizedBox.shrink(),
                    itemBuilder: (context, topic, _) =>
                        TopicResultTile(topic: topic),
                    onLoadMore: () =>
                        bloc.add(const HelpCenterEvent.loadMore()),
                    onRetry: retry,
                    onRefresh: () {
                      final done = Completer<void>();
                      bloc.add(HelpCenterEvent.refresh(done));
                      return done.future;
                    },
                    emptyTitle: l10n.helpCenterEmptyTitle,
                    emptyMessage: emptySearchMessage(l10n, query),
                    errorTitle: l10n.helpCenterErrorTitle,
                    footerErrorMessage: l10n.helpCenterLoadMoreFailed,
                    retryLabel: core.commonRetry,
                    loadingLabel: l10n.helpCenterLoading,
                  ),
                ),
                empty: (query, facets) => McEmptyView(
                  title: l10n.helpCenterEmptyTitle,
                  message: emptySearchMessage(l10n, query),
                ),
                failure: (_, _, error, _) => McErrorView(
                  title: l10n.helpCenterErrorTitle,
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
  static TopicFacets? _facetsOf(HelpCenterState state) => state.when(
    idle: (_, _) => null,
    searching: (_, facets) => facets,
    results: (_, _, facets) => facets,
    empty: (_, facets) => facets,
    failure: (_, facets, _, _) => facets,
  );
}

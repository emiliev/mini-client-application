// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/l10n/help_glossary_l10n.dart';
import 'package:help_glossary/src/presentation/bloc/help_glossary_bloc.dart';
import 'package:help_glossary/src/presentation/widget/failure_message.dart';
import 'package:help_glossary/src/presentation/widget/term_tile.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the terms grid, for tests.
const termsGridKey = ValueKey<String>('help_glossary.grid');

/// The list page: provides its bloc and nothing else (Tide).
class HelpGlossaryPage extends StatelessWidget {
  const HelpGlossaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<HelpGlossaryBloc>(),
      child: const _HelpGlossaryPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _HelpGlossaryPageContent extends StatelessWidget {
  const _HelpGlossaryPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = HelpGlossaryL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<HelpGlossaryBloc>();
    void retry() => bloc.add(const HelpGlossaryEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.helpGlossaryTitle,
      ),
      body: BlocBuilder<HelpGlossaryBloc, HelpGlossaryState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.helpGlossaryLoading),
          failure: (error, _) => McErrorView(
            title: l10n.helpGlossaryErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Term>(
            key: termsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, term, _) => TermTile(term: term),
            onLoadMore: () => bloc.add(const HelpGlossaryEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(HelpGlossaryEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.helpGlossaryEmptyTitle,
            emptyMessage: l10n.helpGlossaryEmptyMessage,
            errorTitle: l10n.helpGlossaryErrorTitle,
            footerErrorMessage: l10n.helpGlossaryLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.helpGlossaryLoading,
          ),
        ),
      ),
    );
  }
}

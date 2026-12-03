// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:creators_bibliography/src/domain/model/issue.dart';
import 'package:creators_bibliography/src/l10n/creators_bibliography_l10n.dart';
import 'package:creators_bibliography/src/presentation/bloc/creators_bibliography_bloc.dart';
import 'package:creators_bibliography/src/presentation/widget/failure_message.dart';
import 'package:creators_bibliography/src/presentation/widget/issue_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the issues grid, for tests.
const issuesGridKey = ValueKey<String>('creators_bibliography.grid');

/// The list page: provides its bloc and nothing else (Tide).
class CreatorsBibliographyPage extends StatelessWidget {
  const CreatorsBibliographyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<CreatorsBibliographyBloc>(),
      child: const _CreatorsBibliographyPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _CreatorsBibliographyPageContent extends StatelessWidget {
  const _CreatorsBibliographyPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CreatorsBibliographyL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<CreatorsBibliographyBloc>();
    void retry() => bloc.add(const CreatorsBibliographyEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.creatorsBibliographyTitle,
      ),
      body: BlocBuilder<CreatorsBibliographyBloc, CreatorsBibliographyState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.creatorsBibliographyLoading),
          failure: (error, _) => McErrorView(
            title: l10n.creatorsBibliographyErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Issue>(
            key: issuesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, issue, _) => IssueTile(issue: issue),
            onLoadMore: () =>
                bloc.add(const CreatorsBibliographyEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(CreatorsBibliographyEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.creatorsBibliographyEmptyTitle,
            emptyMessage: l10n.creatorsBibliographyEmptyMessage,
            errorTitle: l10n.creatorsBibliographyErrorTitle,
            footerErrorMessage: l10n.creatorsBibliographyLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.creatorsBibliographyLoading,
          ),
        ),
      ),
    );
  }
}

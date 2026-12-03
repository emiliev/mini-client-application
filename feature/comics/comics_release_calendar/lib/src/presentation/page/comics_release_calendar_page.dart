// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/l10n/comics_release_calendar_l10n.dart';
import 'package:comics_release_calendar/src/presentation/bloc/comics_release_calendar_bloc.dart';
import 'package:comics_release_calendar/src/presentation/widget/failure_message.dart';
import 'package:comics_release_calendar/src/presentation/widget/release_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the releases grid, for tests.
const releasesGridKey = ValueKey<String>('comics_release_calendar.grid');

/// The list page: provides its bloc and nothing else (Tide).
class ComicsReleaseCalendarPage extends StatelessWidget {
  const ComicsReleaseCalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<ComicsReleaseCalendarBloc>(),
      child: const _ComicsReleaseCalendarPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _ComicsReleaseCalendarPageContent extends StatelessWidget {
  const _ComicsReleaseCalendarPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsReleaseCalendarL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<ComicsReleaseCalendarBloc>();
    void retry() => bloc.add(const ComicsReleaseCalendarEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.comicsReleaseCalendarTitle,
      ),
      body: BlocBuilder<ComicsReleaseCalendarBloc, ComicsReleaseCalendarState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.comicsReleaseCalendarLoading),
          failure: (error, _) => McErrorView(
            title: l10n.comicsReleaseCalendarErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Release>(
            key: releasesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, release, _) => ReleaseTile(release: release),
            onLoadMore: () =>
                bloc.add(const ComicsReleaseCalendarEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(ComicsReleaseCalendarEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.comicsReleaseCalendarEmptyTitle,
            emptyMessage: l10n.comicsReleaseCalendarEmptyMessage,
            errorTitle: l10n.comicsReleaseCalendarErrorTitle,
            footerErrorMessage: l10n.comicsReleaseCalendarLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.comicsReleaseCalendarLoading,
          ),
        ),
      ),
    );
  }
}

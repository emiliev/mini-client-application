// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/l10n/notifications_inbox_l10n.dart';
import 'package:notifications_inbox/src/presentation/bloc/notifications_inbox_bloc.dart';
import 'package:notifications_inbox/src/presentation/widget/alert_tile.dart';
import 'package:notifications_inbox/src/presentation/widget/failure_message.dart';

/// Key of the alerts grid, for tests.
const alertsGridKey = ValueKey<String>('notifications_inbox.grid');

/// The list page: provides its bloc and nothing else (Tide).
class NotificationsInboxPage extends StatelessWidget {
  const NotificationsInboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<NotificationsInboxBloc>(),
      child: const _NotificationsInboxPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _NotificationsInboxPageContent extends StatelessWidget {
  const _NotificationsInboxPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = NotificationsInboxL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<NotificationsInboxBloc>();
    void retry() => bloc.add(const NotificationsInboxEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.notificationsInboxTitle,
      ),
      body: BlocBuilder<NotificationsInboxBloc, NotificationsInboxState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.notificationsInboxLoading),
          failure: (error, _) => McErrorView(
            title: l10n.notificationsInboxErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Alert>(
            key: alertsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, alert, _) => AlertTile(alert: alert),
            onLoadMore: () =>
                bloc.add(const NotificationsInboxEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(NotificationsInboxEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.notificationsInboxEmptyTitle,
            emptyMessage: l10n.notificationsInboxEmptyMessage,
            errorTitle: l10n.notificationsInboxErrorTitle,
            footerErrorMessage: l10n.notificationsInboxLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.notificationsInboxLoading,
          ),
        ),
      ),
    );
  }
}

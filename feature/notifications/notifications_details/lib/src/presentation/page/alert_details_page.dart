import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:notifications_details/src/domain/model/alert.dart';
import 'package:notifications_details/src/l10n/notifications_details_l10n.dart';
import 'package:notifications_details/src/presentation/bloc/alert_details_bloc.dart';
import 'package:notifications_details/src/presentation/bloc/alert_favourite_bloc.dart';
import 'package:notifications_details/src/presentation/widget/failure_message.dart';
import 'package:notifications_details/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const alertDetailsBodyKey = ValueKey<String>('notifications_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class AlertDetailsPage extends StatelessWidget {
  const AlertDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<AlertDetailsBloc>()),
        BlocProvider(create: (context) => context.di<AlertFavouriteBloc>()),
      ],
      child: const _AlertDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _AlertDetailsPageContent extends StatelessWidget {
  const _AlertDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = NotificationsDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<AlertDetailsBloc, AlertDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (alert) => alert.headline,
            orElse: () => l10n.notificationsDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.notificationsDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.notificationsDetailsNotFoundTitle,
            message: l10n.notificationsDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.notificationsDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<AlertDetailsBloc>().add(
              const AlertDetailsEvent.load(),
            ),
          ),
          success: (alert) => _Sections(alert: alert),
        ),
      ),
    );
  }
}

/// The loaded alert, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.alert});

  final Alert alert;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: alertDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}

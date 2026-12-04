import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:system_status/src/domain/model/service.dart';
import 'package:system_status/src/l10n/system_status_l10n.dart';
import 'package:system_status/src/presentation/bloc/service_details_bloc.dart';
import 'package:system_status/src/presentation/bloc/service_favourite_bloc.dart';
import 'package:system_status/src/presentation/widget/failure_message.dart';
import 'package:system_status/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const serviceDetailsBodyKey = ValueKey<String>('system_status.body');

/// The details page: provides its blocs and nothing else (Tide).
class ServiceDetailsPage extends StatelessWidget {
  const ServiceDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<ServiceDetailsBloc>()),
        BlocProvider(create: (context) => context.di<ServiceFavouriteBloc>()),
      ],
      child: const _ServiceDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _ServiceDetailsPageContent extends StatelessWidget {
  const _ServiceDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SystemStatusL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<ServiceDetailsBloc, ServiceDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (service) => service.name,
            orElse: () => l10n.systemStatusTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.systemStatusLoading),
          notFound: () => McEmptyView(
            title: l10n.systemStatusNotFoundTitle,
            message: l10n.systemStatusNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.systemStatusErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<ServiceDetailsBloc>().add(
              const ServiceDetailsEvent.load(),
            ),
          ),
          success: (service) => _Sections(service: service),
        ),
      ),
    );
  }
}

/// The loaded service, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.service});

  final Service service;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: serviceDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}

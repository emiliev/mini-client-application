import 'package:events_details/src/domain/model/event.dart';
import 'package:events_details/src/l10n/events_details_l10n.dart';
import 'package:events_details/src/presentation/bloc/event_details_bloc.dart';
import 'package:events_details/src/presentation/bloc/event_favourite_bloc.dart';
import 'package:events_details/src/presentation/widget/failure_message.dart';
import 'package:events_details/src/presentation/widget/favourite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const eventDetailsBodyKey = ValueKey<String>('events_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class EventDetailsPage extends StatelessWidget {
  const EventDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<EventDetailsBloc>()),
        BlocProvider(create: (context) => context.di<EventFavouriteBloc>()),
      ],
      child: const _EventDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _EventDetailsPageContent extends StatelessWidget {
  const _EventDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = EventsDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<EventDetailsBloc, EventDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (event) => event.name,
            orElse: () => l10n.eventsDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.eventsDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.eventsDetailsNotFoundTitle,
            message: l10n.eventsDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.eventsDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<EventDetailsBloc>().add(
              const EventDetailsEvent.load(),
            ),
          ),
          success: (event) => _Sections(event: event),
        ),
      ),
    );
  }
}

/// The loaded event, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: eventDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}

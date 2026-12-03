import 'package:events_participants/src/domain/model/event.dart';
import 'package:events_participants/src/l10n/events_participants_l10n.dart';
import 'package:events_participants/src/presentation/bloc/event_details_bloc.dart';
import 'package:events_participants/src/presentation/bloc/event_favourite_bloc.dart';
import 'package:events_participants/src/presentation/widget/failure_message.dart';
import 'package:events_participants/src/presentation/widget/favourite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const eventDetailsBodyKey = ValueKey<String>('events_participants.body');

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
    final l10n = EventsParticipantsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<EventDetailsBloc, EventDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (event) => event.name,
            orElse: () => l10n.eventsParticipantsTitle,
          ),
        ),
        body: state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.eventsParticipantsLoading),
          notFound: () => McEmptyView(
            title: l10n.eventsParticipantsNotFoundTitle,
            message: l10n.eventsParticipantsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.eventsParticipantsErrorTitle,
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

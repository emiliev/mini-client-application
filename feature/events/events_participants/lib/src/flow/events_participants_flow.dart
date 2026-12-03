// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_participants/src/di/di_initializer.dart';
import 'package:events_participants/src/di/flow_scope.dart';
import 'package:events_participants/src/domain/model/event_id.dart';
import 'package:events_participants/src/flow/events_participants_flow_state.dart';
import 'package:events_participants/src/l10n/events_participants_l10n.dart';
import 'package:events_participants/src/navigator/events_participants_navigator.dart';
import 'package:events_participants/src/presentation/page/event_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): one event's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [eventId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [eventId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class EventsParticipantsFlow extends StatelessWidget {
  const EventsParticipantsFlow({
    required this.navigator,
    required this.eventId,
    super.key,
  });

  final EventsParticipantsNavigator navigator;

  /// The event to show.
  final EventId eventId;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<EventsParticipantsFlowState>(
        key: ValueKey(eventId),
        flowInitializer: const EventsParticipantsDIInitializer(),
        rootImports: eventsParticipantsRootImports,
        provide: (scope) =>
            scope.registerSingleton<EventsParticipantsNavigator>(navigator),
        localizationsDelegates: const [EventsParticipantsL10n.delegate],
        state: EventsParticipantsFlowState(eventId: eventId),
        onGeneratePages: (state) => [
          McFlowPage(
            name: 'details',
            arguments: state.eventId,
            child: const EventDetailsPage(),
          ),
        ],
      );
}

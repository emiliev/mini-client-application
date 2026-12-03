// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_details/src/di/di_initializer.dart';
import 'package:events_details/src/di/flow_scope.dart';
import 'package:events_details/src/domain/model/event_id.dart';
import 'package:events_details/src/flow/events_details_flow_state.dart';
import 'package:events_details/src/l10n/events_details_l10n.dart';
import 'package:events_details/src/navigator/events_details_navigator.dart';
import 'package:events_details/src/presentation/page/event_details_page.dart';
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
class EventsDetailsFlow extends StatelessWidget {
  const EventsDetailsFlow({
    required this.navigator,
    required this.eventId,
    super.key,
  });

  final EventsDetailsNavigator navigator;

  /// The event to show.
  final EventId eventId;

  @override
  Widget build(BuildContext context) => FeatureFlow<EventsDetailsFlowState>(
    key: ValueKey(eventId),
    flowInitializer: const EventsDetailsDIInitializer(),
    rootImports: eventsDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<EventsDetailsNavigator>(navigator),
    localizationsDelegates: const [EventsDetailsL10n.delegate],
    state: EventsDetailsFlowState(eventId: eventId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.eventId,
        child: const EventDetailsPage(),
      ),
    ],
  );
}

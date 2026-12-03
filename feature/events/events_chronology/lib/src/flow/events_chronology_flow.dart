// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/di/di_initializer.dart';
import 'package:events_chronology/src/di/flow_scope.dart';
import 'package:events_chronology/src/flow/events_chronology_flow_state.dart';
import 'package:events_chronology/src/l10n/events_chronology_l10n.dart';
import 'package:events_chronology/src/navigator/events_chronology_navigator.dart';
import 'package:events_chronology/src/presentation/page/event_preview_page.dart';
import 'package:events_chronology/src/presentation/page/events_chronology_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of events whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class EventsChronologyFlow extends StatelessWidget {
  const EventsChronologyFlow({required this.navigator, super.key});

  final EventsChronologyNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<EventsChronologyFlowState>(
    flowInitializer: const EventsChronologyDIInitializer(),
    rootImports: eventsChronologyRootImports,
    provide: (scope) =>
        scope.registerSingleton<EventsChronologyNavigator>(navigator),
    localizationsDelegates: const [EventsChronologyL10n.delegate],
    state: const EventsChronologyFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: EventsChronologyPage()),
      if (state.preview case final event?)
        McFlowPage(
          name: 'preview',
          arguments: event.id,
          child: EventPreviewPage(
            key: ValueKey(event.id),
            event: event,
          ),
        ),
    ],
  );
}

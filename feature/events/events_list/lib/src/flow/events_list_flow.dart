// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_list/src/di/di_initializer.dart';
import 'package:events_list/src/di/flow_scope.dart';
import 'package:events_list/src/flow/events_list_flow_state.dart';
import 'package:events_list/src/l10n/events_list_l10n.dart';
import 'package:events_list/src/navigator/events_list_navigator.dart';
import 'package:events_list/src/presentation/page/event_preview_page.dart';
import 'package:events_list/src/presentation/page/events_list_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of events whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class EventsListFlow extends StatelessWidget {
  const EventsListFlow({required this.navigator, super.key});

  final EventsListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<EventsListFlowState>(
    flowInitializer: const EventsListDIInitializer(),
    rootImports: eventsListRootImports,
    provide: (scope) => scope.registerSingleton<EventsListNavigator>(navigator),
    localizationsDelegates: const [EventsListL10n.delegate],
    state: const EventsListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: EventsListPage()),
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

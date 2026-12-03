// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/di/di_initializer.dart';
import 'package:comics_release_calendar/src/di/flow_scope.dart';
import 'package:comics_release_calendar/src/flow/comics_release_calendar_flow_state.dart';
import 'package:comics_release_calendar/src/l10n/comics_release_calendar_l10n.dart';
import 'package:comics_release_calendar/src/navigator/comics_release_calendar_navigator.dart';
import 'package:comics_release_calendar/src/presentation/page/comics_release_calendar_page.dart';
import 'package:comics_release_calendar/src/presentation/page/release_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of releases whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class ComicsReleaseCalendarFlow extends StatelessWidget {
  const ComicsReleaseCalendarFlow({required this.navigator, super.key});

  final ComicsReleaseCalendarNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<ComicsReleaseCalendarFlowState>(
        flowInitializer: const ComicsReleaseCalendarDIInitializer(),
        rootImports: comicsReleaseCalendarRootImports,
        provide: (scope) =>
            scope.registerSingleton<ComicsReleaseCalendarNavigator>(navigator),
        localizationsDelegates: const [ComicsReleaseCalendarL10n.delegate],
        state: const ComicsReleaseCalendarFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: ComicsReleaseCalendarPage()),
          if (state.preview case final release?)
            McFlowPage(
              name: 'preview',
              arguments: release.id,
              child: ReleasePreviewPage(
                key: ValueKey(release.id),
                release: release,
              ),
            ),
        ],
      );
}

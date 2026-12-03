// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:series_issues/src/di/di_initializer.dart';
import 'package:series_issues/src/di/flow_scope.dart';
import 'package:series_issues/src/flow/series_issues_flow_state.dart';
import 'package:series_issues/src/l10n/series_issues_l10n.dart';
import 'package:series_issues/src/navigator/series_issues_navigator.dart';
import 'package:series_issues/src/presentation/page/issue_preview_page.dart';
import 'package:series_issues/src/presentation/page/series_issues_page.dart';

/// The feature's only entry point (R4): a paged grid of issues whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class SeriesIssuesFlow extends StatelessWidget {
  const SeriesIssuesFlow({required this.navigator, super.key});

  final SeriesIssuesNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<SeriesIssuesFlowState>(
    flowInitializer: const SeriesIssuesDIInitializer(),
    rootImports: seriesIssuesRootImports,
    provide: (scope) =>
        scope.registerSingleton<SeriesIssuesNavigator>(navigator),
    localizationsDelegates: const [SeriesIssuesL10n.delegate],
    state: const SeriesIssuesFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: SeriesIssuesPage()),
      if (state.preview case final issue?)
        McFlowPage(
          name: 'preview',
          arguments: issue.id,
          child: IssuePreviewPage(
            key: ValueKey(issue.id),
            issue: issue,
          ),
        ),
    ],
  );
}

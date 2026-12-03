// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_bibliography/src/di/di_initializer.dart';
import 'package:creators_bibliography/src/di/flow_scope.dart';
import 'package:creators_bibliography/src/flow/creators_bibliography_flow_state.dart';
import 'package:creators_bibliography/src/l10n/creators_bibliography_l10n.dart';
import 'package:creators_bibliography/src/navigator/creators_bibliography_navigator.dart';
import 'package:creators_bibliography/src/presentation/page/creators_bibliography_page.dart';
import 'package:creators_bibliography/src/presentation/page/issue_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of issues whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class CreatorsBibliographyFlow extends StatelessWidget {
  const CreatorsBibliographyFlow({required this.navigator, super.key});

  final CreatorsBibliographyNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<CreatorsBibliographyFlowState>(
        flowInitializer: const CreatorsBibliographyDIInitializer(),
        rootImports: creatorsBibliographyRootImports,
        provide: (scope) =>
            scope.registerSingleton<CreatorsBibliographyNavigator>(navigator),
        localizationsDelegates: const [CreatorsBibliographyL10n.delegate],
        state: const CreatorsBibliographyFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: CreatorsBibliographyPage()),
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

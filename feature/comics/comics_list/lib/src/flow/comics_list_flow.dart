// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_list/src/di/di_initializer.dart';
import 'package:comics_list/src/di/flow_scope.dart';
import 'package:comics_list/src/flow/comics_list_flow_state.dart';
import 'package:comics_list/src/l10n/comics_list_l10n.dart';
import 'package:comics_list/src/navigator/comics_list_navigator.dart';
import 'package:comics_list/src/presentation/page/comics_list_page.dart';
import 'package:comics_list/src/presentation/page/issue_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of issues whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class ComicsListFlow extends StatelessWidget {
  const ComicsListFlow({required this.navigator, super.key});

  final ComicsListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<ComicsListFlowState>(
    flowInitializer: const ComicsListDIInitializer(),
    rootImports: comicsListRootImports,
    provide: (scope) => scope.registerSingleton<ComicsListNavigator>(navigator),
    localizationsDelegates: const [ComicsListL10n.delegate],
    state: const ComicsListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: ComicsListPage()),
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

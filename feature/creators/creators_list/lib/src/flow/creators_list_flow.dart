// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/di/di_initializer.dart';
import 'package:creators_list/src/di/flow_scope.dart';
import 'package:creators_list/src/flow/creators_list_flow_state.dart';
import 'package:creators_list/src/l10n/creators_list_l10n.dart';
import 'package:creators_list/src/navigator/creators_list_navigator.dart';
import 'package:creators_list/src/presentation/page/creator_preview_page.dart';
import 'package:creators_list/src/presentation/page/creators_list_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of creators whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class CreatorsListFlow extends StatelessWidget {
  const CreatorsListFlow({required this.navigator, super.key});

  final CreatorsListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<CreatorsListFlowState>(
    flowInitializer: const CreatorsListDIInitializer(),
    rootImports: creatorsListRootImports,
    provide: (scope) =>
        scope.registerSingleton<CreatorsListNavigator>(navigator),
    localizationsDelegates: const [CreatorsListL10n.delegate],
    state: const CreatorsListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: CreatorsListPage()),
      if (state.preview case final creator?)
        McFlowPage(
          name: 'preview',
          arguments: creator.id,
          child: CreatorPreviewPage(
            key: ValueKey(creator.id),
            creator: creator,
          ),
        ),
    ],
  );
}

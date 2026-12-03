// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:stories_list/src/di/di_initializer.dart';
import 'package:stories_list/src/di/flow_scope.dart';
import 'package:stories_list/src/flow/stories_list_flow_state.dart';
import 'package:stories_list/src/l10n/stories_list_l10n.dart';
import 'package:stories_list/src/navigator/stories_list_navigator.dart';
import 'package:stories_list/src/presentation/page/stories_list_page.dart';
import 'package:stories_list/src/presentation/page/story_preview_page.dart';

/// The feature's only entry point (R4): a paged grid of stories whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class StoriesListFlow extends StatelessWidget {
  const StoriesListFlow({required this.navigator, super.key});

  final StoriesListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoriesListFlowState>(
    flowInitializer: const StoriesListDIInitializer(),
    rootImports: storiesListRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoriesListNavigator>(navigator),
    localizationsDelegates: const [StoriesListL10n.delegate],
    state: const StoriesListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: StoriesListPage()),
      if (state.preview case final story?)
        McFlowPage(
          name: 'preview',
          arguments: story.id,
          child: StoryPreviewPage(
            key: ValueKey(story.id),
            story: story,
          ),
        ),
    ],
  );
}

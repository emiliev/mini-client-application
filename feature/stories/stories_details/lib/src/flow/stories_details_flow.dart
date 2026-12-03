// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:stories_details/src/di/di_initializer.dart';
import 'package:stories_details/src/di/flow_scope.dart';
import 'package:stories_details/src/domain/model/story_id.dart';
import 'package:stories_details/src/flow/stories_details_flow_state.dart';
import 'package:stories_details/src/l10n/stories_details_l10n.dart';
import 'package:stories_details/src/navigator/stories_details_navigator.dart';
import 'package:stories_details/src/presentation/page/story_details_page.dart';

/// The feature's only entry point (R4): one story's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [storyId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [storyId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class StoriesDetailsFlow extends StatelessWidget {
  const StoriesDetailsFlow({
    required this.navigator,
    required this.storyId,
    super.key,
  });

  final StoriesDetailsNavigator navigator;

  /// The story to show.
  final StoryId storyId;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoriesDetailsFlowState>(
    key: ValueKey(storyId),
    flowInitializer: const StoriesDetailsDIInitializer(),
    rootImports: storiesDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoriesDetailsNavigator>(navigator),
    localizationsDelegates: const [StoriesDetailsL10n.delegate],
    state: StoriesDetailsFlowState(storyId: storyId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.storyId,
        child: const StoryDetailsPage(),
      ),
    ],
  );
}

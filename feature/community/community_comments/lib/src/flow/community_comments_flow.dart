// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/di/di_initializer.dart';
import 'package:community_comments/src/di/flow_scope.dart';
import 'package:community_comments/src/flow/community_comments_flow_state.dart';
import 'package:community_comments/src/l10n/community_comments_l10n.dart';
import 'package:community_comments/src/navigator/community_comments_navigator.dart';
import 'package:community_comments/src/presentation/page/comment_preview_page.dart';
import 'package:community_comments/src/presentation/page/community_comments_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of comments whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class CommunityCommentsFlow extends StatelessWidget {
  const CommunityCommentsFlow({required this.navigator, super.key});

  final CommunityCommentsNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<CommunityCommentsFlowState>(
    flowInitializer: const CommunityCommentsDIInitializer(),
    rootImports: communityCommentsRootImports,
    provide: (scope) =>
        scope.registerSingleton<CommunityCommentsNavigator>(navigator),
    localizationsDelegates: const [CommunityCommentsL10n.delegate],
    state: const CommunityCommentsFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: CommunityCommentsPage()),
      if (state.preview case final comment?)
        McFlowPage(
          name: 'preview',
          arguments: comment.id,
          child: CommentPreviewPage(
            key: ValueKey(comment.id),
            comment: comment,
          ),
        ),
    ],
  );
}

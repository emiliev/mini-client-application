// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/l10n/community_comments_l10n.dart';
import 'package:community_comments/src/presentation/bloc/comment_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the comment's line), for tests.
const commentPreviewTitleKey = ValueKey<String>(
  'community_comments.preview.title',
);

/// Key of the preview's comment art, for tests.
const commentPreviewArtKey = ValueKey<String>('community_comments.preview.art');

/// The in-flow preview of one comment (a flow page, not a route): its art,
/// its line and its actions, each of which leaves the feature. The
/// flow keys it by the comment's id, so another comment gets a new page
/// and blocs.
class CommentPreviewPage extends StatelessWidget {
  const CommentPreviewPage({required this.comment, super.key});

  /// The flow state's selection.
  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<CommentPreviewBloc>(parameter: comment),
      child: const _CommentPreviewContent(),
    );
  }
}

class _CommentPreviewContent extends StatelessWidget {
  const _CommentPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityCommentsL10n.of(context);
    return BlocBuilder<CommentPreviewBloc, Comment>(
      builder: (context, comment) => Scaffold(
        appBar: McAppBar(
          title: comment.line,
          titleKey: commentPreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: commentPreviewArtKey,
                    image: comment.avatar,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.communityCommentsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<CommentPreviewBloc>().add(
                      const CommentPreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

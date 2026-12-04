// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/presentation/bloc/community_comments_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One comment in the grid: its line and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class CommentTile extends StatelessWidget {
  const CommentTile({required this.comment, super.key});

  final Comment comment;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: comment.line,
    image: comment.avatar,
    onTap: () => context.read<CommunityCommentsBloc>().add(
      CommunityCommentsEvent.preview(comment),
    ),
  );
}

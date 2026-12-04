// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'comment.freezed.dart';

@freezed
abstract class Comment with _$Comment {
  const factory Comment({
    required CommentId id,
    required String line,
    required ApiImage avatar,
  }) = _Comment;
}

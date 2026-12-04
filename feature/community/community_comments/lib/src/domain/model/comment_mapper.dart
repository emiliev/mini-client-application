// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/domain/model/comment_dto.dart';
import 'package:community_comments/src/domain/model/comment_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension CommentDtoMapper on CommentDto {
  Comment toDomain() =>
      Comment(id: CommentId(id), line: line, avatar: avatar.toDomain());
}

extension CommentAvatarDtoMapper on CommentAvatarDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension CommentPageMapper on ApiPage<CommentDto> {
  Page<Comment> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

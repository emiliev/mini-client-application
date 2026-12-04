// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_dto.freezed.dart';
part 'comment_dto.g.dart';

/// One comment as `GET /v1/comments` sends it (`mcgen fixtures`, resource comments).
@Freezed(fromJson: true, toJson: true)
abstract class CommentDto with _$CommentDto {
  @JsonSerializable(explicitToJson: true)
  const factory CommentDto({
    required int id,
    required String line,
    required CommentAvatarDto avatar,
    required int likes,
    required String author,
    required bool edited,
  }) = _CommentDto;

  factory CommentDto.fromJson(Map<String, dynamic> json) =>
      _$CommentDtoFromJson(json);
}

/// The avatar as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class CommentAvatarDto with _$CommentAvatarDto {
  const factory CommentAvatarDto({
    required String path,
    required String variant,
  }) = _CommentAvatarDto;

  factory CommentAvatarDto.fromJson(Map<String, dynamic> json) =>
      _$CommentAvatarDtoFromJson(json);
}

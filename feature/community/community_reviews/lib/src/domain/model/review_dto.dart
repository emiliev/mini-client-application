// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_dto.freezed.dart';
part 'review_dto.g.dart';

/// One review as `GET /v1/reviews` sends it (`mcgen fixtures`, resource reviews).
@Freezed(fromJson: true, toJson: true)
abstract class ReviewDto with _$ReviewDto {
  @JsonSerializable(explicitToJson: true)
  const factory ReviewDto({
    required int id,
    required String headline,
    required ReviewAvatarDto avatar,
    required int rating,
    required int helpful,
    required bool spoiler,
    required String author,
  }) = _ReviewDto;

  factory ReviewDto.fromJson(Map<String, dynamic> json) =>
      _$ReviewDtoFromJson(json);
}

/// The avatar as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class ReviewAvatarDto with _$ReviewAvatarDto {
  const factory ReviewAvatarDto({
    required String path,
    required String variant,
  }) = _ReviewAvatarDto;

  factory ReviewAvatarDto.fromJson(Map<String, dynamic> json) =>
      _$ReviewAvatarDtoFromJson(json);
}

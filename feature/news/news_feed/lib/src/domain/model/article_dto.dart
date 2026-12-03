// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_dto.freezed.dart';
part 'article_dto.g.dart';

/// One article as `GET /v1/articles` sends it (`mcgen fixtures`, resource articles).
@Freezed(fromJson: true, toJson: true)
abstract class ArticleDto with _$ArticleDto {
  @JsonSerializable(explicitToJson: true)
  const factory ArticleDto({
    required int id,
    required String headline,
    required ArticlePictureDto picture,
    required String section,
    required int minutes,
    required bool featured,
  }) = _ArticleDto;

  factory ArticleDto.fromJson(Map<String, dynamic> json) =>
      _$ArticleDtoFromJson(json);
}

/// The picture as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class ArticlePictureDto with _$ArticlePictureDto {
  const factory ArticlePictureDto({
    required String path,
    required String variant,
  }) = _ArticlePictureDto;

  factory ArticlePictureDto.fromJson(Map<String, dynamic> json) =>
      _$ArticlePictureDtoFromJson(json);
}

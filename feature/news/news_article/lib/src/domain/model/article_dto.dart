import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_dto.freezed.dart';
part 'article_dto.g.dart';

/// One article as `GET /v1/articles/:id` sends it (`mcgen fixtures`, resource articles), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class ArticleDto with _$ArticleDto {
  const factory ArticleDto({
    required int id,
    required String headline,
    required String section,
    required int minutes,
    required bool featured,
  }) = _ArticleDto;

  factory ArticleDto.fromJson(Map<String, dynamic> json) =>
      _$ArticleDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/article/:id`: the answer of a
/// favourite read or write.
@Freezed(fromJson: true, toJson: true)
abstract class FavouriteDto with _$FavouriteDto {
  const factory FavouriteDto({
    required String kind,
    required String id,
    required bool favourite,
  }) = _FavouriteDto;

  factory FavouriteDto.fromJson(Map<String, dynamic> json) =>
      _$FavouriteDtoFromJson(json);
}

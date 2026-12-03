import 'package:freezed_annotation/freezed_annotation.dart';

part 'issue_dto.freezed.dart';
part 'issue_dto.g.dart';

/// One issue as `GET /v1/issues/:id` sends it (`mcgen fixtures`, resource issues), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class IssueDto with _$IssueDto {
  const factory IssueDto({
    required int id,
    required String title,
    required String format,
    required int pages,
    required int year,
    required int variantCovers,
  }) = _IssueDto;

  factory IssueDto.fromJson(Map<String, dynamic> json) =>
      _$IssueDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/issue/:id`: the answer of a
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

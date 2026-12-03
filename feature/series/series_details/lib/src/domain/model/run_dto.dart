import 'package:freezed_annotation/freezed_annotation.dart';

part 'run_dto.freezed.dart';
part 'run_dto.g.dart';

/// One run as `GET /v1/runs/:id` sends it (`mcgen fixtures`, resource runs), as the page reads it.
@Freezed(fromJson: true, toJson: true)
abstract class RunDto with _$RunDto {
  const factory RunDto({
    required int id,
    required String title,
    required String status,
    required int issueCount,
    required int startYear,
  }) = _RunDto;

  factory RunDto.fromJson(Map<String, dynamic> json) => _$RunDtoFromJson(json);
}

/// `GET/PUT/DELETE v1/me/favourites/series/:id`: the answer of a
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

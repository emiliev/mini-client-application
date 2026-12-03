// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_dto.freezed.dart';
part 'visit_dto.g.dart';

/// One visit as `GET /v1/visits` sends it (`mcgen fixtures`, resource visits).
@Freezed(fromJson: true, toJson: true)
abstract class VisitDto with _$VisitDto {
  @JsonSerializable(explicitToJson: true)
  const factory VisitDto({
    required int id,
    required String title,
    required VisitPictureDto picture,
    required int minutesAgo,
    required bool finished,
  }) = _VisitDto;

  factory VisitDto.fromJson(Map<String, dynamic> json) =>
      _$VisitDtoFromJson(json);
}

/// The picture as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class VisitPictureDto with _$VisitPictureDto {
  const factory VisitPictureDto({
    required String path,
    required String variant,
  }) = _VisitPictureDto;

  factory VisitPictureDto.fromJson(Map<String, dynamic> json) =>
      _$VisitPictureDtoFromJson(json);
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'term_dto.freezed.dart';
part 'term_dto.g.dart';

/// One term as `GET /v1/terms` sends it (`mcgen fixtures`, resource terms).
@Freezed(fromJson: true, toJson: true)
abstract class TermDto with _$TermDto {
  @JsonSerializable(explicitToJson: true)
  const factory TermDto({
    required int id,
    required String term,
    required TermPictureDto picture,
    required int since,
    required int related,
  }) = _TermDto;

  factory TermDto.fromJson(Map<String, dynamic> json) =>
      _$TermDtoFromJson(json);
}

/// The picture as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class TermPictureDto with _$TermPictureDto {
  const factory TermPictureDto({
    required String path,
    required String variant,
  }) = _TermPictureDto;

  factory TermPictureDto.fromJson(Map<String, dynamic> json) =>
      _$TermPictureDtoFromJson(json);
}

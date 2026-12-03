// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'shelf_dto.freezed.dart';
part 'shelf_dto.g.dart';

/// One shelf as `GET /v1/shelves` sends it (`mcgen fixtures`, resource shelves).
@Freezed(fromJson: true, toJson: true)
abstract class ShelfDto with _$ShelfDto {
  @JsonSerializable(explicitToJson: true)
  const factory ShelfDto({
    required int id,
    required String name,
    required ShelfCoverDto cover,
    required int comics,
    required bool public,
  }) = _ShelfDto;

  factory ShelfDto.fromJson(Map<String, dynamic> json) =>
      _$ShelfDtoFromJson(json);
}

/// The cover as the backend sends it.
@Freezed(fromJson: true, toJson: true)
abstract class ShelfCoverDto with _$ShelfCoverDto {
  const factory ShelfCoverDto({required String path, required String variant}) =
      _ShelfCoverDto;

  factory ShelfCoverDto.fromJson(Map<String, dynamic> json) =>
      _$ShelfCoverDtoFromJson(json);
}

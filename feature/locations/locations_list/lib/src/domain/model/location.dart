// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:locations_list/src/domain/model/location_id.dart';
import 'package:mc_media/mc_media.dart';

part 'location.freezed.dart';

@freezed
abstract class Location with _$Location {
  const factory Location({
    required LocationId id,
    required String name,
    required ApiImage picture,
  }) = _Location;
}

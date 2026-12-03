// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_collections/src/domain/model/volume_id.dart';
import 'package:mc_media/mc_media.dart';

part 'volume.freezed.dart';

@freezed
abstract class Volume with _$Volume {
  const factory Volume({
    required VolumeId id,
    required String title,
    required ApiImage cover,
  }) = _Volume;
}

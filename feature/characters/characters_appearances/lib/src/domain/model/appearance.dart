// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'appearance.freezed.dart';

@freezed
abstract class Appearance with _$Appearance {
  const factory Appearance({
    required AppearanceId id,
    required String title,
    required ApiImage cover,
  }) = _Appearance;
}

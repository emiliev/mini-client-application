// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/domain/model/run_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'run.freezed.dart';

@freezed
abstract class Run with _$Run {
  const factory Run({
    required RunId id,
    required String title,
    required ApiImage cover,
  }) = _Run;
}

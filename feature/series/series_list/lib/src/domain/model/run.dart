// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:series_list/src/domain/model/run_id.dart';

part 'run.freezed.dart';

@freezed
abstract class Run with _$Run {
  const factory Run({
    required RunId id,
    required String title,
    required ApiImage cover,
  }) = _Run;
}

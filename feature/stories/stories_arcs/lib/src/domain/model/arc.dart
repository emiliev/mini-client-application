// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:stories_arcs/src/domain/model/arc_id.dart';

part 'arc.freezed.dart';

@freezed
abstract class Arc with _$Arc {
  const factory Arc({
    required ArcId id,
    required String name,
    required ApiImage banner,
  }) = _Arc;
}

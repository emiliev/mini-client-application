// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_history/src/domain/model/visit_id.dart';
import 'package:mc_media/mc_media.dart';

part 'visit.freezed.dart';

@freezed
abstract class Visit with _$Visit {
  const factory Visit({
    required VisitId id,
    required String title,
    required ApiImage picture,
  }) = _Visit;
}

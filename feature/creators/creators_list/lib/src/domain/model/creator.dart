// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/domain/model/creator_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'creator.freezed.dart';

@freezed
abstract class Creator with _$Creator {
  const factory Creator({
    required CreatorId id,
    required String name,
    required ApiImage portrait,
  }) = _Creator;
}

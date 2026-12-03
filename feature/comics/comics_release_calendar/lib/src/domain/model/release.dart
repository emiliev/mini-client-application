// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'release.freezed.dart';

@freezed
abstract class Release with _$Release {
  const factory Release({
    required ReleaseId id,
    required String title,
    required ApiImage banner,
  }) = _Release;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:offline_downloads/src/domain/model/download_id.dart';

part 'download.freezed.dart';

@freezed
abstract class Download with _$Download {
  const factory Download({
    required DownloadId id,
    required String title,
    required ApiImage cover,
  }) = _Download;
}

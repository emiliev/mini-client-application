import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:series_search/src/domain/model/run_id.dart';

part 'run.freezed.dart';

/// A run as this feature shows it. Domain model: no JSON, so a bare
/// `@freezed` (R30 is about models with JSON); the wire shape is `RunDto`.
@freezed
abstract class Run with _$Run {
  const factory Run({
    required RunId id,
    required String title,
    required ApiImage cover,
  }) = _Run;
}

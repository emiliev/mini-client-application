import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:series_details/src/domain/model/run_id.dart';

part 'run.freezed.dart';

/// A run as this page shows it.
@freezed
abstract class Run with _$Run {
  const factory Run({
    required RunId id,
    required String title,
    required String status,
    required int issueCount,
    required int startYear,
  }) = _Run;
}

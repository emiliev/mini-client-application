import 'package:characters_timeline/src/domain/model/moment_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'moment.freezed.dart';

/// A moment as this page shows it.
@freezed
abstract class Moment with _$Moment {
  const factory Moment({
    required MomentId id,
    required String name,
    required int year,
    required int issue,
    required String era,
  }) = _Moment;
}

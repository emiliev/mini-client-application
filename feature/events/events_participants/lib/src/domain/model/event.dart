import 'package:events_participants/src/domain/model/event_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';

/// A event as this page shows it.
@freezed
abstract class Event with _$Event {
  const factory Event({
    required EventId id,
    required String name,
    required int year,
    required int issues,
    required int tieIns,
    required bool concluded,
  }) = _Event;
}

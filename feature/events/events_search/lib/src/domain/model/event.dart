import 'package:events_search/src/domain/model/event_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'event.freezed.dart';

/// A event as this feature shows it. Domain model: no JSON, so a bare
/// `@freezed` (R30 is about models with JSON); the wire shape is `EventDto`.
@freezed
abstract class Event with _$Event {
  const factory Event({
    required EventId id,
    required String name,
    required ApiImage banner,
  }) = _Event;
}

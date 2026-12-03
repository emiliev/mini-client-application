// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/model/event_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'event.freezed.dart';

@freezed
abstract class Event with _$Event {
  const factory Event({
    required EventId id,
    required String name,
    required ApiImage banner,
  }) = _Event;
}

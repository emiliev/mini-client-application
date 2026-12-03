import 'package:events_participants/src/domain/model/event.dart';
import 'package:events_participants/src/domain/model/event_dto.dart';
import 'package:events_participants/src/domain/model/event_id.dart';

extension EventDtoMapper on EventDto {
  Event toDomain() => Event(
    id: EventId(id),
    name: name,
    year: year,
    issues: issues,
    tieIns: tieIns,
    concluded: concluded,
  );
}

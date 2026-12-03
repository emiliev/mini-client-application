import 'package:events_search/src/domain/model/event.dart';
import 'package:events_search/src/domain/model/event_dto.dart';
import 'package:events_search/src/domain/model/event_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain. An unknown variant name throws a `FormatException`, which
/// the repository's `apiCall` turns into `ApiMalformed`.
extension EventDtoMapper on EventDto {
  Event toDomain() =>
      Event(id: EventId(id), name: name, banner: banner.toDomain());
}

extension EventBannerDtoMapper on EventBannerDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension EventPageMapper on ApiPage<EventDto> {
  Page<Event> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

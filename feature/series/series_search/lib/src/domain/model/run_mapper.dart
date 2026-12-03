import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:series_search/src/domain/model/run.dart';
import 'package:series_search/src/domain/model/run_dto.dart';
import 'package:series_search/src/domain/model/run_id.dart';

/// Wire to domain. An unknown variant name throws a `FormatException`, which
/// the repository's `apiCall` turns into `ApiMalformed`.
extension RunDtoMapper on RunDto {
  Run toDomain() => Run(id: RunId(id), title: title, cover: cover.toDomain());
}

extension RunCoverDtoMapper on RunCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension RunPageMapper on ApiPage<RunDto> {
  Page<Run> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

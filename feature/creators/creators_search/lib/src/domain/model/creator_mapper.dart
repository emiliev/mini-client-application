import 'package:creators_search/src/domain/model/creator.dart';
import 'package:creators_search/src/domain/model/creator_dto.dart';
import 'package:creators_search/src/domain/model/creator_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain. An unknown variant name throws a `FormatException`, which
/// the repository's `apiCall` turns into `ApiMalformed`.
extension CreatorDtoMapper on CreatorDto {
  Creator toDomain() =>
      Creator(id: CreatorId(id), name: name, portrait: portrait.toDomain());
}

extension CreatorPortraitDtoMapper on CreatorPortraitDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension CreatorPageMapper on ApiPage<CreatorDto> {
  Page<Creator> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

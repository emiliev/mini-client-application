import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:stories_search/src/domain/model/story.dart';
import 'package:stories_search/src/domain/model/story_dto.dart';
import 'package:stories_search/src/domain/model/story_id.dart';

/// Wire to domain. An unknown variant name throws a `FormatException`, which
/// the repository's `apiCall` turns into `ApiMalformed`.
extension StoryDtoMapper on StoryDto {
  Story toDomain() =>
      Story(id: StoryId(id), title: title, cover: cover.toDomain());
}

extension StoryCoverDtoMapper on StoryCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension StoryPageMapper on ApiPage<StoryDto> {
  Page<Story> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

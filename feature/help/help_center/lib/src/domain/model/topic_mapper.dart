import 'package:help_center/src/domain/model/topic.dart';
import 'package:help_center/src/domain/model/topic_dto.dart';
import 'package:help_center/src/domain/model/topic_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain. An unknown variant name throws a `FormatException`, which
/// the repository's `apiCall` turns into `ApiMalformed`.
extension TopicDtoMapper on TopicDto {
  Topic toDomain() =>
      Topic(id: TopicId(id), title: title, picture: picture.toDomain());
}

extension TopicPictureDtoMapper on TopicPictureDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension TopicPageMapper on ApiPage<TopicDto> {
  Page<Topic> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

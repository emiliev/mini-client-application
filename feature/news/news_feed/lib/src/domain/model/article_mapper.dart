// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:news_feed/src/domain/model/article.dart';
import 'package:news_feed/src/domain/model/article_dto.dart';
import 'package:news_feed/src/domain/model/article_id.dart';

/// Wire to domain.
extension ArticleDtoMapper on ArticleDto {
  Article toDomain() => Article(
    id: ArticleId(id),
    headline: headline,
    picture: picture.toDomain(),
  );
}

extension ArticlePictureDtoMapper on ArticlePictureDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension ArticlePageMapper on ApiPage<ArticleDto> {
  Page<Article> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}

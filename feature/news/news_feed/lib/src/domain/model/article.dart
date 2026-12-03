// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:news_feed/src/domain/model/article_id.dart';

part 'article.freezed.dart';

@freezed
abstract class Article with _$Article {
  const factory Article({
    required ArticleId id,
    required String headline,
    required ApiImage picture,
  }) = _Article;
}

import 'package:news_article/src/domain/model/article.dart';
import 'package:news_article/src/domain/model/article_dto.dart';
import 'package:news_article/src/domain/model/article_id.dart';

extension ArticleDtoMapper on ArticleDto {
  Article toDomain() => Article(
    id: ArticleId(id),
    headline: headline,
    section: section,
    minutes: minutes,
    featured: featured,
  );
}

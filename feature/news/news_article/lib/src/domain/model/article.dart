import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:news_article/src/domain/model/article_id.dart';

part 'article.freezed.dart';

/// A article as this page shows it.
@freezed
abstract class Article with _$Article {
  const factory Article({
    required ArticleId id,
    required String headline,
    required String section,
    required int minutes,
    required bool featured,
  }) = _Article;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:news_article/src/domain/model/article_id.dart';

part 'news_article_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// article it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class NewsArticleFlowState with _$NewsArticleFlowState {
  const factory NewsArticleFlowState({
    /// The article the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required ArticleId articleId,
  }) = _NewsArticleFlowState;
}

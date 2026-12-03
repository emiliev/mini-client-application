// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'article_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class ArticleDetailsState with _$ArticleDetailsState {
  /// The article is on its way.
  const factory ArticleDetailsState.loading() = _Loading;

  /// The article.
  const factory ArticleDetailsState.success(Article article) = _Success;

  /// No article has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory ArticleDetailsState.notFound() = _NotFound;

  /// The article could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory ArticleDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

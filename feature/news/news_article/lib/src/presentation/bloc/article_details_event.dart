// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'article_details_bloc.dart';

/// What the details page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class ArticleDetailsEvent {
  const ArticleDetailsEvent();

  /// Loads the article (again): the first load, and Retry after a failure.
  const factory ArticleDetailsEvent.load() = _Load;
}

final class _Load extends ArticleDetailsEvent {
  const _Load();
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'article_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class ArticleFavouriteEvent {
  const ArticleFavouriteEvent();

  /// Reads whether the article is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory ArticleFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory ArticleFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends ArticleFavouriteEvent {
  const _Load();
}

final class _Toggle extends ArticleFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends ArticleFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends ArticleFavouriteEvent {
  const _FavouritesChanged();
}

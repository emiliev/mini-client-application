// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'issue_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class IssueFavouriteEvent {
  const IssueFavouriteEvent();

  /// Reads whether the issue is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory IssueFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory IssueFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends IssueFavouriteEvent {
  const _Load();
}

final class _Toggle extends IssueFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends IssueFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends IssueFavouriteEvent {
  const _FavouritesChanged();
}

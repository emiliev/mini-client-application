// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'team_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class TeamFavouriteEvent {
  const TeamFavouriteEvent();

  /// Reads whether the team is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory TeamFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory TeamFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends TeamFavouriteEvent {
  const _Load();
}

final class _Toggle extends TeamFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends TeamFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends TeamFavouriteEvent {
  const _FavouritesChanged();
}

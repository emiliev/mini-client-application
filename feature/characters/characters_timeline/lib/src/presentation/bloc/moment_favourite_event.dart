// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'moment_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class MomentFavouriteEvent {
  const MomentFavouriteEvent();

  /// Reads whether the moment is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory MomentFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory MomentFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends MomentFavouriteEvent {
  const _Load();
}

final class _Toggle extends MomentFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends MomentFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends MomentFavouriteEvent {
  const _FavouritesChanged();
}

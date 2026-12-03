// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'run_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class RunFavouriteEvent {
  const RunFavouriteEvent();

  /// Reads whether the run is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory RunFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory RunFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends RunFavouriteEvent {
  const _Load();
}

final class _Toggle extends RunFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends RunFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends RunFavouriteEvent {
  const _FavouritesChanged();
}

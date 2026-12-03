// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'avatar_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class AvatarFavouriteEvent {
  const AvatarFavouriteEvent();

  /// Reads whether the avatar is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory AvatarFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory AvatarFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends AvatarFavouriteEvent {
  const _Load();
}

final class _Toggle extends AvatarFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends AvatarFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends AvatarFavouriteEvent {
  const _FavouritesChanged();
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'event_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class EventFavouriteEvent {
  const EventFavouriteEvent();

  /// Reads whether the event is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory EventFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory EventFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends EventFavouriteEvent {
  const _Load();
}

final class _Toggle extends EventFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends EventFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends EventFavouriteEvent {
  const _FavouritesChanged();
}

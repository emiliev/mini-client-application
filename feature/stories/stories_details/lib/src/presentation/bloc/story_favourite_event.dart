// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'story_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class StoryFavouriteEvent {
  const StoryFavouriteEvent();

  /// Reads whether the story is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory StoryFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory StoryFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends StoryFavouriteEvent {
  const _Load();
}

final class _Toggle extends StoryFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends StoryFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends StoryFavouriteEvent {
  const _FavouritesChanged();
}

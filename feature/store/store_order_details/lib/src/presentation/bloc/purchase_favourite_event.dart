// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'purchase_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class PurchaseFavouriteEvent {
  const PurchaseFavouriteEvent();

  /// Reads whether the purchase is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory PurchaseFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory PurchaseFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends PurchaseFavouriteEvent {
  const _Load();
}

final class _Toggle extends PurchaseFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends PurchaseFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends PurchaseFavouriteEvent {
  const _FavouritesChanged();
}

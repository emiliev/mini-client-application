// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'product_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class ProductFavouriteEvent {
  const ProductFavouriteEvent();

  /// Reads whether the product is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory ProductFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory ProductFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends ProductFavouriteEvent {
  const _Load();
}

final class _Toggle extends ProductFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends ProductFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends ProductFavouriteEvent {
  const _FavouritesChanged();
}

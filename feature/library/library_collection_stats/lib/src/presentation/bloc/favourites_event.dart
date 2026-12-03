// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'favourites_bloc.dart';

/// What the favourites section asks for (Tide's sealed events).
sealed class FavouritesEvent {
  const FavouritesEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory FavouritesEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory FavouritesEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory FavouritesEvent.refresh(Completer<void> done) = _Refresh;

  /// A favourite was tapped.
  const factory FavouritesEvent.open(Favourite favourite) = _Open;
}

final class _Load extends FavouritesEvent {
  const _Load();
}

final class _Retry extends FavouritesEvent {
  const _Retry();
}

final class _Refresh extends FavouritesEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends FavouritesEvent {
  const _Open(this.favourite);

  final Favourite favourite;
}

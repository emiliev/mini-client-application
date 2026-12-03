// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'places_bloc.dart';

/// What the places section asks for (Tide's sealed events).
sealed class PlacesEvent {
  const PlacesEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory PlacesEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory PlacesEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory PlacesEvent.refresh(Completer<void> done) = _Refresh;

  /// A location was tapped.
  const factory PlacesEvent.open(Location location) = _Open;
}

final class _Load extends PlacesEvent {
  const _Load();
}

final class _Retry extends PlacesEvent {
  const _Retry();
}

final class _Refresh extends PlacesEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends PlacesEvent {
  const _Open(this.location);

  final Location location;
}

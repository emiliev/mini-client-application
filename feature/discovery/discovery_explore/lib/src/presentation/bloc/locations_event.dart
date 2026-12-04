// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'locations_bloc.dart';

/// What the locations section asks for (Tide's sealed events).
sealed class LocationsEvent {
  const LocationsEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory LocationsEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory LocationsEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory LocationsEvent.refresh(Completer<void> done) = _Refresh;

  /// A location was tapped.
  const factory LocationsEvent.open(Location location) = _Open;
}

final class _Load extends LocationsEvent {
  const _Load();
}

final class _Retry extends LocationsEvent {
  const _Retry();
}

final class _Refresh extends LocationsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends LocationsEvent {
  const _Open(this.location);

  final Location location;
}

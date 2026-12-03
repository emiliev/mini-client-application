// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'collection_bloc.dart';

/// What the collection section asks for (Tide's sealed events).
sealed class CollectionEvent {
  const CollectionEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory CollectionEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory CollectionEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory CollectionEvent.refresh(Completer<void> done) = _Refresh;

  /// A volume was tapped.
  const factory CollectionEvent.open(Volume volume) = _Open;
}

final class _Load extends CollectionEvent {
  const _Load();
}

final class _Retry extends CollectionEvent {
  const _Retry();
}

final class _Refresh extends CollectionEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends CollectionEvent {
  const _Open(this.volume);

  final Volume volume;
}

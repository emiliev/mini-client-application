// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'shelves_bloc.dart';

/// What the shelves section asks for (Tide's sealed events).
sealed class ShelvesEvent {
  const ShelvesEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory ShelvesEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory ShelvesEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory ShelvesEvent.refresh(Completer<void> done) = _Refresh;

  /// A shelf was tapped.
  const factory ShelvesEvent.open(Shelf shelf) = _Open;
}

final class _Load extends ShelvesEvent {
  const _Load();
}

final class _Retry extends ShelvesEvent {
  const _Retry();
}

final class _Refresh extends ShelvesEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends ShelvesEvent {
  const _Open(this.shelf);

  final Shelf shelf;
}

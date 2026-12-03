// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'owned_bloc.dart';

/// What the owned section asks for (Tide's sealed events).
sealed class OwnedEvent {
  const OwnedEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory OwnedEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory OwnedEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory OwnedEvent.refresh(Completer<void> done) = _Refresh;

  /// A volume was tapped.
  const factory OwnedEvent.open(Volume volume) = _Open;
}

final class _Load extends OwnedEvent {
  const _Load();
}

final class _Retry extends OwnedEvent {
  const _Retry();
}

final class _Refresh extends OwnedEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends OwnedEvent {
  const _Open(this.volume);

  final Volume volume;
}

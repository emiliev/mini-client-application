// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'creators_bloc.dart';

/// What the creators section asks for (Tide's sealed events).
sealed class CreatorsEvent {
  const CreatorsEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory CreatorsEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory CreatorsEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory CreatorsEvent.refresh(Completer<void> done) = _Refresh;

  /// A creator was tapped.
  const factory CreatorsEvent.open(Creator creator) = _Open;
}

final class _Load extends CreatorsEvent {
  const _Load();
}

final class _Retry extends CreatorsEvent {
  const _Retry();
}

final class _Refresh extends CreatorsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends CreatorsEvent {
  const _Open(this.creator);

  final Creator creator;
}

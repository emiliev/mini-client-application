// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'recent_bloc.dart';

/// What the recent section asks for (Tide's sealed events).
sealed class RecentEvent {
  const RecentEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory RecentEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory RecentEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory RecentEvent.refresh(Completer<void> done) = _Refresh;

  /// A visit was tapped.
  const factory RecentEvent.open(Visit visit) = _Open;
}

final class _Load extends RecentEvent {
  const _Load();
}

final class _Retry extends RecentEvent {
  const _Retry();
}

final class _Refresh extends RecentEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends RecentEvent {
  const _Open(this.visit);

  final Visit visit;
}

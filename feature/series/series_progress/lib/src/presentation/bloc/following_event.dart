// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'following_bloc.dart';

/// What the following section asks for (Tide's sealed events).
sealed class FollowingEvent {
  const FollowingEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory FollowingEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory FollowingEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory FollowingEvent.refresh(Completer<void> done) = _Refresh;

  /// A run was tapped.
  const factory FollowingEvent.open(Run run) = _Open;
}

final class _Load extends FollowingEvent {
  const _Load();
}

final class _Retry extends FollowingEvent {
  const _Retry();
}

final class _Refresh extends FollowingEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends FollowingEvent {
  const _Open(this.run);

  final Run run;
}

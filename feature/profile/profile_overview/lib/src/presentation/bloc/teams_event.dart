// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'teams_bloc.dart';

/// What the teams section asks for (Tide's sealed events).
sealed class TeamsEvent {
  const TeamsEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory TeamsEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory TeamsEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory TeamsEvent.refresh(Completer<void> done) = _Refresh;

  /// A team was tapped.
  const factory TeamsEvent.open(Team team) = _Open;
}

final class _Load extends TeamsEvent {
  const _Load();
}

final class _Retry extends TeamsEvent {
  const _Retry();
}

final class _Refresh extends TeamsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends TeamsEvent {
  const _Open(this.team);

  final Team team;
}

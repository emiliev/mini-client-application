// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'issues_bloc.dart';

/// What the issues section asks for (Tide's sealed events).
sealed class IssuesEvent {
  const IssuesEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory IssuesEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory IssuesEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory IssuesEvent.refresh(Completer<void> done) = _Refresh;

  /// A issue was tapped.
  const factory IssuesEvent.open(Issue issue) = _Open;
}

final class _Load extends IssuesEvent {
  const _Load();
}

final class _Retry extends IssuesEvent {
  const _Retry();
}

final class _Refresh extends IssuesEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends IssuesEvent {
  const _Open(this.issue);

  final Issue issue;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'continue_reading_bloc.dart';

/// What the continueReading section asks for (Tide's sealed events).
sealed class ContinueReadingEvent {
  const ContinueReadingEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory ContinueReadingEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory ContinueReadingEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory ContinueReadingEvent.refresh(Completer<void> done) = _Refresh;

  /// A issue was tapped.
  const factory ContinueReadingEvent.open(Issue issue) = _Open;
}

final class _Load extends ContinueReadingEvent {
  const _Load();
}

final class _Retry extends ContinueReadingEvent {
  const _Retry();
}

final class _Refresh extends ContinueReadingEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends ContinueReadingEvent {
  const _Open(this.issue);

  final Issue issue;
}

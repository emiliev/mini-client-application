// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'events_bloc.dart';

/// What the events section asks for (Tide's sealed events).
sealed class EventsEvent {
  const EventsEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory EventsEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory EventsEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory EventsEvent.refresh(Completer<void> done) = _Refresh;

  /// A event was tapped.
  const factory EventsEvent.open(Event event) = _Open;
}

final class _Load extends EventsEvent {
  const _Load();
}

final class _Retry extends EventsEvent {
  const _Retry();
}

final class _Refresh extends EventsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends EventsEvent {
  const _Open(this.event);

  final Event event;
}

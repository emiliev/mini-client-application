// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'events_chronology_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class EventsChronologyEvent {
  const EventsChronologyEvent();

  /// Starts over with the first page.
  const factory EventsChronologyEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory EventsChronologyEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory EventsChronologyEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory EventsChronologyEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory EventsChronologyEvent.preview(Event event) = _Preview;
}

final class _Load extends EventsChronologyEvent {
  const _Load();
}

final class _LoadMore extends EventsChronologyEvent {
  const _LoadMore();
}

final class _Retry extends EventsChronologyEvent {
  const _Retry();
}

final class _Refresh extends EventsChronologyEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends EventsChronologyEvent {
  const _Preview(this.event);

  final Event event;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends EventsChronologyEvent {
  const _PageChanged(this.page);

  final PagedState<Event> page;
}

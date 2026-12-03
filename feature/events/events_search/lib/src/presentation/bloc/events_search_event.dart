// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'events_search_bloc.dart';

/// What the search page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories; the
/// bloc's own events (the debounced search, the clear, the history load, a
/// page of results) have no factory.
sealed class EventsSearchEvent {
  const EventsSearchEvent();

  /// The field's text changed (every edit, the clear button included).
  const factory EventsSearchEvent.queryChanged(String text) = _QueryChanged;

  /// A query to search at once: a tapped recent search, or the keyboard's
  /// Search key.
  const factory EventsSearchEvent.submitted(String text) = _Submitted;

  /// A sort chip was chosen.
  const factory EventsSearchEvent.sortChanged(EventSort sort) = _SortChanged;

  /// The results scrolled past their load-more threshold.
  const factory EventsSearchEvent.loadMore() = _LoadMore;

  /// Retry after a failed request (the first page or a later one).
  const factory EventsSearchEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the results meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory EventsSearchEvent.refresh(Completer<void> done) = _Refresh;

  /// "Clear" above the recent searches.
  const factory EventsSearchEvent.clearHistory() = _ClearHistory;

  /// A result was tapped.
  const factory EventsSearchEvent.open(EventId id) = _Open;
}

final class _QueryChanged extends EventsSearchEvent {
  const _QueryChanged(this.text);

  final String text;
}

final class _Submitted extends EventsSearchEvent {
  const _Submitted(this.text);

  final String text;
}

final class _SortChanged extends EventsSearchEvent {
  const _SortChanged(this.sort);

  final EventSort sort;
}

final class _LoadMore extends EventsSearchEvent {
  const _LoadMore();
}

final class _Retry extends EventsSearchEvent {
  const _Retry();
}

final class _Refresh extends EventsSearchEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _ClearHistory extends EventsSearchEvent {
  const _ClearHistory();
}

final class _Open extends EventsSearchEvent {
  const _Open(this.id);

  final EventId id;
}

/// Typing paused on [query] (from `DebouncedQuery`).
final class _Search extends EventsSearchEvent {
  const _Search(this.query);

  final String query;
}

/// The field became empty after a search fired (from `DebouncedQuery`).
final class _Cleared extends EventsSearchEvent {
  const _Cleared();
}

/// Reads the saved recent searches, once, when the bloc starts.
final class _LoadHistory extends EventsSearchEvent {
  const _LoadHistory();
}

/// The paging controller of search [generation] produced a new state.
final class _PageChanged extends EventsSearchEvent {
  const _PageChanged(this.generation, this.page);

  final int generation;
  final PagedState<Event> page;
}

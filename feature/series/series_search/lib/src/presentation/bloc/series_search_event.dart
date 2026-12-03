// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'series_search_bloc.dart';

/// What the search page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories; the
/// bloc's own events (the debounced search, the clear, the history load, a
/// page of results) have no factory.
sealed class SeriesSearchEvent {
  const SeriesSearchEvent();

  /// The field's text changed (every edit, the clear button included).
  const factory SeriesSearchEvent.queryChanged(String text) = _QueryChanged;

  /// A query to search at once: a tapped recent search, or the keyboard's
  /// Search key.
  const factory SeriesSearchEvent.submitted(String text) = _Submitted;

  /// A sort chip was chosen.
  const factory SeriesSearchEvent.sortChanged(RunSort sort) = _SortChanged;

  /// The results scrolled past their load-more threshold.
  const factory SeriesSearchEvent.loadMore() = _LoadMore;

  /// Retry after a failed request (the first page or a later one).
  const factory SeriesSearchEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the results meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory SeriesSearchEvent.refresh(Completer<void> done) = _Refresh;

  /// "Clear" above the recent searches.
  const factory SeriesSearchEvent.clearHistory() = _ClearHistory;

  /// A result was tapped.
  const factory SeriesSearchEvent.open(RunId id) = _Open;
}

final class _QueryChanged extends SeriesSearchEvent {
  const _QueryChanged(this.text);

  final String text;
}

final class _Submitted extends SeriesSearchEvent {
  const _Submitted(this.text);

  final String text;
}

final class _SortChanged extends SeriesSearchEvent {
  const _SortChanged(this.sort);

  final RunSort sort;
}

final class _LoadMore extends SeriesSearchEvent {
  const _LoadMore();
}

final class _Retry extends SeriesSearchEvent {
  const _Retry();
}

final class _Refresh extends SeriesSearchEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _ClearHistory extends SeriesSearchEvent {
  const _ClearHistory();
}

final class _Open extends SeriesSearchEvent {
  const _Open(this.id);

  final RunId id;
}

/// Typing paused on [query] (from `DebouncedQuery`).
final class _Search extends SeriesSearchEvent {
  const _Search(this.query);

  final String query;
}

/// The field became empty after a search fired (from `DebouncedQuery`).
final class _Cleared extends SeriesSearchEvent {
  const _Cleared();
}

/// Reads the saved recent searches, once, when the bloc starts.
final class _LoadHistory extends SeriesSearchEvent {
  const _LoadHistory();
}

/// The paging controller of search [generation] produced a new state.
final class _PageChanged extends SeriesSearchEvent {
  const _PageChanged(this.generation, this.page);

  final int generation;
  final PagedState<Run> page;
}

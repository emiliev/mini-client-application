// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'comics_search_bloc.dart';

/// What the search page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories; the
/// bloc's own events (the debounced search, the clear, the history load, a
/// page of results) have no factory.
sealed class ComicsSearchEvent {
  const ComicsSearchEvent();

  /// The field's text changed (every edit, the clear button included).
  const factory ComicsSearchEvent.queryChanged(String text) = _QueryChanged;

  /// A query to search at once: a tapped recent search, or the keyboard's
  /// Search key.
  const factory ComicsSearchEvent.submitted(String text) = _Submitted;

  /// A sort chip was chosen.
  const factory ComicsSearchEvent.sortChanged(IssueSort sort) = _SortChanged;

  /// The results scrolled past their load-more threshold.
  const factory ComicsSearchEvent.loadMore() = _LoadMore;

  /// Retry after a failed request (the first page or a later one).
  const factory ComicsSearchEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the results meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory ComicsSearchEvent.refresh(Completer<void> done) = _Refresh;

  /// "Clear" above the recent searches.
  const factory ComicsSearchEvent.clearHistory() = _ClearHistory;

  /// A result was tapped.
  const factory ComicsSearchEvent.open(IssueId id) = _Open;
}

final class _QueryChanged extends ComicsSearchEvent {
  const _QueryChanged(this.text);

  final String text;
}

final class _Submitted extends ComicsSearchEvent {
  const _Submitted(this.text);

  final String text;
}

final class _SortChanged extends ComicsSearchEvent {
  const _SortChanged(this.sort);

  final IssueSort sort;
}

final class _LoadMore extends ComicsSearchEvent {
  const _LoadMore();
}

final class _Retry extends ComicsSearchEvent {
  const _Retry();
}

final class _Refresh extends ComicsSearchEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _ClearHistory extends ComicsSearchEvent {
  const _ClearHistory();
}

final class _Open extends ComicsSearchEvent {
  const _Open(this.id);

  final IssueId id;
}

/// Typing paused on [query] (from `DebouncedQuery`).
final class _Search extends ComicsSearchEvent {
  const _Search(this.query);

  final String query;
}

/// The field became empty after a search fired (from `DebouncedQuery`).
final class _Cleared extends ComicsSearchEvent {
  const _Cleared();
}

/// Reads the saved recent searches, once, when the bloc starts.
final class _LoadHistory extends ComicsSearchEvent {
  const _LoadHistory();
}

/// The paging controller of search [generation] produced a new state.
final class _PageChanged extends ComicsSearchEvent {
  const _PageChanged(this.generation, this.page);

  final int generation;
  final PagedState<Issue> page;
}

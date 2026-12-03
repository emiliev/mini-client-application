// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'stories_search_bloc.dart';

/// What the search page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories; the
/// bloc's own events (the debounced search, the clear, the history load, a
/// page of results) have no factory.
sealed class StoriesSearchEvent {
  const StoriesSearchEvent();

  /// The field's text changed (every edit, the clear button included).
  const factory StoriesSearchEvent.queryChanged(String text) = _QueryChanged;

  /// A query to search at once: a tapped recent search, or the keyboard's
  /// Search key.
  const factory StoriesSearchEvent.submitted(String text) = _Submitted;

  /// A sort chip was chosen.
  const factory StoriesSearchEvent.sortChanged(StorySort sort) = _SortChanged;

  /// The results scrolled past their load-more threshold.
  const factory StoriesSearchEvent.loadMore() = _LoadMore;

  /// Retry after a failed request (the first page or a later one).
  const factory StoriesSearchEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the results meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory StoriesSearchEvent.refresh(Completer<void> done) = _Refresh;

  /// "Clear" above the recent searches.
  const factory StoriesSearchEvent.clearHistory() = _ClearHistory;

  /// A result was tapped.
  const factory StoriesSearchEvent.open(StoryId id) = _Open;
}

final class _QueryChanged extends StoriesSearchEvent {
  const _QueryChanged(this.text);

  final String text;
}

final class _Submitted extends StoriesSearchEvent {
  const _Submitted(this.text);

  final String text;
}

final class _SortChanged extends StoriesSearchEvent {
  const _SortChanged(this.sort);

  final StorySort sort;
}

final class _LoadMore extends StoriesSearchEvent {
  const _LoadMore();
}

final class _Retry extends StoriesSearchEvent {
  const _Retry();
}

final class _Refresh extends StoriesSearchEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _ClearHistory extends StoriesSearchEvent {
  const _ClearHistory();
}

final class _Open extends StoriesSearchEvent {
  const _Open(this.id);

  final StoryId id;
}

/// Typing paused on [query] (from `DebouncedQuery`).
final class _Search extends StoriesSearchEvent {
  const _Search(this.query);

  final String query;
}

/// The field became empty after a search fired (from `DebouncedQuery`).
final class _Cleared extends StoriesSearchEvent {
  const _Cleared();
}

/// Reads the saved recent searches, once, when the bloc starts.
final class _LoadHistory extends StoriesSearchEvent {
  const _LoadHistory();
}

/// The paging controller of search [generation] produced a new state.
final class _PageChanged extends StoriesSearchEvent {
  const _PageChanged(this.generation, this.page);

  final int generation;
  final PagedState<Story> page;
}

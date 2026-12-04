// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'help_center_bloc.dart';

/// What the search page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories; the
/// bloc's own events (the debounced search, the clear, the history load, a
/// page of results) have no factory.
sealed class HelpCenterEvent {
  const HelpCenterEvent();

  /// The field's text changed (every edit, the clear button included).
  const factory HelpCenterEvent.queryChanged(String text) = _QueryChanged;

  /// A query to search at once: a tapped recent search, or the keyboard's
  /// Search key.
  const factory HelpCenterEvent.submitted(String text) = _Submitted;

  /// A sort chip was chosen.
  const factory HelpCenterEvent.sortChanged(TopicSort sort) = _SortChanged;

  /// The results scrolled past their load-more threshold.
  const factory HelpCenterEvent.loadMore() = _LoadMore;

  /// Retry after a failed request (the first page or a later one).
  const factory HelpCenterEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the results meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory HelpCenterEvent.refresh(Completer<void> done) = _Refresh;

  /// "Clear" above the recent searches.
  const factory HelpCenterEvent.clearHistory() = _ClearHistory;

  /// A result was tapped.
  const factory HelpCenterEvent.open(TopicId id) = _Open;
}

final class _QueryChanged extends HelpCenterEvent {
  const _QueryChanged(this.text);

  final String text;
}

final class _Submitted extends HelpCenterEvent {
  const _Submitted(this.text);

  final String text;
}

final class _SortChanged extends HelpCenterEvent {
  const _SortChanged(this.sort);

  final TopicSort sort;
}

final class _LoadMore extends HelpCenterEvent {
  const _LoadMore();
}

final class _Retry extends HelpCenterEvent {
  const _Retry();
}

final class _Refresh extends HelpCenterEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _ClearHistory extends HelpCenterEvent {
  const _ClearHistory();
}

final class _Open extends HelpCenterEvent {
  const _Open(this.id);

  final TopicId id;
}

/// Typing paused on [query] (from `DebouncedQuery`).
final class _Search extends HelpCenterEvent {
  const _Search(this.query);

  final String query;
}

/// The field became empty after a search fired (from `DebouncedQuery`).
final class _Cleared extends HelpCenterEvent {
  const _Cleared();
}

/// Reads the saved recent searches, once, when the bloc starts.
final class _LoadHistory extends HelpCenterEvent {
  const _LoadHistory();
}

/// The paging controller of search [generation] produced a new state.
final class _PageChanged extends HelpCenterEvent {
  const _PageChanged(this.generation, this.page);

  final int generation;
  final PagedState<Topic> page;
}

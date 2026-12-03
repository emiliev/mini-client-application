// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'comics_list_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class ComicsListEvent {
  const ComicsListEvent();

  /// Starts over with the first page.
  const factory ComicsListEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory ComicsListEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory ComicsListEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory ComicsListEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory ComicsListEvent.preview(Issue issue) = _Preview;
}

final class _Load extends ComicsListEvent {
  const _Load();
}

final class _LoadMore extends ComicsListEvent {
  const _LoadMore();
}

final class _Retry extends ComicsListEvent {
  const _Retry();
}

final class _Refresh extends ComicsListEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends ComicsListEvent {
  const _Preview(this.issue);

  final Issue issue;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends ComicsListEvent {
  const _PageChanged(this.page);

  final PagedState<Issue> page;
}

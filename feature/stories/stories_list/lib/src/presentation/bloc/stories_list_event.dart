// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'stories_list_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class StoriesListEvent {
  const StoriesListEvent();

  /// Starts over with the first page.
  const factory StoriesListEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory StoriesListEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory StoriesListEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory StoriesListEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory StoriesListEvent.preview(Story story) = _Preview;
}

final class _Load extends StoriesListEvent {
  const _Load();
}

final class _LoadMore extends StoriesListEvent {
  const _LoadMore();
}

final class _Retry extends StoriesListEvent {
  const _Retry();
}

final class _Refresh extends StoriesListEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends StoriesListEvent {
  const _Preview(this.story);

  final Story story;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends StoriesListEvent {
  const _PageChanged(this.page);

  final PagedState<Story> page;
}

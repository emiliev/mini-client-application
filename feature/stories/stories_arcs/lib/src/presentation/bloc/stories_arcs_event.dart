// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'stories_arcs_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class StoriesArcsEvent {
  const StoriesArcsEvent();

  /// Starts over with the first page.
  const factory StoriesArcsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory StoriesArcsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory StoriesArcsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory StoriesArcsEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory StoriesArcsEvent.preview(Arc arc) = _Preview;
}

final class _Load extends StoriesArcsEvent {
  const _Load();
}

final class _LoadMore extends StoriesArcsEvent {
  const _LoadMore();
}

final class _Retry extends StoriesArcsEvent {
  const _Retry();
}

final class _Refresh extends StoriesArcsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends StoriesArcsEvent {
  const _Preview(this.arc);

  final Arc arc;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends StoriesArcsEvent {
  const _PageChanged(this.page);

  final PagedState<Arc> page;
}

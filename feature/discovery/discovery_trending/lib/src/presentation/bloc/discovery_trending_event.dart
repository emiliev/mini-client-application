// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'discovery_trending_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class DiscoveryTrendingEvent {
  const DiscoveryTrendingEvent();

  /// Starts over with the first page.
  const factory DiscoveryTrendingEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory DiscoveryTrendingEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory DiscoveryTrendingEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory DiscoveryTrendingEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory DiscoveryTrendingEvent.preview(Issue issue) = _Preview;
}

final class _Load extends DiscoveryTrendingEvent {
  const _Load();
}

final class _LoadMore extends DiscoveryTrendingEvent {
  const _LoadMore();
}

final class _Retry extends DiscoveryTrendingEvent {
  const _Retry();
}

final class _Refresh extends DiscoveryTrendingEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends DiscoveryTrendingEvent {
  const _Preview(this.issue);

  final Issue issue;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends DiscoveryTrendingEvent {
  const _PageChanged(this.page);

  final PagedState<Issue> page;
}

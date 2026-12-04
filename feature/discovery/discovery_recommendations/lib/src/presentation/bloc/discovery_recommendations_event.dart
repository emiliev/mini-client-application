// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'discovery_recommendations_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class DiscoveryRecommendationsEvent {
  const DiscoveryRecommendationsEvent();

  /// Starts over with the first page.
  const factory DiscoveryRecommendationsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory DiscoveryRecommendationsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory DiscoveryRecommendationsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory DiscoveryRecommendationsEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory DiscoveryRecommendationsEvent.preview(Run run) = _Preview;
}

final class _Load extends DiscoveryRecommendationsEvent {
  const _Load();
}

final class _LoadMore extends DiscoveryRecommendationsEvent {
  const _LoadMore();
}

final class _Retry extends DiscoveryRecommendationsEvent {
  const _Retry();
}

final class _Refresh extends DiscoveryRecommendationsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends DiscoveryRecommendationsEvent {
  const _Preview(this.run);

  final Run run;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends DiscoveryRecommendationsEvent {
  const _PageChanged(this.page);

  final PagedState<Run> page;
}

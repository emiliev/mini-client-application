// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'community_leaderboard_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class CommunityLeaderboardEvent {
  const CommunityLeaderboardEvent();

  /// Starts over with the first page.
  const factory CommunityLeaderboardEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory CommunityLeaderboardEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory CommunityLeaderboardEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory CommunityLeaderboardEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory CommunityLeaderboardEvent.preview(Leader leader) = _Preview;
}

final class _Load extends CommunityLeaderboardEvent {
  const _Load();
}

final class _LoadMore extends CommunityLeaderboardEvent {
  const _LoadMore();
}

final class _Retry extends CommunityLeaderboardEvent {
  const _Retry();
}

final class _Refresh extends CommunityLeaderboardEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends CommunityLeaderboardEvent {
  const _Preview(this.leader);

  final Leader leader;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends CommunityLeaderboardEvent {
  const _PageChanged(this.page);

  final PagedState<Leader> page;
}

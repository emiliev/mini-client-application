// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'profile_achievements_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class ProfileAchievementsEvent {
  const ProfileAchievementsEvent();

  /// Starts over with the first page.
  const factory ProfileAchievementsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory ProfileAchievementsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory ProfileAchievementsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory ProfileAchievementsEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory ProfileAchievementsEvent.preview(Achievement achievement) =
      _Preview;
}

final class _Load extends ProfileAchievementsEvent {
  const _Load();
}

final class _LoadMore extends ProfileAchievementsEvent {
  const _LoadMore();
}

final class _Retry extends ProfileAchievementsEvent {
  const _Retry();
}

final class _Refresh extends ProfileAchievementsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends ProfileAchievementsEvent {
  const _Preview(this.achievement);

  final Achievement achievement;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends ProfileAchievementsEvent {
  const _PageChanged(this.page);

  final PagedState<Achievement> page;
}

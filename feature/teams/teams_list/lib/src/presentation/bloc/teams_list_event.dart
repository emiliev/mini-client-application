// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'teams_list_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class TeamsListEvent {
  const TeamsListEvent();

  /// Starts over with the first page.
  const factory TeamsListEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory TeamsListEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory TeamsListEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory TeamsListEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory TeamsListEvent.preview(Team team) = _Preview;
}

final class _Load extends TeamsListEvent {
  const _Load();
}

final class _LoadMore extends TeamsListEvent {
  const _LoadMore();
}

final class _Retry extends TeamsListEvent {
  const _Retry();
}

final class _Refresh extends TeamsListEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends TeamsListEvent {
  const _Preview(this.team);

  final Team team;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends TeamsListEvent {
  const _PageChanged(this.page);

  final PagedState<Team> page;
}

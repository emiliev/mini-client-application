// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'locations_list_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class LocationsListEvent {
  const LocationsListEvent();

  /// Starts over with the first page.
  const factory LocationsListEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory LocationsListEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory LocationsListEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory LocationsListEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory LocationsListEvent.preview(Location location) = _Preview;
}

final class _Load extends LocationsListEvent {
  const _Load();
}

final class _LoadMore extends LocationsListEvent {
  const _LoadMore();
}

final class _Retry extends LocationsListEvent {
  const _Retry();
}

final class _Refresh extends LocationsListEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends LocationsListEvent {
  const _Preview(this.location);

  final Location location;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends LocationsListEvent {
  const _PageChanged(this.page);

  final PagedState<Location> page;
}

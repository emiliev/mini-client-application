// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'comics_release_calendar_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class ComicsReleaseCalendarEvent {
  const ComicsReleaseCalendarEvent();

  /// Starts over with the first page.
  const factory ComicsReleaseCalendarEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory ComicsReleaseCalendarEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory ComicsReleaseCalendarEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory ComicsReleaseCalendarEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory ComicsReleaseCalendarEvent.preview(Release release) = _Preview;
}

final class _Load extends ComicsReleaseCalendarEvent {
  const _Load();
}

final class _LoadMore extends ComicsReleaseCalendarEvent {
  const _LoadMore();
}

final class _Retry extends ComicsReleaseCalendarEvent {
  const _Retry();
}

final class _Refresh extends ComicsReleaseCalendarEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends ComicsReleaseCalendarEvent {
  const _Preview(this.release);

  final Release release;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends ComicsReleaseCalendarEvent {
  const _PageChanged(this.page);

  final PagedState<Release> page;
}

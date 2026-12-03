// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'series_list_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class SeriesListEvent {
  const SeriesListEvent();

  /// Starts over with the first page.
  const factory SeriesListEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory SeriesListEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory SeriesListEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory SeriesListEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory SeriesListEvent.preview(Run run) = _Preview;
}

final class _Load extends SeriesListEvent {
  const _Load();
}

final class _LoadMore extends SeriesListEvent {
  const _LoadMore();
}

final class _Retry extends SeriesListEvent {
  const _Retry();
}

final class _Refresh extends SeriesListEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends SeriesListEvent {
  const _Preview(this.run);

  final Run run;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends SeriesListEvent {
  const _PageChanged(this.page);

  final PagedState<Run> page;
}

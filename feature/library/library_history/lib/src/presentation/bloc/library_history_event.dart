// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'library_history_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class LibraryHistoryEvent {
  const LibraryHistoryEvent();

  /// Starts over with the first page.
  const factory LibraryHistoryEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory LibraryHistoryEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory LibraryHistoryEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory LibraryHistoryEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory LibraryHistoryEvent.preview(Visit visit) = _Preview;
}

final class _Load extends LibraryHistoryEvent {
  const _Load();
}

final class _LoadMore extends LibraryHistoryEvent {
  const _LoadMore();
}

final class _Retry extends LibraryHistoryEvent {
  const _Retry();
}

final class _Refresh extends LibraryHistoryEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends LibraryHistoryEvent {
  const _Preview(this.visit);

  final Visit visit;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends LibraryHistoryEvent {
  const _PageChanged(this.page);

  final PagedState<Visit> page;
}

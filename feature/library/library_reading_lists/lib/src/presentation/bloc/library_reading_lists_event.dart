// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'library_reading_lists_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class LibraryReadingListsEvent {
  const LibraryReadingListsEvent();

  /// Starts over with the first page.
  const factory LibraryReadingListsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory LibraryReadingListsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory LibraryReadingListsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory LibraryReadingListsEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory LibraryReadingListsEvent.preview(Shelf shelf) = _Preview;
}

final class _Load extends LibraryReadingListsEvent {
  const _Load();
}

final class _LoadMore extends LibraryReadingListsEvent {
  const _LoadMore();
}

final class _Retry extends LibraryReadingListsEvent {
  const _Retry();
}

final class _Refresh extends LibraryReadingListsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends LibraryReadingListsEvent {
  const _Preview(this.shelf);

  final Shelf shelf;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends LibraryReadingListsEvent {
  const _PageChanged(this.page);

  final PagedState<Shelf> page;
}

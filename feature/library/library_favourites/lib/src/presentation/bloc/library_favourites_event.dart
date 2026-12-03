// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'library_favourites_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class LibraryFavouritesEvent {
  const LibraryFavouritesEvent();

  /// Starts over with the first page.
  const factory LibraryFavouritesEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory LibraryFavouritesEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory LibraryFavouritesEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory LibraryFavouritesEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory LibraryFavouritesEvent.preview(Favourite favourite) = _Preview;
}

final class _Load extends LibraryFavouritesEvent {
  const _Load();
}

final class _LoadMore extends LibraryFavouritesEvent {
  const _LoadMore();
}

final class _Retry extends LibraryFavouritesEvent {
  const _Retry();
}

final class _Refresh extends LibraryFavouritesEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends LibraryFavouritesEvent {
  const _Preview(this.favourite);

  final Favourite favourite;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends LibraryFavouritesEvent {
  const _PageChanged(this.page);

  final PagedState<Favourite> page;
}

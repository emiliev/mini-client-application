// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'library_collections_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class LibraryCollectionsEvent {
  const LibraryCollectionsEvent();

  /// Starts over with the first page.
  const factory LibraryCollectionsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory LibraryCollectionsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory LibraryCollectionsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory LibraryCollectionsEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory LibraryCollectionsEvent.preview(Volume volume) = _Preview;
}

final class _Load extends LibraryCollectionsEvent {
  const _Load();
}

final class _LoadMore extends LibraryCollectionsEvent {
  const _LoadMore();
}

final class _Retry extends LibraryCollectionsEvent {
  const _Retry();
}

final class _Refresh extends LibraryCollectionsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends LibraryCollectionsEvent {
  const _Preview(this.volume);

  final Volume volume;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends LibraryCollectionsEvent {
  const _PageChanged(this.page);

  final PagedState<Volume> page;
}

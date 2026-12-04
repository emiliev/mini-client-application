// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'store_catalog_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class StoreCatalogEvent {
  const StoreCatalogEvent();

  /// Starts over with the first page.
  const factory StoreCatalogEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory StoreCatalogEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory StoreCatalogEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory StoreCatalogEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory StoreCatalogEvent.preview(Product product) = _Preview;
}

final class _Load extends StoreCatalogEvent {
  const _Load();
}

final class _LoadMore extends StoreCatalogEvent {
  const _LoadMore();
}

final class _Retry extends StoreCatalogEvent {
  const _Retry();
}

final class _Refresh extends StoreCatalogEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends StoreCatalogEvent {
  const _Preview(this.product);

  final Product product;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends StoreCatalogEvent {
  const _PageChanged(this.page);

  final PagedState<Product> page;
}

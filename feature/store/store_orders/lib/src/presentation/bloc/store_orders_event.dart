// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'store_orders_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class StoreOrdersEvent {
  const StoreOrdersEvent();

  /// Starts over with the first page.
  const factory StoreOrdersEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory StoreOrdersEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory StoreOrdersEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory StoreOrdersEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory StoreOrdersEvent.preview(Purchase purchase) = _Preview;
}

final class _Load extends StoreOrdersEvent {
  const _Load();
}

final class _LoadMore extends StoreOrdersEvent {
  const _LoadMore();
}

final class _Retry extends StoreOrdersEvent {
  const _Retry();
}

final class _Refresh extends StoreOrdersEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends StoreOrdersEvent {
  const _Preview(this.purchase);

  final Purchase purchase;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends StoreOrdersEvent {
  const _PageChanged(this.page);

  final PagedState<Purchase> page;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'store_promotions_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class StorePromotionsEvent {
  const StorePromotionsEvent();

  /// Starts over with the first page.
  const factory StorePromotionsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory StorePromotionsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory StorePromotionsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory StorePromotionsEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory StorePromotionsEvent.preview(Promotion promotion) = _Preview;
}

final class _Load extends StorePromotionsEvent {
  const _Load();
}

final class _LoadMore extends StorePromotionsEvent {
  const _LoadMore();
}

final class _Retry extends StorePromotionsEvent {
  const _Retry();
}

final class _Refresh extends StorePromotionsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends StorePromotionsEvent {
  const _Preview(this.promotion);

  final Promotion promotion;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends StorePromotionsEvent {
  const _PageChanged(this.page);

  final PagedState<Promotion> page;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'community_reviews_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class CommunityReviewsEvent {
  const CommunityReviewsEvent();

  /// Starts over with the first page.
  const factory CommunityReviewsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory CommunityReviewsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory CommunityReviewsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory CommunityReviewsEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory CommunityReviewsEvent.preview(Review review) = _Preview;
}

final class _Load extends CommunityReviewsEvent {
  const _Load();
}

final class _LoadMore extends CommunityReviewsEvent {
  const _LoadMore();
}

final class _Retry extends CommunityReviewsEvent {
  const _Retry();
}

final class _Refresh extends CommunityReviewsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends CommunityReviewsEvent {
  const _Preview(this.review);

  final Review review;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends CommunityReviewsEvent {
  const _PageChanged(this.page);

  final PagedState<Review> page;
}

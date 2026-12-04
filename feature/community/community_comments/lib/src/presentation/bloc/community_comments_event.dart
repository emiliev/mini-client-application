// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'community_comments_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class CommunityCommentsEvent {
  const CommunityCommentsEvent();

  /// Starts over with the first page.
  const factory CommunityCommentsEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory CommunityCommentsEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory CommunityCommentsEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory CommunityCommentsEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory CommunityCommentsEvent.preview(Comment comment) = _Preview;
}

final class _Load extends CommunityCommentsEvent {
  const _Load();
}

final class _LoadMore extends CommunityCommentsEvent {
  const _LoadMore();
}

final class _Retry extends CommunityCommentsEvent {
  const _Retry();
}

final class _Refresh extends CommunityCommentsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends CommunityCommentsEvent {
  const _Preview(this.comment);

  final Comment comment;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends CommunityCommentsEvent {
  const _PageChanged(this.page);

  final PagedState<Comment> page;
}

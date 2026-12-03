// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'news_feed_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class NewsFeedEvent {
  const NewsFeedEvent();

  /// Starts over with the first page.
  const factory NewsFeedEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory NewsFeedEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory NewsFeedEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory NewsFeedEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory NewsFeedEvent.preview(Article article) = _Preview;
}

final class _Load extends NewsFeedEvent {
  const _Load();
}

final class _LoadMore extends NewsFeedEvent {
  const _LoadMore();
}

final class _Retry extends NewsFeedEvent {
  const _Retry();
}

final class _Refresh extends NewsFeedEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends NewsFeedEvent {
  const _Preview(this.article);

  final Article article;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends NewsFeedEvent {
  const _PageChanged(this.page);

  final PagedState<Article> page;
}

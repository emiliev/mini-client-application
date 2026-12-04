// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'notifications_inbox_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class NotificationsInboxEvent {
  const NotificationsInboxEvent();

  /// Starts over with the first page.
  const factory NotificationsInboxEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory NotificationsInboxEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory NotificationsInboxEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory NotificationsInboxEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory NotificationsInboxEvent.preview(Alert alert) = _Preview;
}

final class _Load extends NotificationsInboxEvent {
  const _Load();
}

final class _LoadMore extends NotificationsInboxEvent {
  const _LoadMore();
}

final class _Retry extends NotificationsInboxEvent {
  const _Retry();
}

final class _Refresh extends NotificationsInboxEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends NotificationsInboxEvent {
  const _Preview(this.alert);

  final Alert alert;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends NotificationsInboxEvent {
  const _PageChanged(this.page);

  final PagedState<Alert> page;
}

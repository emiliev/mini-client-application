// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'developer_network_inspector_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class DeveloperNetworkInspectorEvent {
  const DeveloperNetworkInspectorEvent();

  /// Starts over with the first page.
  const factory DeveloperNetworkInspectorEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory DeveloperNetworkInspectorEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory DeveloperNetworkInspectorEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory DeveloperNetworkInspectorEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory DeveloperNetworkInspectorEvent.preview(Request request) =
      _Preview;
}

final class _Load extends DeveloperNetworkInspectorEvent {
  const _Load();
}

final class _LoadMore extends DeveloperNetworkInspectorEvent {
  const _LoadMore();
}

final class _Retry extends DeveloperNetworkInspectorEvent {
  const _Retry();
}

final class _Refresh extends DeveloperNetworkInspectorEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends DeveloperNetworkInspectorEvent {
  const _Preview(this.request);

  final Request request;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends DeveloperNetworkInspectorEvent {
  const _PageChanged(this.page);

  final PagedState<Request> page;
}

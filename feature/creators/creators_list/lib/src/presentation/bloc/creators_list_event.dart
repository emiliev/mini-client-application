// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'creators_list_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class CreatorsListEvent {
  const CreatorsListEvent();

  /// Starts over with the first page.
  const factory CreatorsListEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory CreatorsListEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory CreatorsListEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory CreatorsListEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory CreatorsListEvent.preview(Creator creator) = _Preview;
}

final class _Load extends CreatorsListEvent {
  const _Load();
}

final class _LoadMore extends CreatorsListEvent {
  const _LoadMore();
}

final class _Retry extends CreatorsListEvent {
  const _Retry();
}

final class _Refresh extends CreatorsListEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends CreatorsListEvent {
  const _Preview(this.creator);

  final Creator creator;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends CreatorsListEvent {
  const _PageChanged(this.page);

  final PagedState<Creator> page;
}

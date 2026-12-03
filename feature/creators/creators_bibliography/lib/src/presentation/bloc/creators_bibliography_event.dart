// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'creators_bibliography_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class CreatorsBibliographyEvent {
  const CreatorsBibliographyEvent();

  /// Starts over with the first page.
  const factory CreatorsBibliographyEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory CreatorsBibliographyEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory CreatorsBibliographyEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory CreatorsBibliographyEvent.refresh(Completer<void> done) =
      _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory CreatorsBibliographyEvent.preview(Issue issue) = _Preview;
}

final class _Load extends CreatorsBibliographyEvent {
  const _Load();
}

final class _LoadMore extends CreatorsBibliographyEvent {
  const _LoadMore();
}

final class _Retry extends CreatorsBibliographyEvent {
  const _Retry();
}

final class _Refresh extends CreatorsBibliographyEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends CreatorsBibliographyEvent {
  const _Preview(this.issue);

  final Issue issue;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends CreatorsBibliographyEvent {
  const _PageChanged(this.page);

  final PagedState<Issue> page;
}

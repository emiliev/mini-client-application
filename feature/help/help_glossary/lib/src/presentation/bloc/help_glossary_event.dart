// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'help_glossary_bloc.dart';

/// What the list page asks for. Hand-written sealed events with private cases
/// (Tide), so a page can only create them through the factories.
sealed class HelpGlossaryEvent {
  const HelpGlossaryEvent();

  /// Starts over with the first page.
  const factory HelpGlossaryEvent.load() = _Load;

  /// The grid scrolled past its load-more threshold.
  const factory HelpGlossaryEvent.loadMore() = _LoadMore;

  /// Repeats the request that failed (first page or a later one).
  const factory HelpGlossaryEvent.retry() = _Retry;

  /// Pull to refresh: reloads the first page and keeps the items meanwhile.
  /// [done] completes when the reload settled, so the refresh control closes.
  const factory HelpGlossaryEvent.refresh(Completer<void> done) = _Refresh;

  /// A tile was tapped: its preview opens inside the flow (ignored while a
  /// preview is open).
  const factory HelpGlossaryEvent.preview(Term term) = _Preview;
}

final class _Load extends HelpGlossaryEvent {
  const _Load();
}

final class _LoadMore extends HelpGlossaryEvent {
  const _LoadMore();
}

final class _Retry extends HelpGlossaryEvent {
  const _Retry();
}

final class _Refresh extends HelpGlossaryEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Preview extends HelpGlossaryEvent {
  const _Preview(this.term);

  final Term term;
}

/// Internal: the paging controller produced a new state.
final class _PageChanged extends HelpGlossaryEvent {
  const _PageChanged(this.page);

  final PagedState<Term> page;
}

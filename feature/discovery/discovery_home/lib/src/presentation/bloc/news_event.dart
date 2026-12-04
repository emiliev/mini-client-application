// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'news_bloc.dart';

/// What the news section asks for (Tide's sealed events).
sealed class NewsEvent {
  const NewsEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory NewsEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory NewsEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory NewsEvent.refresh(Completer<void> done) = _Refresh;

  /// A article was tapped.
  const factory NewsEvent.open(Article article) = _Open;
}

final class _Load extends NewsEvent {
  const _Load();
}

final class _Retry extends NewsEvent {
  const _Retry();
}

final class _Refresh extends NewsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends NewsEvent {
  const _Open(this.article);

  final Article article;
}

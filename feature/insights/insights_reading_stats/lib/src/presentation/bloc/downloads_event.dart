// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'downloads_bloc.dart';

/// What the downloads section asks for (Tide's sealed events).
sealed class DownloadsEvent {
  const DownloadsEvent();

  /// The first load: the page adds it once it is shown (F-0056 §1).
  const factory DownloadsEvent.load() = _Load;

  /// Retry after a failure: loads this section again, and only this one.
  const factory DownloadsEvent.retry() = _Retry;

  /// Pull to refresh; [done] completes when the answer arrived.
  const factory DownloadsEvent.refresh(Completer<void> done) = _Refresh;

  /// A download was tapped.
  const factory DownloadsEvent.open(Download download) = _Open;
}

final class _Load extends DownloadsEvent {
  const _Load();
}

final class _Retry extends DownloadsEvent {
  const _Retry();
}

final class _Refresh extends DownloadsEvent {
  const _Refresh(this.done);

  final Completer<void> done;
}

final class _Open extends DownloadsEvent {
  const _Open(this.download);

  final Download download;
}

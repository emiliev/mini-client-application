// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'downloads_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class DownloadsState with _$DownloadsState {
  const factory DownloadsState.loading() = _Loading;

  const factory DownloadsState.ready(List<Download> downloads) = _Ready;

  const factory DownloadsState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory DownloadsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

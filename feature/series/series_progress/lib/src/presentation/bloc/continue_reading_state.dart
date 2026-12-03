// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'continue_reading_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class ContinueReadingState with _$ContinueReadingState {
  const factory ContinueReadingState.loading() = _Loading;

  const factory ContinueReadingState.ready(List<Issue> continueReading) =
      _Ready;

  const factory ContinueReadingState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory ContinueReadingState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

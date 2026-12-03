// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'creators_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class CreatorsState with _$CreatorsState {
  const factory CreatorsState.loading() = _Loading;

  const factory CreatorsState.ready(List<Creator> creators) = _Ready;

  const factory CreatorsState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory CreatorsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

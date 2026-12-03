// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'owned_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class OwnedState with _$OwnedState {
  const factory OwnedState.loading() = _Loading;

  const factory OwnedState.ready(List<Volume> owned) = _Ready;

  const factory OwnedState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory OwnedState.failure(ApiFailure error, {StackTrace? stackTrace}) =
      _Failure;
}

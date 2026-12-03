// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'recent_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class RecentState with _$RecentState {
  const factory RecentState.loading() = _Loading;

  const factory RecentState.ready(List<Visit> recent) = _Ready;

  const factory RecentState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory RecentState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

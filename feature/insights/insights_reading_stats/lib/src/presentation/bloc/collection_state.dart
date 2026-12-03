// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'collection_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class CollectionState with _$CollectionState {
  const factory CollectionState.loading() = _Loading;

  const factory CollectionState.ready(List<Volume> collection) = _Ready;

  const factory CollectionState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory CollectionState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

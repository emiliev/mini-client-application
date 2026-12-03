// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'creator_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class CreatorDetailsState with _$CreatorDetailsState {
  /// The creator is on its way.
  const factory CreatorDetailsState.loading() = _Loading;

  /// The creator.
  const factory CreatorDetailsState.success(Creator creator) = _Success;

  /// No creator has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory CreatorDetailsState.notFound() = _NotFound;

  /// The creator could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory CreatorDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

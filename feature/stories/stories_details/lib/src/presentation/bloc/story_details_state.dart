// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'story_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class StoryDetailsState with _$StoryDetailsState {
  /// The story is on its way.
  const factory StoryDetailsState.loading() = _Loading;

  /// The story.
  const factory StoryDetailsState.success(Story story) = _Success;

  /// No story has this id (`404`). Not a failure: nothing to retry or report.
  const factory StoryDetailsState.notFound() = _NotFound;

  /// The story could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory StoryDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'event_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class EventDetailsState with _$EventDetailsState {
  /// The event is on its way.
  const factory EventDetailsState.loading() = _Loading;

  /// The event.
  const factory EventDetailsState.success(Event event) = _Success;

  /// No event has this id (`404`). Not a failure: nothing to retry or report.
  const factory EventDetailsState.notFound() = _NotFound;

  /// The event could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory EventDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

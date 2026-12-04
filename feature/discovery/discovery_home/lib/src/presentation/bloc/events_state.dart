// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'events_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class EventsState with _$EventsState {
  const factory EventsState.loading() = _Loading;

  const factory EventsState.ready(List<Event> events) = _Ready;

  const factory EventsState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory EventsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

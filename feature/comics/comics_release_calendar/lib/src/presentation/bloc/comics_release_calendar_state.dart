// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'comics_release_calendar_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class ComicsReleaseCalendarState with _$ComicsReleaseCalendarState {
  /// The first page is on its way.
  const factory ComicsReleaseCalendarState.loading() = _Loading;

  /// Something to show: items (perhaps loading or failing more), or a
  /// settled empty list.
  const factory ComicsReleaseCalendarState.success(PagedState<Release> page) =
      _Success;

  /// The first page failed. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory ComicsReleaseCalendarState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

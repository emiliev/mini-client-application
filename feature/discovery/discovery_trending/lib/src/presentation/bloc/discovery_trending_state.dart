// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'discovery_trending_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class DiscoveryTrendingState with _$DiscoveryTrendingState {
  /// The first page is on its way.
  const factory DiscoveryTrendingState.loading() = _Loading;

  /// Something to show: items (perhaps loading or failing more), or a
  /// settled empty list.
  const factory DiscoveryTrendingState.success(PagedState<Issue> page) =
      _Success;

  /// The first page failed. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory DiscoveryTrendingState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

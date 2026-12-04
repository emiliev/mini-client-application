// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'service_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class ServiceDetailsState with _$ServiceDetailsState {
  /// The service is on its way.
  const factory ServiceDetailsState.loading() = _Loading;

  /// The service.
  const factory ServiceDetailsState.success(Service service) = _Success;

  /// No service has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory ServiceDetailsState.notFound() = _NotFound;

  /// The service could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory ServiceDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

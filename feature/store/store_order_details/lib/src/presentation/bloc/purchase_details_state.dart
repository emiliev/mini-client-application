// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'purchase_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class PurchaseDetailsState with _$PurchaseDetailsState {
  /// The purchase is on its way.
  const factory PurchaseDetailsState.loading() = _Loading;

  /// The purchase.
  const factory PurchaseDetailsState.success(Purchase purchase) = _Success;

  /// No purchase has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory PurchaseDetailsState.notFound() = _NotFound;

  /// The purchase could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory PurchaseDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

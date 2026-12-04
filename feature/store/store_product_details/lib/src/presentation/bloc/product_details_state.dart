// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'product_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class ProductDetailsState with _$ProductDetailsState {
  /// The product is on its way.
  const factory ProductDetailsState.loading() = _Loading;

  /// The product.
  const factory ProductDetailsState.success(Product product) = _Success;

  /// No product has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory ProductDetailsState.notFound() = _NotFound;

  /// The product could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory ProductDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:store_product_details/src/domain/model/product.dart';
import 'package:store_product_details/src/domain/repository/store_product_details_repository.dart';
import 'package:store_product_details/src/flow/store_product_details_flow_state.dart';

part 'product_details_bloc.freezed.dart';
part 'product_details_event.dart';
part 'product_details_state.dart';

/// The details page's bloc: loads the product.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class ProductDetailsBloc
    extends McBloc<ProductDetailsEvent, ProductDetailsState> {
  ProductDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const ProductDetailsState.loading(), monitoring: monitoring) {
    on<ProductDetailsEvent>(_onEvent);
    add(const ProductDetailsEvent.load());
  }

  final StoreProductDetailsRepository _repository;
  final FeatureFlowController<StoreProductDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    ProductDetailsEvent event,
    Emitter<ProductDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const ProductDetailsState.loading());
          final result = await _repository.fetchProduct(_flow.state.productId);
          emit(
            result.fold(
              ProductDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const ProductDetailsState.notFound()
                  : ProductDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

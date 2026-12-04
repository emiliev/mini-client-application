// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:store_order_details/src/domain/model/purchase.dart';
import 'package:store_order_details/src/domain/repository/store_order_details_repository.dart';
import 'package:store_order_details/src/flow/store_order_details_flow_state.dart';

part 'purchase_details_bloc.freezed.dart';
part 'purchase_details_event.dart';
part 'purchase_details_state.dart';

/// The details page's bloc: loads the purchase.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class PurchaseDetailsBloc
    extends McBloc<PurchaseDetailsEvent, PurchaseDetailsState> {
  PurchaseDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const PurchaseDetailsState.loading(), monitoring: monitoring) {
    on<PurchaseDetailsEvent>(_onEvent);
    add(const PurchaseDetailsEvent.load());
  }

  final StoreOrderDetailsRepository _repository;
  final FeatureFlowController<StoreOrderDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    PurchaseDetailsEvent event,
    Emitter<PurchaseDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const PurchaseDetailsState.loading());
          final result = await _repository.fetchPurchase(
            _flow.state.purchaseId,
          );
          emit(
            result.fold(
              PurchaseDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const PurchaseDetailsState.notFound()
                  : PurchaseDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

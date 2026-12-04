// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/domain/model/purchases_query.dart';
import 'package:store_orders/src/domain/repository/store_orders_repository.dart';
import 'package:store_orders/src/flow/store_orders_flow_state.dart';

part 'store_orders_bloc.freezed.dart';
part 'store_orders_event.dart';
part 'store_orders_state.dart';

/// Purchases per request.
const int purchasesPageSize = 24;

/// The list page's bloc: pages of purchases through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class StoreOrdersBloc extends McBloc<StoreOrdersEvent, StoreOrdersState> {
  StoreOrdersBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const StoreOrdersState.loading(), monitoring: monitoring) {
    _paging = PagingController<Purchase>(
      fetcher: (request) => _repository.fetchPage(
        PurchasesQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: purchasesPageSize,
    );
    on<StoreOrdersEvent>(_onEvent);
    add(const StoreOrdersEvent.load());
  }

  final StoreOrdersRepository _repository;
  final FeatureFlowController<StoreOrdersFlowState> _flow;
  late final PagingController<Purchase> _paging;

  Future<void> _onEvent(
    StoreOrdersEvent event,
    Emitter<StoreOrdersState> emit,
  ) async {
    switch (event) {
      case _Load():
        await _paging.loadFirst();
      case _LoadMore():
        await _paging.loadMore();
      case _Retry():
        await _paging.retry();
      case _Refresh(:final done):
        try {
          await _paging.refresh();
        } finally {
          done.complete();
        }
      case _Preview(:final purchase):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: purchase));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static StoreOrdersState _toState(PagedState<Purchase> page) => switch (page) {
    PagedState(items: [], failure: final failure?) => StoreOrdersState.failure(
      failure,
    ),
    PagedState(items: [], hasReachedEnd: false) =>
      const StoreOrdersState.loading(),
    _ => StoreOrdersState.success(page),
  };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

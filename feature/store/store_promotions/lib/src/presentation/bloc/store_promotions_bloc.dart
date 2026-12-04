// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/domain/model/promotions_query.dart';
import 'package:store_promotions/src/domain/repository/store_promotions_repository.dart';
import 'package:store_promotions/src/flow/store_promotions_flow_state.dart';

part 'store_promotions_bloc.freezed.dart';
part 'store_promotions_event.dart';
part 'store_promotions_state.dart';

/// Promotions per request.
const int promotionsPageSize = 24;

/// The list page's bloc: pages of promotions through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class StorePromotionsBloc
    extends McBloc<StorePromotionsEvent, StorePromotionsState> {
  StorePromotionsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const StorePromotionsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Promotion>(
      fetcher: (request) => _repository.fetchPage(
        PromotionsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: promotionsPageSize,
    );
    on<StorePromotionsEvent>(_onEvent);
    add(const StorePromotionsEvent.load());
  }

  final StorePromotionsRepository _repository;
  final FeatureFlowController<StorePromotionsFlowState> _flow;
  late final PagingController<Promotion> _paging;

  Future<void> _onEvent(
    StorePromotionsEvent event,
    Emitter<StorePromotionsState> emit,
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
      case _Preview(:final promotion):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: promotion));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static StorePromotionsState _toState(PagedState<Promotion> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          StorePromotionsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const StorePromotionsState.loading(),
        _ => StorePromotionsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

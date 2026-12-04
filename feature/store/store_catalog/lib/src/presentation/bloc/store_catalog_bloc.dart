// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/domain/model/products_query.dart';
import 'package:store_catalog/src/domain/repository/store_catalog_repository.dart';
import 'package:store_catalog/src/flow/store_catalog_flow_state.dart';

part 'store_catalog_bloc.freezed.dart';
part 'store_catalog_event.dart';
part 'store_catalog_state.dart';

/// Products per request.
const int productsPageSize = 20;

/// The list page's bloc: pages of products through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class StoreCatalogBloc
    extends McBloc<StoreCatalogEvent, StoreCatalogState> {
  StoreCatalogBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const StoreCatalogState.loading(), monitoring: monitoring) {
    _paging = PagingController<Product>(
      fetcher: (request) => _repository.fetchPage(
        ProductsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: productsPageSize,
    );
    on<StoreCatalogEvent>(_onEvent);
    add(const StoreCatalogEvent.load());
  }

  final StoreCatalogRepository _repository;
  final FeatureFlowController<StoreCatalogFlowState> _flow;
  late final PagingController<Product> _paging;

  Future<void> _onEvent(
    StoreCatalogEvent event,
    Emitter<StoreCatalogState> emit,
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
      case _Preview(:final product):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: product));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static StoreCatalogState _toState(PagedState<Product> page) => switch (page) {
    PagedState(items: [], failure: final failure?) => StoreCatalogState.failure(
      failure,
    ),
    PagedState(items: [], hasReachedEnd: false) =>
      const StoreCatalogState.loading(),
    _ => StoreCatalogState.success(page),
  };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

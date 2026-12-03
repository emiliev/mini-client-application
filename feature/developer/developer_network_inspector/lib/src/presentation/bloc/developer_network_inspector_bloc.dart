// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/domain/model/requests_query.dart';
import 'package:developer_network_inspector/src/domain/repository/developer_network_inspector_repository.dart';
import 'package:developer_network_inspector/src/flow/developer_network_inspector_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'developer_network_inspector_bloc.freezed.dart';
part 'developer_network_inspector_event.dart';
part 'developer_network_inspector_state.dart';

/// Requests per request.
const int requestsPageSize = 24;

/// The list page's bloc: pages of requests through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class DeveloperNetworkInspectorBloc
    extends
        McBloc<DeveloperNetworkInspectorEvent, DeveloperNetworkInspectorState> {
  DeveloperNetworkInspectorBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(
        const DeveloperNetworkInspectorState.loading(),
        monitoring: monitoring,
      ) {
    _paging = PagingController<Request>(
      fetcher: (request) => _repository.fetchPage(
        RequestsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: requestsPageSize,
    );
    on<DeveloperNetworkInspectorEvent>(_onEvent);
    add(const DeveloperNetworkInspectorEvent.load());
  }

  final DeveloperNetworkInspectorRepository _repository;
  final FeatureFlowController<DeveloperNetworkInspectorFlowState> _flow;
  late final PagingController<Request> _paging;

  Future<void> _onEvent(
    DeveloperNetworkInspectorEvent event,
    Emitter<DeveloperNetworkInspectorState> emit,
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
      case _Preview(:final request):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: request));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static DeveloperNetworkInspectorState _toState(PagedState<Request> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          DeveloperNetworkInspectorState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const DeveloperNetworkInspectorState.loading(),
        _ => DeveloperNetworkInspectorState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

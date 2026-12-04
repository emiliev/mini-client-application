// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:discovery_recommendations/src/domain/model/run.dart';
import 'package:discovery_recommendations/src/domain/model/runs_query.dart';
import 'package:discovery_recommendations/src/domain/repository/discovery_recommendations_repository.dart';
import 'package:discovery_recommendations/src/flow/discovery_recommendations_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'discovery_recommendations_bloc.freezed.dart';
part 'discovery_recommendations_event.dart';
part 'discovery_recommendations_state.dart';

/// Runs per request.
const int runsPageSize = 24;

/// The list page's bloc: pages of runs through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class DiscoveryRecommendationsBloc
    extends
        McBloc<DiscoveryRecommendationsEvent, DiscoveryRecommendationsState> {
  DiscoveryRecommendationsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(
        const DiscoveryRecommendationsState.loading(),
        monitoring: monitoring,
      ) {
    _paging = PagingController<Run>(
      fetcher: (request) => _repository.fetchPage(
        RunsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: runsPageSize,
    );
    on<DiscoveryRecommendationsEvent>(_onEvent);
    add(const DiscoveryRecommendationsEvent.load());
  }

  final DiscoveryRecommendationsRepository _repository;
  final FeatureFlowController<DiscoveryRecommendationsFlowState> _flow;
  late final PagingController<Run> _paging;

  Future<void> _onEvent(
    DiscoveryRecommendationsEvent event,
    Emitter<DiscoveryRecommendationsState> emit,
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
      case _Preview(:final run):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: run));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static DiscoveryRecommendationsState _toState(PagedState<Run> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          DiscoveryRecommendationsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const DiscoveryRecommendationsState.loading(),
        _ => DiscoveryRecommendationsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

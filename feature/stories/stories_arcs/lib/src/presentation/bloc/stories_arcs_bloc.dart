// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/domain/model/arcs_query.dart';
import 'package:stories_arcs/src/domain/repository/stories_arcs_repository.dart';
import 'package:stories_arcs/src/flow/stories_arcs_flow_state.dart';

part 'stories_arcs_bloc.freezed.dart';
part 'stories_arcs_event.dart';
part 'stories_arcs_state.dart';

/// Arcs per request.
const int arcsPageSize = 20;

/// The list page's bloc: pages of arcs through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class StoriesArcsBloc extends McBloc<StoriesArcsEvent, StoriesArcsState> {
  StoriesArcsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const StoriesArcsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Arc>(
      fetcher: (request) => _repository.fetchPage(
        ArcsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: arcsPageSize,
    );
    on<StoriesArcsEvent>(_onEvent);
    add(const StoriesArcsEvent.load());
  }

  final StoriesArcsRepository _repository;
  final FeatureFlowController<StoriesArcsFlowState> _flow;
  late final PagingController<Arc> _paging;

  Future<void> _onEvent(
    StoriesArcsEvent event,
    Emitter<StoriesArcsState> emit,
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
      case _Preview(:final arc):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: arc));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static StoriesArcsState _toState(PagedState<Arc> page) => switch (page) {
    PagedState(items: [], failure: final failure?) => StoriesArcsState.failure(
      failure,
    ),
    PagedState(items: [], hasReachedEnd: false) =>
      const StoriesArcsState.loading(),
    _ => StoriesArcsState.success(page),
  };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

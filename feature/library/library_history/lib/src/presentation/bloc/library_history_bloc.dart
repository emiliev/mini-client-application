// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/domain/model/visits_query.dart';
import 'package:library_history/src/domain/repository/library_history_repository.dart';
import 'package:library_history/src/flow/library_history_flow_state.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'library_history_bloc.freezed.dart';
part 'library_history_event.dart';
part 'library_history_state.dart';

/// Visits per request.
const int visitsPageSize = 24;

/// The list page's bloc: pages of visits through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class LibraryHistoryBloc
    extends McBloc<LibraryHistoryEvent, LibraryHistoryState> {
  LibraryHistoryBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const LibraryHistoryState.loading(), monitoring: monitoring) {
    _paging = PagingController<Visit>(
      fetcher: (request) => _repository.fetchPage(
        VisitsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: visitsPageSize,
    );
    on<LibraryHistoryEvent>(_onEvent);
    add(const LibraryHistoryEvent.load());
  }

  final LibraryHistoryRepository _repository;
  final FeatureFlowController<LibraryHistoryFlowState> _flow;
  late final PagingController<Visit> _paging;

  Future<void> _onEvent(
    LibraryHistoryEvent event,
    Emitter<LibraryHistoryState> emit,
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
      case _Preview(:final visit):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: visit));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static LibraryHistoryState _toState(PagedState<Visit> page) => switch (page) {
    PagedState(items: [], failure: final failure?) =>
      LibraryHistoryState.failure(failure),
    PagedState(items: [], hasReachedEnd: false) =>
      const LibraryHistoryState.loading(),
    _ => LibraryHistoryState.success(page),
  };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

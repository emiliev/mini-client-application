// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:comics_list/src/domain/model/issue.dart';
import 'package:comics_list/src/domain/model/issues_query.dart';
import 'package:comics_list/src/domain/repository/comics_list_repository.dart';
import 'package:comics_list/src/flow/comics_list_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'comics_list_bloc.freezed.dart';
part 'comics_list_event.dart';
part 'comics_list_state.dart';

/// Issues per request.
const int issuesPageSize = 20;

/// The list page's bloc: pages of issues through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class ComicsListBloc extends McBloc<ComicsListEvent, ComicsListState> {
  ComicsListBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const ComicsListState.loading(), monitoring: monitoring) {
    _paging = PagingController<Issue>(
      fetcher: (request) => _repository.fetchPage(
        IssuesQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: issuesPageSize,
    );
    on<ComicsListEvent>(_onEvent);
    add(const ComicsListEvent.load());
  }

  final ComicsListRepository _repository;
  final FeatureFlowController<ComicsListFlowState> _flow;
  late final PagingController<Issue> _paging;

  Future<void> _onEvent(
    ComicsListEvent event,
    Emitter<ComicsListState> emit,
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
      case _Preview(:final issue):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: issue));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static ComicsListState _toState(PagedState<Issue> page) => switch (page) {
    PagedState(items: [], failure: final failure?) => ComicsListState.failure(
      failure,
    ),
    PagedState(items: [], hasReachedEnd: false) =>
      const ComicsListState.loading(),
    _ => ComicsListState.success(page),
  };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

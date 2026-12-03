// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/domain/model/releases_query.dart';
import 'package:comics_release_calendar/src/domain/repository/comics_release_calendar_repository.dart';
import 'package:comics_release_calendar/src/flow/comics_release_calendar_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'comics_release_calendar_bloc.freezed.dart';
part 'comics_release_calendar_event.dart';
part 'comics_release_calendar_state.dart';

/// Releases per request.
const int releasesPageSize = 24;

/// The list page's bloc: pages of releases through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class ComicsReleaseCalendarBloc
    extends McBloc<ComicsReleaseCalendarEvent, ComicsReleaseCalendarState> {
  ComicsReleaseCalendarBloc(this._repository, this._flow, Monitoring monitoring)
    : super(
        const ComicsReleaseCalendarState.loading(),
        monitoring: monitoring,
      ) {
    _paging = PagingController<Release>(
      fetcher: (request) => _repository.fetchPage(
        ReleasesQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: releasesPageSize,
    );
    on<ComicsReleaseCalendarEvent>(_onEvent);
    add(const ComicsReleaseCalendarEvent.load());
  }

  final ComicsReleaseCalendarRepository _repository;
  final FeatureFlowController<ComicsReleaseCalendarFlowState> _flow;
  late final PagingController<Release> _paging;

  Future<void> _onEvent(
    ComicsReleaseCalendarEvent event,
    Emitter<ComicsReleaseCalendarState> emit,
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
      case _Preview(:final release):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: release));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static ComicsReleaseCalendarState _toState(PagedState<Release> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          ComicsReleaseCalendarState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const ComicsReleaseCalendarState.loading(),
        _ => ComicsReleaseCalendarState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

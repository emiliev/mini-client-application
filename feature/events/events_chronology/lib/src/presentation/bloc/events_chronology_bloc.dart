// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:events_chronology/src/domain/model/event.dart';
import 'package:events_chronology/src/domain/model/events_query.dart';
import 'package:events_chronology/src/domain/repository/events_chronology_repository.dart';
import 'package:events_chronology/src/flow/events_chronology_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'events_chronology_bloc.freezed.dart';
part 'events_chronology_event.dart';
part 'events_chronology_state.dart';

/// Events per request.
const int eventsPageSize = 24;

/// The list page's bloc: pages of events through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class EventsChronologyBloc
    extends McBloc<EventsChronologyEvent, EventsChronologyState> {
  EventsChronologyBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const EventsChronologyState.loading(), monitoring: monitoring) {
    _paging = PagingController<Event>(
      fetcher: (request) => _repository.fetchPage(
        EventsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: eventsPageSize,
    );
    on<EventsChronologyEvent>(_onEvent);
    add(const EventsChronologyEvent.load());
  }

  final EventsChronologyRepository _repository;
  final FeatureFlowController<EventsChronologyFlowState> _flow;
  late final PagingController<Event> _paging;

  Future<void> _onEvent(
    EventsChronologyEvent event,
    Emitter<EventsChronologyState> emit,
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
      case _Preview(:final event):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: event));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static EventsChronologyState _toState(PagedState<Event> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          EventsChronologyState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const EventsChronologyState.loading(),
        _ => EventsChronologyState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

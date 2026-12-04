// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/domain/model/alerts_query.dart';
import 'package:notifications_inbox/src/domain/repository/notifications_inbox_repository.dart';
import 'package:notifications_inbox/src/flow/notifications_inbox_flow_state.dart';

part 'notifications_inbox_bloc.freezed.dart';
part 'notifications_inbox_event.dart';
part 'notifications_inbox_state.dart';

/// Alerts per request.
const int alertsPageSize = 24;

/// The list page's bloc: pages of alerts through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class NotificationsInboxBloc
    extends McBloc<NotificationsInboxEvent, NotificationsInboxState> {
  NotificationsInboxBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const NotificationsInboxState.loading(), monitoring: monitoring) {
    _paging = PagingController<Alert>(
      fetcher: (request) => _repository.fetchPage(
        AlertsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: alertsPageSize,
    );
    on<NotificationsInboxEvent>(_onEvent);
    add(const NotificationsInboxEvent.load());
  }

  final NotificationsInboxRepository _repository;
  final FeatureFlowController<NotificationsInboxFlowState> _flow;
  late final PagingController<Alert> _paging;

  Future<void> _onEvent(
    NotificationsInboxEvent event,
    Emitter<NotificationsInboxState> emit,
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
      case _Preview(:final alert):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: alert));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static NotificationsInboxState _toState(PagedState<Alert> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          NotificationsInboxState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const NotificationsInboxState.loading(),
        _ => NotificationsInboxState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

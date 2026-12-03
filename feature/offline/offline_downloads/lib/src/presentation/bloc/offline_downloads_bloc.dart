// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/domain/model/downloads_query.dart';
import 'package:offline_downloads/src/domain/repository/offline_downloads_repository.dart';
import 'package:offline_downloads/src/flow/offline_downloads_flow_state.dart';

part 'offline_downloads_bloc.freezed.dart';
part 'offline_downloads_event.dart';
part 'offline_downloads_state.dart';

/// Downloads per request.
const int downloadsPageSize = 24;

/// The list page's bloc: pages of downloads through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class OfflineDownloadsBloc
    extends McBloc<OfflineDownloadsEvent, OfflineDownloadsState> {
  OfflineDownloadsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const OfflineDownloadsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Download>(
      fetcher: (request) => _repository.fetchPage(
        DownloadsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: downloadsPageSize,
    );
    on<OfflineDownloadsEvent>(_onEvent);
    add(const OfflineDownloadsEvent.load());
  }

  final OfflineDownloadsRepository _repository;
  final FeatureFlowController<OfflineDownloadsFlowState> _flow;
  late final PagingController<Download> _paging;

  Future<void> _onEvent(
    OfflineDownloadsEvent event,
    Emitter<OfflineDownloadsState> emit,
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
      case _Preview(:final download):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: download));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static OfflineDownloadsState _toState(PagedState<Download> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          OfflineDownloadsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const OfflineDownloadsState.loading(),
        _ => OfflineDownloadsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

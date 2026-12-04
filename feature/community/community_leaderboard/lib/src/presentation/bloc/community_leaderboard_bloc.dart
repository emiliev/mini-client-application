// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/domain/model/leaders_query.dart';
import 'package:community_leaderboard/src/domain/repository/community_leaderboard_repository.dart';
import 'package:community_leaderboard/src/flow/community_leaderboard_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'community_leaderboard_bloc.freezed.dart';
part 'community_leaderboard_event.dart';
part 'community_leaderboard_state.dart';

/// Leaders per request.
const int leadersPageSize = 20;

/// The list page's bloc: pages of leaders through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class CommunityLeaderboardBloc
    extends McBloc<CommunityLeaderboardEvent, CommunityLeaderboardState> {
  CommunityLeaderboardBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const CommunityLeaderboardState.loading(), monitoring: monitoring) {
    _paging = PagingController<Leader>(
      fetcher: (request) => _repository.fetchPage(
        LeadersQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: leadersPageSize,
    );
    on<CommunityLeaderboardEvent>(_onEvent);
    add(const CommunityLeaderboardEvent.load());
  }

  final CommunityLeaderboardRepository _repository;
  final FeatureFlowController<CommunityLeaderboardFlowState> _flow;
  late final PagingController<Leader> _paging;

  Future<void> _onEvent(
    CommunityLeaderboardEvent event,
    Emitter<CommunityLeaderboardState> emit,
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
      case _Preview(:final leader):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: leader));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static CommunityLeaderboardState _toState(PagedState<Leader> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          CommunityLeaderboardState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const CommunityLeaderboardState.loading(),
        _ => CommunityLeaderboardState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

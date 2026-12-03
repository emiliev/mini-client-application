// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/domain/model/achievements_query.dart';
import 'package:profile_achievements/src/domain/repository/profile_achievements_repository.dart';
import 'package:profile_achievements/src/flow/profile_achievements_flow_state.dart';

part 'profile_achievements_bloc.freezed.dart';
part 'profile_achievements_event.dart';
part 'profile_achievements_state.dart';

/// Achievements per request.
const int achievementsPageSize = 24;

/// The list page's bloc: pages of achievements through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class ProfileAchievementsBloc
    extends McBloc<ProfileAchievementsEvent, ProfileAchievementsState> {
  ProfileAchievementsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const ProfileAchievementsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Achievement>(
      fetcher: (request) => _repository.fetchPage(
        AchievementsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: achievementsPageSize,
    );
    on<ProfileAchievementsEvent>(_onEvent);
    add(const ProfileAchievementsEvent.load());
  }

  final ProfileAchievementsRepository _repository;
  final FeatureFlowController<ProfileAchievementsFlowState> _flow;
  late final PagingController<Achievement> _paging;

  Future<void> _onEvent(
    ProfileAchievementsEvent event,
    Emitter<ProfileAchievementsState> emit,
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
      case _Preview(:final achievement):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: achievement));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static ProfileAchievementsState _toState(PagedState<Achievement> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          ProfileAchievementsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const ProfileAchievementsState.loading(),
        _ => ProfileAchievementsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}

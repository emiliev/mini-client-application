// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:series_progress/src/domain/model/series_progress.dart';
import 'package:series_progress/src/domain/model/series_progress_analytics.dart';
import 'package:series_progress/src/domain/repository/series_progress_repository.dart';
import 'package:series_progress/src/navigator/series_progress_navigator.dart';
import 'package:series_progress/src/presentation/bloc/series_progress_section_bloc.dart';

part 'following_bloc.freezed.dart';
part 'following_event.dart';
part 'following_state.dart';

/// The following section: loads on its own, and hands a tapped run over.
@injectable
final class FollowingBloc
    extends
        SeriesProgressSectionBloc<FollowingEvent, FollowingState, List<Run>> {
  FollowingBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const FollowingState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: SeriesProgressSection.following,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<FollowingEvent>(_onEvent);
  }

  final SeriesProgressRepository _repository;
  final SeriesProgressNavigator _navigator;

  Future<void> _onEvent(
    FollowingEvent event,
    Emitter<FollowingState> emit,
  ) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final run):
        // mcgen:keep following.open
        if (startOpenGuard(run.id.value)) {
          tracker.itemTapped(
            section,
            SeriesProgressItemKind.run,
            '${run.id.value}',
          );
          _navigator.openRun(run.id);
        }
      // mcgen:end following.open
    }
  }

  @override
  Future<Result<List<Run>, ApiFailure>> fetch() => _repository.fetchFollowing();

  @override
  bool isEmptyData(List<Run> data) => data.isEmpty;

  @override
  FollowingState loadingState() => const FollowingState.loading();

  @override
  FollowingState readyState(List<Run> data) => FollowingState.ready(data);

  @override
  FollowingState emptyState() => const FollowingState.empty();

  @override
  FollowingState failureState(ApiFailure error) =>
      FollowingState.failure(error);
}

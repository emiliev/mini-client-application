// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats_analytics.dart';
import 'package:insights_reading_stats/src/domain/repository/insights_reading_stats_repository.dart';
import 'package:insights_reading_stats/src/navigator/insights_reading_stats_navigator.dart';
import 'package:insights_reading_stats/src/presentation/bloc/insights_reading_stats_section_bloc.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';

part 'recent_bloc.freezed.dart';
part 'recent_event.dart';
part 'recent_state.dart';

/// The recent section: loads on its own, and hands a tapped visit over.
@injectable
final class RecentBloc
    extends
        InsightsReadingStatsSectionBloc<RecentEvent, RecentState, List<Visit>> {
  RecentBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const RecentState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: InsightsReadingStatsSection.recent,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<RecentEvent>(_onEvent);
  }

  final InsightsReadingStatsRepository _repository;
  final InsightsReadingStatsNavigator _navigator;

  Future<void> _onEvent(RecentEvent event, Emitter<RecentState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final visit):
        // mcgen:keep recent.open
        if (startOpenGuard(visit.id.value)) {
          tracker.itemTapped(
            section,
            InsightsReadingStatsItemKind.visit,
            '${visit.id.value}',
          );
          _navigator.openVisit(visit.id);
        }
      // mcgen:end recent.open
    }
  }

  @override
  Future<Result<List<Visit>, ApiFailure>> fetch() => _repository.fetchRecent();

  @override
  bool isEmptyData(List<Visit> data) => data.isEmpty;

  @override
  RecentState loadingState() => const RecentState.loading();

  @override
  RecentState readyState(List<Visit> data) => RecentState.ready(data);

  @override
  RecentState emptyState() => const RecentState.empty();

  @override
  RecentState failureState(ApiFailure error) => RecentState.failure(error);
}

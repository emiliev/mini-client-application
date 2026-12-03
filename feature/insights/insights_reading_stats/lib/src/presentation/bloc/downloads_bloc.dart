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

part 'downloads_bloc.freezed.dart';
part 'downloads_event.dart';
part 'downloads_state.dart';

/// The downloads section: loads on its own, and hands a tapped download over.
@injectable
final class DownloadsBloc
    extends
        InsightsReadingStatsSectionBloc<
          DownloadsEvent,
          DownloadsState,
          List<Download>
        > {
  DownloadsBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const DownloadsState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: InsightsReadingStatsSection.downloads,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<DownloadsEvent>(_onEvent);
  }

  final InsightsReadingStatsRepository _repository;
  final InsightsReadingStatsNavigator _navigator;

  Future<void> _onEvent(
    DownloadsEvent event,
    Emitter<DownloadsState> emit,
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
      case _Open(:final download):
        // mcgen:keep downloads.open
        if (startOpenGuard(download.id.value)) {
          tracker.itemTapped(
            section,
            InsightsReadingStatsItemKind.download,
            '${download.id.value}',
          );
          _navigator.openDownload(download.id);
        }
      // mcgen:end downloads.open
    }
  }

  @override
  Future<Result<List<Download>, ApiFailure>> fetch() =>
      _repository.fetchDownloads();

  @override
  bool isEmptyData(List<Download> data) => data.isEmpty;

  @override
  DownloadsState loadingState() => const DownloadsState.loading();

  @override
  DownloadsState readyState(List<Download> data) => DownloadsState.ready(data);

  @override
  DownloadsState emptyState() => const DownloadsState.empty();

  @override
  DownloadsState failureState(ApiFailure error) =>
      DownloadsState.failure(error);
}

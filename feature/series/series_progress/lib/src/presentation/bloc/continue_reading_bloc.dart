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

part 'continue_reading_bloc.freezed.dart';
part 'continue_reading_event.dart';
part 'continue_reading_state.dart';

/// The continueReading section: loads on its own, and hands a tapped issue over.
@injectable
final class ContinueReadingBloc
    extends
        SeriesProgressSectionBloc<
          ContinueReadingEvent,
          ContinueReadingState,
          List<Issue>
        > {
  ContinueReadingBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const ContinueReadingState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: SeriesProgressSection.continueReading,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<ContinueReadingEvent>(_onEvent);
  }

  final SeriesProgressRepository _repository;
  final SeriesProgressNavigator _navigator;

  Future<void> _onEvent(
    ContinueReadingEvent event,
    Emitter<ContinueReadingState> emit,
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
      case _Open(:final issue):
        // mcgen:keep continueReading.open
        if (startOpenGuard(issue.id.value)) {
          tracker.itemTapped(
            section,
            SeriesProgressItemKind.issue,
            '${issue.id.value}',
          );
          _navigator.openIssue(issue.id);
        }
      // mcgen:end continueReading.open
    }
  }

  @override
  Future<Result<List<Issue>, ApiFailure>> fetch() =>
      _repository.fetchContinueReading();

  @override
  bool isEmptyData(List<Issue> data) => data.isEmpty;

  @override
  ContinueReadingState loadingState() => const ContinueReadingState.loading();

  @override
  ContinueReadingState readyState(List<Issue> data) =>
      ContinueReadingState.ready(data);

  @override
  ContinueReadingState emptyState() => const ContinueReadingState.empty();

  @override
  ContinueReadingState failureState(ApiFailure error) =>
      ContinueReadingState.failure(error);
}

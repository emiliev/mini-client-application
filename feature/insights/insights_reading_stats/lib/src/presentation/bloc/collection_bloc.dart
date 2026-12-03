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

part 'collection_bloc.freezed.dart';
part 'collection_event.dart';
part 'collection_state.dart';

/// The collection section: loads on its own, and hands a tapped volume over.
@injectable
final class CollectionBloc
    extends
        InsightsReadingStatsSectionBloc<
          CollectionEvent,
          CollectionState,
          List<Volume>
        > {
  CollectionBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const CollectionState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: InsightsReadingStatsSection.collection,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<CollectionEvent>(_onEvent);
  }

  final InsightsReadingStatsRepository _repository;
  final InsightsReadingStatsNavigator _navigator;

  Future<void> _onEvent(
    CollectionEvent event,
    Emitter<CollectionState> emit,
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
      case _Open(:final volume):
        // mcgen:keep collection.open
        if (startOpenGuard(volume.id.value)) {
          tracker.itemTapped(
            section,
            InsightsReadingStatsItemKind.volume,
            '${volume.id.value}',
          );
          _navigator.openVolume(volume.id);
        }
      // mcgen:end collection.open
    }
  }

  @override
  Future<Result<List<Volume>, ApiFailure>> fetch() =>
      _repository.fetchCollection();

  @override
  bool isEmptyData(List<Volume> data) => data.isEmpty;

  @override
  CollectionState loadingState() => const CollectionState.loading();

  @override
  CollectionState readyState(List<Volume> data) => CollectionState.ready(data);

  @override
  CollectionState emptyState() => const CollectionState.empty();

  @override
  CollectionState failureState(ApiFailure error) =>
      CollectionState.failure(error);
}

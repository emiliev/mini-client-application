// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats_analytics.dart';
import 'package:library_collection_stats/src/domain/repository/library_collection_stats_repository.dart';
import 'package:library_collection_stats/src/navigator/library_collection_stats_navigator.dart';
import 'package:library_collection_stats/src/presentation/bloc/library_collection_stats_section_bloc.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';

part 'owned_bloc.freezed.dart';
part 'owned_event.dart';
part 'owned_state.dart';

/// The owned section: loads on its own, and hands a tapped volume over.
@injectable
final class OwnedBloc
    extends
        LibraryCollectionStatsSectionBloc<
          OwnedEvent,
          OwnedState,
          List<Volume>
        > {
  OwnedBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const OwnedState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: LibraryCollectionStatsSection.owned,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<OwnedEvent>(_onEvent);
  }

  final LibraryCollectionStatsRepository _repository;
  final LibraryCollectionStatsNavigator _navigator;

  Future<void> _onEvent(OwnedEvent event, Emitter<OwnedState> emit) async {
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
        // mcgen:keep owned.open
        if (startOpenGuard(volume.id.value)) {
          tracker.itemTapped(
            section,
            LibraryCollectionStatsItemKind.volume,
            '${volume.id.value}',
          );
          _navigator.openVolume(volume.id);
        }
      // mcgen:end owned.open
    }
  }

  @override
  Future<Result<List<Volume>, ApiFailure>> fetch() => _repository.fetchOwned();

  @override
  bool isEmptyData(List<Volume> data) => data.isEmpty;

  @override
  OwnedState loadingState() => const OwnedState.loading();

  @override
  OwnedState readyState(List<Volume> data) => OwnedState.ready(data);

  @override
  OwnedState emptyState() => const OwnedState.empty();

  @override
  OwnedState failureState(ApiFailure error) => OwnedState.failure(error);
}

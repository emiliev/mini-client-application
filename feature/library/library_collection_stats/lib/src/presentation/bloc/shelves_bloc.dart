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

part 'shelves_bloc.freezed.dart';
part 'shelves_event.dart';
part 'shelves_state.dart';

/// The shelves section: loads on its own, and hands a tapped shelf over.
@injectable
final class ShelvesBloc
    extends
        LibraryCollectionStatsSectionBloc<
          ShelvesEvent,
          ShelvesState,
          List<Shelf>
        > {
  ShelvesBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const ShelvesState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: LibraryCollectionStatsSection.shelves,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<ShelvesEvent>(_onEvent);
  }

  final LibraryCollectionStatsRepository _repository;
  final LibraryCollectionStatsNavigator _navigator;

  Future<void> _onEvent(ShelvesEvent event, Emitter<ShelvesState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final shelf):
        // mcgen:keep shelves.open
        if (startOpenGuard(shelf.id.value)) {
          tracker.itemTapped(
            section,
            LibraryCollectionStatsItemKind.shelf,
            '${shelf.id.value}',
          );
          _navigator.openShelf(shelf.id);
        }
      // mcgen:end shelves.open
    }
  }

  @override
  Future<Result<List<Shelf>, ApiFailure>> fetch() => _repository.fetchShelves();

  @override
  bool isEmptyData(List<Shelf> data) => data.isEmpty;

  @override
  ShelvesState loadingState() => const ShelvesState.loading();

  @override
  ShelvesState readyState(List<Shelf> data) => ShelvesState.ready(data);

  @override
  ShelvesState emptyState() => const ShelvesState.empty();

  @override
  ShelvesState failureState(ApiFailure error) => ShelvesState.failure(error);
}

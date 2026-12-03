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

part 'favourites_bloc.freezed.dart';
part 'favourites_event.dart';
part 'favourites_state.dart';

/// The favourites section: loads on its own, and hands a tapped favourite over.
@injectable
final class FavouritesBloc
    extends
        LibraryCollectionStatsSectionBloc<
          FavouritesEvent,
          FavouritesState,
          List<Favourite>
        > {
  FavouritesBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const FavouritesState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: LibraryCollectionStatsSection.favourites,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<FavouritesEvent>(_onEvent);
  }

  final LibraryCollectionStatsRepository _repository;
  final LibraryCollectionStatsNavigator _navigator;

  Future<void> _onEvent(
    FavouritesEvent event,
    Emitter<FavouritesState> emit,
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
      case _Open(:final favourite):
        // mcgen:keep favourites.open
        if (startOpenGuard(favourite.id.value)) {
          tracker.itemTapped(
            section,
            LibraryCollectionStatsItemKind.favourite,
            '${favourite.id.value}',
          );
          _navigator.openFavourite(favourite.id);
        }
      // mcgen:end favourites.open
    }
  }

  @override
  Future<Result<List<Favourite>, ApiFailure>> fetch() =>
      _repository.fetchFavourites();

  @override
  bool isEmptyData(List<Favourite> data) => data.isEmpty;

  @override
  FavouritesState loadingState() => const FavouritesState.loading();

  @override
  FavouritesState readyState(List<Favourite> data) =>
      FavouritesState.ready(data);

  @override
  FavouritesState emptyState() => const FavouritesState.empty();

  @override
  FavouritesState failureState(ApiFailure error) =>
      FavouritesState.failure(error);
}

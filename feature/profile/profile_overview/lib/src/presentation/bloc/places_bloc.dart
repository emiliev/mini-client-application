// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:profile_overview/src/domain/model/profile_overview.dart';
import 'package:profile_overview/src/domain/model/profile_overview_analytics.dart';
import 'package:profile_overview/src/domain/repository/profile_overview_repository.dart';
import 'package:profile_overview/src/navigator/profile_overview_navigator.dart';
import 'package:profile_overview/src/presentation/bloc/profile_overview_section_bloc.dart';

part 'places_bloc.freezed.dart';
part 'places_event.dart';
part 'places_state.dart';

/// The places section: loads on its own, and hands a tapped location over.
@injectable
final class PlacesBloc
    extends
        ProfileOverviewSectionBloc<PlacesEvent, PlacesState, List<Location>> {
  PlacesBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const PlacesState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: ProfileOverviewSection.places,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<PlacesEvent>(_onEvent);
  }

  final ProfileOverviewRepository _repository;
  final ProfileOverviewNavigator _navigator;

  Future<void> _onEvent(PlacesEvent event, Emitter<PlacesState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final location):
        // mcgen:keep places.open
        if (startOpenGuard(location.id.value)) {
          tracker.itemTapped(
            section,
            ProfileOverviewItemKind.location,
            '${location.id.value}',
          );
          _navigator.openLocation(location.id);
        }
      // mcgen:end places.open
    }
  }

  @override
  Future<Result<List<Location>, ApiFailure>> fetch() =>
      _repository.fetchPlaces();

  @override
  bool isEmptyData(List<Location> data) => data.isEmpty;

  @override
  PlacesState loadingState() => const PlacesState.loading();

  @override
  PlacesState readyState(List<Location> data) => PlacesState.ready(data);

  @override
  PlacesState emptyState() => const PlacesState.empty();

  @override
  PlacesState failureState(ApiFailure error) => PlacesState.failure(error);
}

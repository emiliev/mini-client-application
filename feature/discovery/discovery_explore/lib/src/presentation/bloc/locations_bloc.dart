// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore_analytics.dart';
import 'package:discovery_explore/src/domain/repository/discovery_explore_repository.dart';
import 'package:discovery_explore/src/navigator/discovery_explore_navigator.dart';
import 'package:discovery_explore/src/presentation/bloc/discovery_explore_section_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';

part 'locations_bloc.freezed.dart';
part 'locations_event.dart';
part 'locations_state.dart';

/// The locations section: loads on its own, and hands a tapped location over.
@injectable
final class LocationsBloc
    extends
        DiscoveryExploreSectionBloc<
          LocationsEvent,
          LocationsState,
          List<Location>
        > {
  LocationsBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const LocationsState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: DiscoveryExploreSection.locations,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<LocationsEvent>(_onEvent);
  }

  final DiscoveryExploreRepository _repository;
  final DiscoveryExploreNavigator _navigator;

  Future<void> _onEvent(
    LocationsEvent event,
    Emitter<LocationsState> emit,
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
      case _Open(:final location):
        // mcgen:keep locations.open
        if (startOpenGuard(location.id.value)) {
          tracker.itemTapped(
            section,
            DiscoveryExploreItemKind.location,
            '${location.id.value}',
          );
          _navigator.openLocation(location.id);
        }
      // mcgen:end locations.open
    }
  }

  @override
  Future<Result<List<Location>, ApiFailure>> fetch() =>
      _repository.fetchLocations();

  @override
  bool isEmptyData(List<Location> data) => data.isEmpty;

  @override
  LocationsState loadingState() => const LocationsState.loading();

  @override
  LocationsState readyState(List<Location> data) => LocationsState.ready(data);

  @override
  LocationsState emptyState() => const LocationsState.empty();

  @override
  LocationsState failureState(ApiFailure error) =>
      LocationsState.failure(error);
}

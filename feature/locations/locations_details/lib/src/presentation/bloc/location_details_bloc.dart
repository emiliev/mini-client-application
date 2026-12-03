// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:locations_details/src/domain/model/location.dart';
import 'package:locations_details/src/domain/repository/locations_details_repository.dart';
import 'package:locations_details/src/flow/locations_details_flow_state.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'location_details_bloc.freezed.dart';
part 'location_details_event.dart';
part 'location_details_state.dart';

/// The details page's bloc: loads the location.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class LocationDetailsBloc
    extends McBloc<LocationDetailsEvent, LocationDetailsState> {
  LocationDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const LocationDetailsState.loading(), monitoring: monitoring) {
    on<LocationDetailsEvent>(_onEvent);
    add(const LocationDetailsEvent.load());
  }

  final LocationsDetailsRepository _repository;
  final FeatureFlowController<LocationsDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    LocationDetailsEvent event,
    Emitter<LocationDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const LocationDetailsState.loading());
          final result = await _repository.fetchLocation(
            _flow.state.locationId,
          );
          emit(
            result.fold(
              LocationDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const LocationDetailsState.notFound()
                  : LocationDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

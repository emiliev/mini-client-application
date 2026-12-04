// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:system_status/src/domain/model/service.dart';
import 'package:system_status/src/domain/repository/system_status_repository.dart';
import 'package:system_status/src/flow/system_status_flow_state.dart';

part 'service_details_bloc.freezed.dart';
part 'service_details_event.dart';
part 'service_details_state.dart';

/// The details page's bloc: loads the service.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class ServiceDetailsBloc
    extends McBloc<ServiceDetailsEvent, ServiceDetailsState> {
  ServiceDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const ServiceDetailsState.loading(), monitoring: monitoring) {
    on<ServiceDetailsEvent>(_onEvent);
    add(const ServiceDetailsEvent.load());
  }

  final SystemStatusRepository _repository;
  final FeatureFlowController<SystemStatusFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    ServiceDetailsEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const ServiceDetailsState.loading());
          final result = await _repository.fetchService(_flow.state.serviceId);
          emit(
            result.fold(
              ServiceDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const ServiceDetailsState.notFound()
                  : ServiceDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

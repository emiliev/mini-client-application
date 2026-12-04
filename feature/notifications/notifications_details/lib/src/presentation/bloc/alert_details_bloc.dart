// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:notifications_details/src/domain/model/alert.dart';
import 'package:notifications_details/src/domain/repository/notifications_details_repository.dart';
import 'package:notifications_details/src/flow/notifications_details_flow_state.dart';

part 'alert_details_bloc.freezed.dart';
part 'alert_details_event.dart';
part 'alert_details_state.dart';

/// The details page's bloc: loads the alert.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class AlertDetailsBloc
    extends McBloc<AlertDetailsEvent, AlertDetailsState> {
  AlertDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const AlertDetailsState.loading(), monitoring: monitoring) {
    on<AlertDetailsEvent>(_onEvent);
    add(const AlertDetailsEvent.load());
  }

  final NotificationsDetailsRepository _repository;
  final FeatureFlowController<NotificationsDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    AlertDetailsEvent event,
    Emitter<AlertDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const AlertDetailsState.loading());
          final result = await _repository.fetchAlert(_flow.state.alertId);
          emit(
            result.fold(
              AlertDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const AlertDetailsState.notFound()
                  : AlertDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

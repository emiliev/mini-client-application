// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:series_details/src/domain/model/run.dart';
import 'package:series_details/src/domain/repository/series_details_repository.dart';
import 'package:series_details/src/flow/series_details_flow_state.dart';

part 'run_details_bloc.freezed.dart';
part 'run_details_event.dart';
part 'run_details_state.dart';

/// The details page's bloc: loads the run.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class RunDetailsBloc extends McBloc<RunDetailsEvent, RunDetailsState> {
  RunDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const RunDetailsState.loading(), monitoring: monitoring) {
    on<RunDetailsEvent>(_onEvent);
    add(const RunDetailsEvent.load());
  }

  final SeriesDetailsRepository _repository;
  final FeatureFlowController<SeriesDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    RunDetailsEvent event,
    Emitter<RunDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const RunDetailsState.loading());
          final result = await _repository.fetchRun(_flow.state.runId);
          emit(
            result.fold(
              RunDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const RunDetailsState.notFound()
                  : RunDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

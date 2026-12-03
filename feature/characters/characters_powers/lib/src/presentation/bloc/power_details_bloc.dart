// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:characters_powers/src/domain/model/power.dart';
import 'package:characters_powers/src/domain/repository/characters_powers_repository.dart';
import 'package:characters_powers/src/flow/characters_powers_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'power_details_bloc.freezed.dart';
part 'power_details_event.dart';
part 'power_details_state.dart';

/// The details page's bloc: loads the power.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class PowerDetailsBloc
    extends McBloc<PowerDetailsEvent, PowerDetailsState> {
  PowerDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const PowerDetailsState.loading(), monitoring: monitoring) {
    on<PowerDetailsEvent>(_onEvent);
    add(const PowerDetailsEvent.load());
  }

  final CharactersPowersRepository _repository;
  final FeatureFlowController<CharactersPowersFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    PowerDetailsEvent event,
    Emitter<PowerDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const PowerDetailsState.loading());
          final result = await _repository.fetchPower(_flow.state.powerId);
          emit(
            result.fold(
              PowerDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const PowerDetailsState.notFound()
                  : PowerDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

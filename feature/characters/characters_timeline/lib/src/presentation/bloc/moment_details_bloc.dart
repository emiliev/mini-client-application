// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:characters_timeline/src/domain/model/moment.dart';
import 'package:characters_timeline/src/domain/repository/characters_timeline_repository.dart';
import 'package:characters_timeline/src/flow/characters_timeline_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'moment_details_bloc.freezed.dart';
part 'moment_details_event.dart';
part 'moment_details_state.dart';

/// The details page's bloc: loads the moment.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class MomentDetailsBloc
    extends McBloc<MomentDetailsEvent, MomentDetailsState> {
  MomentDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const MomentDetailsState.loading(), monitoring: monitoring) {
    on<MomentDetailsEvent>(_onEvent);
    add(const MomentDetailsEvent.load());
  }

  final CharactersTimelineRepository _repository;
  final FeatureFlowController<CharactersTimelineFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    MomentDetailsEvent event,
    Emitter<MomentDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const MomentDetailsState.loading());
          final result = await _repository.fetchMoment(_flow.state.momentId);
          emit(
            result.fold(
              MomentDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const MomentDetailsState.notFound()
                  : MomentDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:teams_details/src/domain/model/team.dart';
import 'package:teams_details/src/domain/repository/teams_details_repository.dart';
import 'package:teams_details/src/flow/teams_details_flow_state.dart';

part 'team_details_bloc.freezed.dart';
part 'team_details_event.dart';
part 'team_details_state.dart';

/// The details page's bloc: loads the team.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class TeamDetailsBloc extends McBloc<TeamDetailsEvent, TeamDetailsState> {
  TeamDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const TeamDetailsState.loading(), monitoring: monitoring) {
    on<TeamDetailsEvent>(_onEvent);
    add(const TeamDetailsEvent.load());
  }

  final TeamsDetailsRepository _repository;
  final FeatureFlowController<TeamsDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    TeamDetailsEvent event,
    Emitter<TeamDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const TeamDetailsState.loading());
          final result = await _repository.fetchTeam(_flow.state.teamId);
          emit(
            result.fold(
              TeamDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const TeamDetailsState.notFound()
                  : TeamDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}

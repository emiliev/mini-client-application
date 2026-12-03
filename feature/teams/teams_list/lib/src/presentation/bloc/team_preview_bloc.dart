// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:teams_list/src/domain/model/team.dart';
import 'package:teams_list/src/navigator/teams_list_navigator.dart';

/// What the preview page asks for.
sealed class TeamPreviewEvent {
  const TeamPreviewEvent();

  /// "Open details": hand over to the app.
  const factory TeamPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends TeamPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the team the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class TeamPreviewBloc extends McBloc<TeamPreviewEvent, Team> {
  TeamPreviewBloc(
    @factoryParam Team team,
    this._navigator,
    Monitoring monitoring,
  ) : super(team, monitoring: monitoring) {
    on<TeamPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openTeam(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final TeamsListNavigator _navigator;
}

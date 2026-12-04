// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/navigator/community_leaderboard_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class LeaderPreviewEvent {
  const LeaderPreviewEvent();

  /// "Open details": hand over to the app.
  const factory LeaderPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends LeaderPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the leader the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class LeaderPreviewBloc extends McBloc<LeaderPreviewEvent, Leader> {
  LeaderPreviewBloc(
    @factoryParam Leader leader,
    this._navigator,
    Monitoring monitoring,
  ) : super(leader, monitoring: monitoring) {
    on<LeaderPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openLeader(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final CommunityLeaderboardNavigator _navigator;
}

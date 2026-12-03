// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/navigator/profile_achievements_navigator.dart';

/// What the preview page asks for.
sealed class AchievementPreviewEvent {
  const AchievementPreviewEvent();

  /// "Open details": hand over to the app.
  const factory AchievementPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends AchievementPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the achievement the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class AchievementPreviewBloc
    extends McBloc<AchievementPreviewEvent, Achievement> {
  AchievementPreviewBloc(
    @factoryParam Achievement achievement,
    this._navigator,
    Monitoring monitoring,
  ) : super(achievement, monitoring: monitoring) {
    on<AchievementPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openAchievement(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final ProfileAchievementsNavigator _navigator;
}

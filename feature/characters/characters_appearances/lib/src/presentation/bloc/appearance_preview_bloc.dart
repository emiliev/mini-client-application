// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/navigator/characters_appearances_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class AppearancePreviewEvent {
  const AppearancePreviewEvent();

  /// "Open details": hand over to the app.
  const factory AppearancePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends AppearancePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the appearance the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class AppearancePreviewBloc
    extends McBloc<AppearancePreviewEvent, Appearance> {
  AppearancePreviewBloc(
    @factoryParam Appearance appearance,
    this._navigator,
    Monitoring monitoring,
  ) : super(appearance, monitoring: monitoring) {
    on<AppearancePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openAppearance(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final CharactersAppearancesNavigator _navigator;
}

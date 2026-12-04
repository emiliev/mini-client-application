// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/domain/model/run.dart';
import 'package:discovery_recommendations/src/navigator/discovery_recommendations_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class RunPreviewEvent {
  const RunPreviewEvent();

  /// "Open details": hand over to the app.
  const factory RunPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends RunPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the run the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class RunPreviewBloc extends McBloc<RunPreviewEvent, Run> {
  RunPreviewBloc(
    @factoryParam Run run,
    this._navigator,
    Monitoring monitoring,
  ) : super(run, monitoring: monitoring) {
    on<RunPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openRun(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final DiscoveryRecommendationsNavigator _navigator;
}

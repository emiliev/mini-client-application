// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/navigator/stories_arcs_navigator.dart';

/// What the preview page asks for.
sealed class ArcPreviewEvent {
  const ArcPreviewEvent();

  /// "Open details": hand over to the app.
  const factory ArcPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends ArcPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the arc the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class ArcPreviewBloc extends McBloc<ArcPreviewEvent, Arc> {
  ArcPreviewBloc(
    @factoryParam Arc arc,
    this._navigator,
    Monitoring monitoring,
  ) : super(arc, monitoring: monitoring) {
    on<ArcPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openArc(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final StoriesArcsNavigator _navigator;
}

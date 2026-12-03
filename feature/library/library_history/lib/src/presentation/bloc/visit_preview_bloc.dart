// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/navigator/library_history_navigator.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class VisitPreviewEvent {
  const VisitPreviewEvent();

  /// "Open details": hand over to the app.
  const factory VisitPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends VisitPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the visit the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class VisitPreviewBloc extends McBloc<VisitPreviewEvent, Visit> {
  VisitPreviewBloc(
    @factoryParam Visit visit,
    this._navigator,
    Monitoring monitoring,
  ) : super(visit, monitoring: monitoring) {
    on<VisitPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openVisit(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final LibraryHistoryNavigator _navigator;
}

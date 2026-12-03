// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/domain/model/creator.dart';
import 'package:creators_list/src/navigator/creators_list_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class CreatorPreviewEvent {
  const CreatorPreviewEvent();

  /// "Open details": hand over to the app.
  const factory CreatorPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends CreatorPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the creator the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class CreatorPreviewBloc extends McBloc<CreatorPreviewEvent, Creator> {
  CreatorPreviewBloc(
    @factoryParam Creator creator,
    this._navigator,
    Monitoring monitoring,
  ) : super(creator, monitoring: monitoring) {
    on<CreatorPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openCreator(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final CreatorsListNavigator _navigator;
}

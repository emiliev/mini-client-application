// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/navigator/notifications_inbox_navigator.dart';

/// What the preview page asks for.
sealed class AlertPreviewEvent {
  const AlertPreviewEvent();

  /// "Open details": hand over to the app.
  const factory AlertPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends AlertPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the alert the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class AlertPreviewBloc extends McBloc<AlertPreviewEvent, Alert> {
  AlertPreviewBloc(
    @factoryParam Alert alert,
    this._navigator,
    Monitoring monitoring,
  ) : super(alert, monitoring: monitoring) {
    on<AlertPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openAlert(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final NotificationsInboxNavigator _navigator;
}

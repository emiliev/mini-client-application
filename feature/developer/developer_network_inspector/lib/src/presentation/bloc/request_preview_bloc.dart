// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/navigator/developer_network_inspector_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class RequestPreviewEvent {
  const RequestPreviewEvent();

  /// "Open details": hand over to the app.
  const factory RequestPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends RequestPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the request the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class RequestPreviewBloc extends McBloc<RequestPreviewEvent, Request> {
  RequestPreviewBloc(
    @factoryParam Request request,
    this._navigator,
    Monitoring monitoring,
  ) : super(request, monitoring: monitoring) {
    on<RequestPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openRequest(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final DeveloperNetworkInspectorNavigator _navigator;
}

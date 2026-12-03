// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_list/src/domain/model/issue.dart';
import 'package:comics_list/src/navigator/comics_list_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class IssuePreviewEvent {
  const IssuePreviewEvent();

  /// "Open details": hand over to the app.
  const factory IssuePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends IssuePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the issue the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class IssuePreviewBloc extends McBloc<IssuePreviewEvent, Issue> {
  IssuePreviewBloc(
    @factoryParam Issue issue,
    this._navigator,
    Monitoring monitoring,
  ) : super(issue, monitoring: monitoring) {
    on<IssuePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openIssue(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final ComicsListNavigator _navigator;
}

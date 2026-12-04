// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/navigator/help_glossary_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class TermPreviewEvent {
  const TermPreviewEvent();

  /// "Open details": hand over to the app.
  const factory TermPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends TermPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the term the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class TermPreviewBloc extends McBloc<TermPreviewEvent, Term> {
  TermPreviewBloc(
    @factoryParam Term term,
    this._navigator,
    Monitoring monitoring,
  ) : super(term, monitoring: monitoring) {
    on<TermPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openTerm(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final HelpGlossaryNavigator _navigator;
}

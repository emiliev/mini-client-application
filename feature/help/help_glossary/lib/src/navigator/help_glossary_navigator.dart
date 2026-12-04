// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:help_glossary/src/domain/model/term_id.dart';

/// What help_glossary needs from outside.
abstract interface class HelpGlossaryNavigator {
  /// Leaves the feature: open term.
  void openTerm(TermId id);
}

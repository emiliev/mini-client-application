// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_history/src/domain/model/visit_id.dart';

/// What library_history needs from outside.
abstract interface class LibraryHistoryNavigator {
  /// Leaves the feature: open visit.
  void openVisit(VisitId id);
}

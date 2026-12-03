// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:series_progress/src/domain/model/creator_id.dart';
import 'package:series_progress/src/domain/model/issue_id.dart';
import 'package:series_progress/src/domain/model/run_id.dart';

/// What series_progress needs from outside: intents in the feature's own
/// language, never routes (plan 01 §4.1). Only blocs call it.
abstract interface class SeriesProgressNavigator {
  /// Leaves the feature: openIssue.
  void openIssue(IssueId id);

  /// Leaves the feature: openRun.
  void openRun(RunId id);

  /// Leaves the feature: openCreator.
  void openCreator(CreatorId id);
}

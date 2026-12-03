// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:series_issues/src/domain/model/issue_id.dart';

/// What series_issues needs from outside.
abstract interface class SeriesIssuesNavigator {
  /// Leaves the feature: open issue.
  void openIssue(IssueId id);
}

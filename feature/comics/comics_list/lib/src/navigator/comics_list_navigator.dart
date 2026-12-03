// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_list/src/domain/model/issue_id.dart';

/// What comics_list needs from outside.
abstract interface class ComicsListNavigator {
  /// Leaves the feature: open issue.
  void openIssue(IssueId id);
}

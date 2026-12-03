// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_search/src/domain/model/issue_id.dart';

/// What comics_search needs from outside.
abstract interface class ComicsSearchNavigator {
  /// Leaves the feature: openIssue.
  void openIssue(IssueId id);
}

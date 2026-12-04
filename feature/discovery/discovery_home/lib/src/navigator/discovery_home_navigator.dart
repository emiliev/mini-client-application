// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_home/src/domain/model/article_id.dart';
import 'package:discovery_home/src/domain/model/event_id.dart';
import 'package:discovery_home/src/domain/model/issue_id.dart';

/// What discovery_home needs from outside: intents in the feature's own
/// language, never routes (plan 01 §4.1). Only blocs call it.
abstract interface class DiscoveryHomeNavigator {
  /// Leaves the feature: openEvent.
  void openEvent(EventId id);

  /// Leaves the feature: openIssue.
  void openIssue(IssueId id);

  /// Leaves the feature: openArticle.
  void openArticle(ArticleId id);
}

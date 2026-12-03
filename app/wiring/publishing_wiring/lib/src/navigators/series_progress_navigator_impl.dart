// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:series_progress/series_progress.dart';

/// series_progress's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call.
@LazySingleton(as: SeriesProgressNavigator)
class SeriesProgressNavigatorImpl implements SeriesProgressNavigator {
  SeriesProgressNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openIssue(IssueId id) {
    // No location for this intent yet: this file is yours, map it here.
  }

  @override
  void openRun(RunId id) {
    // No location for this intent yet: this file is yours, map it here.
  }

  @override
  void openCreator(CreatorId id) {
    // No location for this intent yet: this file is yours, map it here.
  }
}

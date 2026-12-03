// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:series_progress/series_progress.dart';

/// series_progress's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: SeriesProgressNavigator)
class SeriesProgressNavigatorImpl implements SeriesProgressNavigator {
  SeriesProgressNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openIssue(IssueId id) {
    unawaited(routerRef.router.push(GeneratedLocations.comicsCast(id.value)));
  }

  @override
  void openRun(RunId id) {
    unawaited(
      routerRef.router.push(GeneratedLocations.seriesDetails(id.value)),
    );
  }

  @override
  void openCreator(CreatorId id) {
    unawaited(
      routerRef.router.push(GeneratedLocations.creatorsDetails(id.value)),
    );
  }
}

// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:discovery_home/discovery_home.dart';
import 'package:injectable/injectable.dart';

/// discovery_home's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: DiscoveryHomeNavigator)
class DiscoveryHomeNavigatorImpl implements DiscoveryHomeNavigator {
  DiscoveryHomeNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openEvent(EventId id) {
    unawaited(
      routerRef.router.push(GeneratedLocations.eventsDetails(id.value)),
    );
  }

  @override
  void openIssue(IssueId id) {
    unawaited(routerRef.router.push(GeneratedLocations.comicsCast(id.value)));
  }

  @override
  void openArticle(ArticleId id) {
    unawaited(routerRef.router.push(GeneratedLocations.newsArticle(id.value)));
  }
}

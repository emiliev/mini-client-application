// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:profile_overview/profile_overview.dart';

/// profile_overview's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: ProfileOverviewNavigator)
class ProfileOverviewNavigatorImpl implements ProfileOverviewNavigator {
  ProfileOverviewNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openTeam(TeamId id) {
    unawaited(routerRef.router.push(GeneratedLocations.teamsDetails(id.value)));
  }

  @override
  void openLocation(LocationId id) {
    unawaited(
      routerRef.router.push(GeneratedLocations.locationsDetails(id.value)),
    );
  }

  @override
  void openCreator(CreatorId id) {
    unawaited(
      routerRef.router.push(GeneratedLocations.creatorsDetails(id.value)),
    );
  }
}

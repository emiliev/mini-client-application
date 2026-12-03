// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:locations_list/locations_list.dart';

/// locations_list's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call.
@LazySingleton(as: LocationsListNavigator)
class LocationsListNavigatorImpl implements LocationsListNavigator {
  LocationsListNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openLocation(LocationId id) {
    // No location for this intent yet: this file is yours, map it here.
  }
}

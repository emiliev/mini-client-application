// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:creators_search/creators_search.dart';
import 'package:injectable/injectable.dart';

/// creators_search's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call.
@LazySingleton(as: CreatorsSearchNavigator)
class CreatorsSearchNavigatorImpl implements CreatorsSearchNavigator {
  CreatorsSearchNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openCreator(CreatorId id) {
    // No location for this intent yet: this file is yours, map it here.
  }
}

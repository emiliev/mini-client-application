// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:developer_menu/developer_menu.dart';
import 'package:injectable/injectable.dart';

/// developer_menu's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: DeveloperMenuNavigator)
class DeveloperMenuNavigatorImpl implements DeveloperMenuNavigator {
  DeveloperMenuNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openLatency() {
    unawaited(
      routerRef.router.push(AppLocations.placeholder(0, label: 'openLatency')),
    );
  }

  @override
  void openFailures() {
    unawaited(
      routerRef.router.push(AppLocations.placeholder(0, label: 'openFailures')),
    );
  }

  @override
  void openScenarios() {
    unawaited(
      routerRef.router.push(
        AppLocations.placeholder(0, label: 'openScenarios'),
      ),
    );
  }
}

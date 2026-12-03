// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:settings_notifications/settings_notifications.dart';

/// settings_notifications's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: SettingsNotificationsNavigator)
class SettingsNotificationsNavigatorImpl
    implements SettingsNotificationsNavigator {
  SettingsNotificationsNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openNewIssues() {
    unawaited(
      routerRef.router.push(
        AppLocations.placeholder(0, label: 'openNewIssues'),
      ),
    );
  }

  @override
  void openEvents() {
    unawaited(
      routerRef.router.push(AppLocations.placeholder(0, label: 'openEvents')),
    );
  }

  @override
  void openQuietHours() {
    unawaited(
      routerRef.router.push(
        AppLocations.placeholder(0, label: 'openQuietHours'),
      ),
    );
  }
}

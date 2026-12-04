// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:notifications_inbox/notifications_inbox.dart';

/// notifications_inbox's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: NotificationsInboxNavigator)
class NotificationsInboxNavigatorImpl implements NotificationsInboxNavigator {
  NotificationsInboxNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openAlert(AlertId id) {
    unawaited(
      routerRef.router.push(GeneratedLocations.notificationsDetails(id.value)),
    );
  }
}

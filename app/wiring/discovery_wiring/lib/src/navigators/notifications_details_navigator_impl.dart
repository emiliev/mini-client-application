// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_session/mc_session.dart';
import 'package:notifications_details/notifications_details.dart';

/// notifications_details's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: NotificationsDetailsNavigator)
class NotificationsDetailsNavigatorImpl
    implements NotificationsDetailsNavigator {
  NotificationsDetailsNavigatorImpl(this.routerRef, this._session);

  final RouterRef routerRef;
  final SessionReader _session;

  @override
  Future<bool> requestSignIn() => requestAppSignIn(
    routerRef: routerRef,
    session: _session,
    purpose: SignInPurpose.favourites,
  );
}

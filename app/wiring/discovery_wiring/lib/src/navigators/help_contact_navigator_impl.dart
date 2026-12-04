// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:help_contact/help_contact.dart';
import 'package:injectable/injectable.dart';

/// help_contact's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: HelpContactNavigator)
class HelpContactNavigatorImpl implements HelpContactNavigator {
  HelpContactNavigatorImpl(this.routerRef);

  final RouterRef routerRef;
}

// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:comics_release_calendar/comics_release_calendar.dart';
import 'package:injectable/injectable.dart';

/// comics_release_calendar's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call. An intent with no
/// target yet opens the placeholder, labelled with its name (T-0087).
@LazySingleton(as: ComicsReleaseCalendarNavigator)
class ComicsReleaseCalendarNavigatorImpl
    implements ComicsReleaseCalendarNavigator {
  ComicsReleaseCalendarNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  void openRelease(ReleaseId id) {
    unawaited(
      routerRef.router.push(
        AppLocations.placeholder(id.value, label: 'openRelease'),
      ),
    );
  }
}

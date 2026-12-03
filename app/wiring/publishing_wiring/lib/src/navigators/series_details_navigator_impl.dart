// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:series_details/series_details.dart';

/// series_details's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call.
@LazySingleton(as: SeriesDetailsNavigator)
class SeriesDetailsNavigatorImpl implements SeriesDetailsNavigator {
  SeriesDetailsNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  Future<bool> requestSignIn() => throw UnimplementedError(
    'SeriesDetailsNavigator.requestSignIn: map it here',
  );
}

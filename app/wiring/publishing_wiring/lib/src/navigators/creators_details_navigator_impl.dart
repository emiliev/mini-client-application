// Written once by `mcgen wire` (T-0074); from then on this file is yours
// (plan 02 section 2.8): map each intent of the feature to a location.

import 'package:app_core/app_core.dart';
import 'package:creators_details/creators_details.dart';
import 'package:injectable/injectable.dart';

/// creators_details's way out of the feature: its intents become routes. It
/// asks [routerRef] for the live router at each call.
@LazySingleton(as: CreatorsDetailsNavigator)
class CreatorsDetailsNavigatorImpl implements CreatorsDetailsNavigator {
  CreatorsDetailsNavigatorImpl(this.routerRef);

  final RouterRef routerRef;

  @override
  Future<bool> requestSignIn() => throw UnimplementedError(
    'CreatorsDetailsNavigator.requestSignIn: map it here',
  );
}

import 'dart:async';

import 'package:commerce_wiring/src/di/commerce_clock.dart';
import 'package:commerce_wiring/src/di/di_initializer.dart';
import 'package:commerce_wiring/src/routes/route_targets.dart';
import 'package:commerce_wiring/src/routes/route_targets_impl.dart';
import 'package:get_it/get_it.dart';
import 'package:mc_di/mc_di.dart';
import 'package:store_home/store_home.dart';

/// The commerce group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer`, the session and api auth before it in
/// the root list; a navigator reaches the router only when first used.
class CommerceWiringDIInitializer extends McDIInitializer {
  const CommerceWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const CommerceNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<CommerceRouteTargets>(
      () => CommerceRouteTargetsImpl(
        storeHome: getIt<StoreHomeNavigator>(),
        clock: commerceClock(getIt),
      ),
    );
  }
}

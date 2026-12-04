// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_di/mc_di.dart';
import 'package:store_promotions/src/di/di_initializer.config.dart';

/// Registers this feature's types in its flow's own container (Tide's
/// boilerplate, verbatim shape; plan 01 §3.3).
class StorePromotionsDIInitializer extends McDIInitializer {
  const StorePromotionsDIInitializer() : super(_init);
}

@InjectableInit()
FutureOr<GetIt> _init(GetIt getIt, String? environment) =>
    getIt.init(environment: environment);

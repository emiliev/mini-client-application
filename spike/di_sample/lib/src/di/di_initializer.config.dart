// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:di_sample/src/badge.dart' as _i146;
import 'package:di_sample/src/clock.dart' as _i368;
import 'package:di_sample/src/greeter.dart' as _i135;
import 'package:di_sample/src/greeting_repository.dart' as _i688;
import 'package:di_sample/src/sample_module.dart' as _i989;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sampleModule = _$SampleModule();
    await gh.factoryAsync<_i989.SampleSettings>(
      () => sampleModule.settings(),
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => sampleModule.dio);
    gh.lazySingleton<_i368.Clock>(() => _i368.SystemClock());
    gh.factory<String>(() => sampleModule.appName, instanceName: 'appName');
    gh.factory<_i688.GreetingRepository>(
      () => _i688.GreetingRepository(
        gh<_i368.Clock>(),
        gh<String>(instanceName: 'appName'),
      ),
    );
    gh.factoryParam<_i146.Badge, String?, dynamic>(
      (label, _) => _i146.Badge(label, gh<_i368.Clock>(), gh<_i361.Dio>()),
    );
    gh.singleton<_i135.Greeter>(
      () => _i135.Greeter(
        gh<_i688.GreetingRepository>(),
        gh<_i989.SampleSettings>(),
      ),
      dispose: (i) => i.dispose(),
    );
    return this;
  }
}

class _$SampleModule extends _i989.SampleModule {}

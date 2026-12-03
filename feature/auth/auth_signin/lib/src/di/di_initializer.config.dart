// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auth_signin/src/domain/repository/auth_signin_repository.dart'
    as _i837;
import 'package:auth_signin/src/flow/auth_signin_flow_state.dart' as _i69;
import 'package:auth_signin/src/presentation/bloc/auth_signin_bloc.dart'
    as _i757;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_api_auth/mc_api_auth.dart' as _i679;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i837.AuthSignInRepository>(
      () => _i837.AuthSignInRepository(gh<_i679.AuthApi>()),
    );
    gh.lazySingleton<_i757.AuthSignInBloc>(
      () => _i757.AuthSignInBloc(
        gh<_i837.AuthSignInRepository>(),
        gh<_i551.FeatureFlowController<_i69.AuthSignInFlowState>>(),
        gh<_i884.SessionReader>(),
        gh<_i221.Monitoring>(),
      ),
      dispose: (i) => i.close(),
    );
    return this;
  }
}

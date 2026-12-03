// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_credits/src/domain/api/comics_credits_api.dart' as _i781;
import 'package:comics_credits/src/domain/repository/comics_credits_repository.dart'
    as _i24;
import 'package:comics_credits/src/flow/comics_credits_flow_state.dart'
    as _i648;
import 'package:comics_credits/src/navigator/comics_credits_navigator.dart'
    as _i884;
import 'package:comics_credits/src/presentation/bloc/issue_details_bloc.dart'
    as _i509;
import 'package:comics_credits/src/presentation/bloc/issue_favourite_bloc.dart'
    as _i754;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i885;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i781.ComicsCreditsApi>(
      () => _i781.ComicsCreditsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i24.ComicsCreditsRepository>(
      () => _i24.ComicsCreditsRepository(gh<_i781.ComicsCreditsApi>()),
    );
    gh.factory<_i754.IssueFavouriteBloc>(
      () => _i754.IssueFavouriteBloc(
        gh<_i24.ComicsCreditsRepository>(),
        gh<_i551.FeatureFlowController<_i648.ComicsCreditsFlowState>>(),
        gh<_i884.ComicsCreditsNavigator>(),
        gh<_i885.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i509.IssueDetailsBloc>(
      () => _i509.IssueDetailsBloc(
        gh<_i24.ComicsCreditsRepository>(),
        gh<_i551.FeatureFlowController<_i648.ComicsCreditsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

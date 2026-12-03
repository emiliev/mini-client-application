// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:locations_details/src/domain/api/locations_details_api.dart'
    as _i337;
import 'package:locations_details/src/domain/repository/locations_details_repository.dart'
    as _i902;
import 'package:locations_details/src/flow/locations_details_flow_state.dart'
    as _i31;
import 'package:locations_details/src/navigator/locations_details_navigator.dart'
    as _i360;
import 'package:locations_details/src/presentation/bloc/location_details_bloc.dart'
    as _i696;
import 'package:locations_details/src/presentation/bloc/location_favourite_bloc.dart'
    as _i788;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i337.LocationsDetailsApi>(
      () => _i337.LocationsDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i902.LocationsDetailsRepository>(
      () => _i902.LocationsDetailsRepository(gh<_i337.LocationsDetailsApi>()),
    );
    gh.factory<_i696.LocationDetailsBloc>(
      () => _i696.LocationDetailsBloc(
        gh<_i902.LocationsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i31.LocationsDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i788.LocationFavouriteBloc>(
      () => _i788.LocationFavouriteBloc(
        gh<_i902.LocationsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i31.LocationsDetailsFlowState>>(),
        gh<_i360.LocationsDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

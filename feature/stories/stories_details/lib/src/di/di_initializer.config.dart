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
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:stories_details/src/domain/api/stories_details_api.dart'
    as _i682;
import 'package:stories_details/src/domain/repository/stories_details_repository.dart'
    as _i155;
import 'package:stories_details/src/flow/stories_details_flow_state.dart'
    as _i771;
import 'package:stories_details/src/navigator/stories_details_navigator.dart'
    as _i923;
import 'package:stories_details/src/presentation/bloc/story_details_bloc.dart'
    as _i886;
import 'package:stories_details/src/presentation/bloc/story_favourite_bloc.dart'
    as _i559;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i682.StoriesDetailsApi>(
      () => _i682.StoriesDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i155.StoriesDetailsRepository>(
      () => _i155.StoriesDetailsRepository(gh<_i682.StoriesDetailsApi>()),
    );
    gh.factory<_i559.StoryFavouriteBloc>(
      () => _i559.StoryFavouriteBloc(
        gh<_i155.StoriesDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i771.StoriesDetailsFlowState>>(),
        gh<_i923.StoriesDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i886.StoryDetailsBloc>(
      () => _i886.StoryDetailsBloc(
        gh<_i155.StoriesDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i771.StoriesDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

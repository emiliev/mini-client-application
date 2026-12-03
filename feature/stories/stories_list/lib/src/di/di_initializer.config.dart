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
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:stories_list/src/domain/api/stories_list_api.dart' as _i684;
import 'package:stories_list/src/domain/model/story.dart' as _i764;
import 'package:stories_list/src/domain/repository/stories_list_repository.dart'
    as _i786;
import 'package:stories_list/src/flow/stories_list_flow_state.dart' as _i886;
import 'package:stories_list/src/navigator/stories_list_navigator.dart'
    as _i325;
import 'package:stories_list/src/presentation/bloc/stories_list_bloc.dart'
    as _i712;
import 'package:stories_list/src/presentation/bloc/story_preview_bloc.dart'
    as _i92;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i684.StoriesListApi>(
      () => _i684.StoriesListApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i92.StoryPreviewBloc, _i764.Story, dynamic>(
      (story, _) => _i92.StoryPreviewBloc(
        story,
        gh<_i325.StoriesListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i786.StoriesListRepository>(
      () => _i786.StoriesListRepository(gh<_i684.StoriesListApi>()),
    );
    gh.factory<_i712.StoriesListBloc>(
      () => _i712.StoriesListBloc(
        gh<_i786.StoriesListRepository>(),
        gh<_i551.FeatureFlowController<_i886.StoriesListFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

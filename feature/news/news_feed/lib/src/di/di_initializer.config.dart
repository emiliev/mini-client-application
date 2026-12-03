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
import 'package:news_feed/src/domain/api/news_feed_api.dart' as _i707;
import 'package:news_feed/src/domain/model/article.dart' as _i553;
import 'package:news_feed/src/domain/repository/news_feed_repository.dart'
    as _i499;
import 'package:news_feed/src/flow/news_feed_flow_state.dart' as _i782;
import 'package:news_feed/src/navigator/news_feed_navigator.dart' as _i308;
import 'package:news_feed/src/presentation/bloc/article_preview_bloc.dart'
    as _i299;
import 'package:news_feed/src/presentation/bloc/news_feed_bloc.dart' as _i640;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i707.NewsFeedApi>(() => _i707.NewsFeedApi(gh<_i361.Dio>()));
    gh.factoryParam<_i299.ArticlePreviewBloc, _i553.Article, dynamic>(
      (article, _) => _i299.ArticlePreviewBloc(
        article,
        gh<_i308.NewsFeedNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i499.NewsFeedRepository>(
      () => _i499.NewsFeedRepository(gh<_i707.NewsFeedApi>()),
    );
    gh.factory<_i640.NewsFeedBloc>(
      () => _i640.NewsFeedBloc(
        gh<_i499.NewsFeedRepository>(),
        gh<_i551.FeatureFlowController<_i782.NewsFeedFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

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
import 'package:news_article/src/domain/api/news_article_api.dart' as _i226;
import 'package:news_article/src/domain/repository/news_article_repository.dart'
    as _i1;
import 'package:news_article/src/flow/news_article_flow_state.dart' as _i481;
import 'package:news_article/src/navigator/news_article_navigator.dart'
    as _i882;
import 'package:news_article/src/presentation/bloc/article_details_bloc.dart'
    as _i195;
import 'package:news_article/src/presentation/bloc/article_favourite_bloc.dart'
    as _i678;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i226.NewsArticleApi>(
      () => _i226.NewsArticleApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1.NewsArticleRepository>(
      () => _i1.NewsArticleRepository(gh<_i226.NewsArticleApi>()),
    );
    gh.factory<_i195.ArticleDetailsBloc>(
      () => _i195.ArticleDetailsBloc(
        gh<_i1.NewsArticleRepository>(),
        gh<_i551.FeatureFlowController<_i481.NewsArticleFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i678.ArticleFavouriteBloc>(
      () => _i678.ArticleFavouriteBloc(
        gh<_i1.NewsArticleRepository>(),
        gh<_i551.FeatureFlowController<_i481.NewsArticleFlowState>>(),
        gh<_i882.NewsArticleNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:community_comments/src/domain/api/community_comments_api.dart'
    as _i237;
import 'package:community_comments/src/domain/model/comment.dart' as _i360;
import 'package:community_comments/src/domain/repository/community_comments_repository.dart'
    as _i990;
import 'package:community_comments/src/flow/community_comments_flow_state.dart'
    as _i248;
import 'package:community_comments/src/navigator/community_comments_navigator.dart'
    as _i1009;
import 'package:community_comments/src/presentation/bloc/comment_preview_bloc.dart'
    as _i701;
import 'package:community_comments/src/presentation/bloc/community_comments_bloc.dart'
    as _i912;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i237.CommunityCommentsApi>(
      () => _i237.CommunityCommentsApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i701.CommentPreviewBloc, _i360.Comment, dynamic>(
      (comment, _) => _i701.CommentPreviewBloc(
        comment,
        gh<_i1009.CommunityCommentsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i990.CommunityCommentsRepository>(
      () => _i990.CommunityCommentsRepository(gh<_i237.CommunityCommentsApi>()),
    );
    gh.factory<_i912.CommunityCommentsBloc>(
      () => _i912.CommunityCommentsBloc(
        gh<_i990.CommunityCommentsRepository>(),
        gh<_i551.FeatureFlowController<_i248.CommunityCommentsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

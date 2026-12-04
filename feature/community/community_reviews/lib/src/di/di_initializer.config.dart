// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:community_reviews/src/domain/api/community_reviews_api.dart'
    as _i71;
import 'package:community_reviews/src/domain/model/review.dart' as _i304;
import 'package:community_reviews/src/domain/repository/community_reviews_repository.dart'
    as _i267;
import 'package:community_reviews/src/flow/community_reviews_flow_state.dart'
    as _i744;
import 'package:community_reviews/src/navigator/community_reviews_navigator.dart'
    as _i896;
import 'package:community_reviews/src/presentation/bloc/community_reviews_bloc.dart'
    as _i918;
import 'package:community_reviews/src/presentation/bloc/review_preview_bloc.dart'
    as _i421;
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
    gh.factory<_i71.CommunityReviewsApi>(
      () => _i71.CommunityReviewsApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i421.ReviewPreviewBloc, _i304.Review, dynamic>(
      (review, _) => _i421.ReviewPreviewBloc(
        review,
        gh<_i896.CommunityReviewsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i267.CommunityReviewsRepository>(
      () => _i267.CommunityReviewsRepository(gh<_i71.CommunityReviewsApi>()),
    );
    gh.factory<_i918.CommunityReviewsBloc>(
      () => _i918.CommunityReviewsBloc(
        gh<_i267.CommunityReviewsRepository>(),
        gh<_i551.FeatureFlowController<_i744.CommunityReviewsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

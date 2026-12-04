// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:community_review_compose/src/domain/repository/community_review_compose_repository.dart'
    as _i55;
import 'package:community_review_compose/src/flow/community_review_compose_flow_state.dart'
    as _i609;
import 'package:community_review_compose/src/presentation/bloc/community_review_compose_bloc.dart'
    as _i278;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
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
    gh.factory<_i55.CommunityReviewComposeRepository>(
      () => _i55.CommunityReviewComposeRepository(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i278.CommunityReviewComposeBloc>(
      () => _i278.CommunityReviewComposeBloc(
        gh<_i55.CommunityReviewComposeRepository>(),
        gh<
          _i551.FeatureFlowController<_i609.CommunityReviewComposeFlowState>
        >(),
        gh<_i884.SessionReader>(),
        gh<_i221.Monitoring>(),
      ),
      dispose: (i) => i.close(),
    );
    return this;
  }
}

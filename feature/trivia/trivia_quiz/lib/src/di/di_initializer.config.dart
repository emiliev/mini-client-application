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
import 'package:mc_feature_flags/mc_feature_flags.dart' as _i378;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:trivia_quiz/src/domain/api/trivia_quiz_api.dart' as _i172;
import 'package:trivia_quiz/src/domain/model/round_seeds.dart' as _i456;
import 'package:trivia_quiz/src/domain/repository/trivia_quiz_repository.dart'
    as _i489;
import 'package:trivia_quiz/src/domain/time/trivia_ticker.dart' as _i166;
import 'package:trivia_quiz/src/flow/trivia_quiz_flow_state.dart' as _i775;
import 'package:trivia_quiz/src/navigator/trivia_quiz_navigator.dart' as _i830;
import 'package:trivia_quiz/src/presentation/bloc/trivia_play_bloc.dart'
    as _i396;
import 'package:trivia_quiz/src/presentation/bloc/trivia_results_bloc.dart'
    as _i5;
import 'package:trivia_quiz/src/presentation/bloc/trivia_setup_bloc.dart'
    as _i631;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i172.TriviaQuizApi>(() => _i172.TriviaQuizApi(gh<_i361.Dio>()));
    gh.factory<_i489.TriviaQuizRepository>(
      () => _i489.TriviaQuizRepository(gh<_i172.TriviaQuizApi>()),
    );
    gh.factory<_i631.TriviaSetupBloc>(
      () => _i631.TriviaSetupBloc(
        gh<_i489.TriviaQuizRepository>(),
        gh<_i551.FeatureFlowController<_i775.TriviaQuizFlowState>>(),
        gh<_i884.SessionReader>(),
        gh<_i456.RoundSeeds>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i396.TriviaPlayBloc>(
      () => _i396.TriviaPlayBloc(
        gh<_i489.TriviaQuizRepository>(),
        gh<_i551.FeatureFlowController<_i775.TriviaQuizFlowState>>(),
        gh<_i378.FeatureFlagsReader>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i456.RoundSeeds>(),
        gh<_i166.TriviaTicker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i5.TriviaResultsBloc>(
      () => _i5.TriviaResultsBloc(
        gh<_i489.TriviaQuizRepository>(),
        gh<_i551.FeatureFlowController<_i775.TriviaQuizFlowState>>(),
        gh<_i830.TriviaQuizNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i456.RoundSeeds>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_list/src/domain/api/comics_list_api.dart' as _i655;
import 'package:comics_list/src/domain/model/issue.dart' as _i355;
import 'package:comics_list/src/domain/repository/comics_list_repository.dart'
    as _i606;
import 'package:comics_list/src/flow/comics_list_flow_state.dart' as _i460;
import 'package:comics_list/src/navigator/comics_list_navigator.dart' as _i211;
import 'package:comics_list/src/presentation/bloc/comics_list_bloc.dart'
    as _i377;
import 'package:comics_list/src/presentation/bloc/issue_preview_bloc.dart'
    as _i251;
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
    gh.factory<_i655.ComicsListApi>(() => _i655.ComicsListApi(gh<_i361.Dio>()));
    gh.factory<_i606.ComicsListRepository>(
      () => _i606.ComicsListRepository(gh<_i655.ComicsListApi>()),
    );
    gh.factory<_i377.ComicsListBloc>(
      () => _i377.ComicsListBloc(
        gh<_i606.ComicsListRepository>(),
        gh<_i551.FeatureFlowController<_i460.ComicsListFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i251.IssuePreviewBloc, _i355.Issue, dynamic>(
      (issue, _) => _i251.IssuePreviewBloc(
        issue,
        gh<_i211.ComicsListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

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
import 'package:series_issues/src/domain/api/series_issues_api.dart' as _i981;
import 'package:series_issues/src/domain/model/issue.dart' as _i887;
import 'package:series_issues/src/domain/repository/series_issues_repository.dart'
    as _i114;
import 'package:series_issues/src/flow/series_issues_flow_state.dart' as _i569;
import 'package:series_issues/src/navigator/series_issues_navigator.dart'
    as _i1053;
import 'package:series_issues/src/presentation/bloc/issue_preview_bloc.dart'
    as _i517;
import 'package:series_issues/src/presentation/bloc/series_issues_bloc.dart'
    as _i394;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i981.SeriesIssuesApi>(
      () => _i981.SeriesIssuesApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i517.IssuePreviewBloc, _i887.Issue, dynamic>(
      (issue, _) => _i517.IssuePreviewBloc(
        issue,
        gh<_i1053.SeriesIssuesNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i114.SeriesIssuesRepository>(
      () => _i114.SeriesIssuesRepository(gh<_i981.SeriesIssuesApi>()),
    );
    gh.factory<_i394.SeriesIssuesBloc>(
      () => _i394.SeriesIssuesBloc(
        gh<_i114.SeriesIssuesRepository>(),
        gh<_i551.FeatureFlowController<_i569.SeriesIssuesFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:creators_bibliography/src/domain/api/creators_bibliography_api.dart'
    as _i141;
import 'package:creators_bibliography/src/domain/model/issue.dart' as _i734;
import 'package:creators_bibliography/src/domain/repository/creators_bibliography_repository.dart'
    as _i400;
import 'package:creators_bibliography/src/flow/creators_bibliography_flow_state.dart'
    as _i775;
import 'package:creators_bibliography/src/navigator/creators_bibliography_navigator.dart'
    as _i758;
import 'package:creators_bibliography/src/presentation/bloc/creators_bibliography_bloc.dart'
    as _i582;
import 'package:creators_bibliography/src/presentation/bloc/issue_preview_bloc.dart'
    as _i999;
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
    gh.factory<_i141.CreatorsBibliographyApi>(
      () => _i141.CreatorsBibliographyApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i999.IssuePreviewBloc, _i734.Issue, dynamic>(
      (issue, _) => _i999.IssuePreviewBloc(
        issue,
        gh<_i758.CreatorsBibliographyNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i400.CreatorsBibliographyRepository>(
      () => _i400.CreatorsBibliographyRepository(
        gh<_i141.CreatorsBibliographyApi>(),
      ),
    );
    gh.factory<_i582.CreatorsBibliographyBloc>(
      () => _i582.CreatorsBibliographyBloc(
        gh<_i400.CreatorsBibliographyRepository>(),
        gh<_i551.FeatureFlowController<_i775.CreatorsBibliographyFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

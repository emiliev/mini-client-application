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
import 'package:help_glossary/src/domain/api/help_glossary_api.dart' as _i514;
import 'package:help_glossary/src/domain/model/term.dart' as _i403;
import 'package:help_glossary/src/domain/repository/help_glossary_repository.dart'
    as _i366;
import 'package:help_glossary/src/flow/help_glossary_flow_state.dart' as _i344;
import 'package:help_glossary/src/navigator/help_glossary_navigator.dart'
    as _i752;
import 'package:help_glossary/src/presentation/bloc/help_glossary_bloc.dart'
    as _i1023;
import 'package:help_glossary/src/presentation/bloc/term_preview_bloc.dart'
    as _i292;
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
    gh.factory<_i514.HelpGlossaryApi>(
      () => _i514.HelpGlossaryApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i292.TermPreviewBloc, _i403.Term, dynamic>(
      (term, _) => _i292.TermPreviewBloc(
        term,
        gh<_i752.HelpGlossaryNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i366.HelpGlossaryRepository>(
      () => _i366.HelpGlossaryRepository(gh<_i514.HelpGlossaryApi>()),
    );
    gh.factory<_i1023.HelpGlossaryBloc>(
      () => _i1023.HelpGlossaryBloc(
        gh<_i366.HelpGlossaryRepository>(),
        gh<_i551.FeatureFlowController<_i344.HelpGlossaryFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

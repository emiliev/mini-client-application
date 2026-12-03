// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:library_reading_list_editor/library_reading_list_editor.dart'
    as _i79;
import 'package:library_wiring/src/navigators/reading_list_editor_navigator_impl.dart'
    as _i480;
import 'package:mc_session/mc_session.dart' as _i884;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i79.ReadingListEditorNavigator>(
      () => _i480.ReadingListEditorNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    return this;
  }
}

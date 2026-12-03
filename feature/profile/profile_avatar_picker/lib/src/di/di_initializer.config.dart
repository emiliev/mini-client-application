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
import 'package:profile_avatar_picker/src/domain/api/profile_avatar_picker_api.dart'
    as _i868;
import 'package:profile_avatar_picker/src/domain/repository/profile_avatar_picker_repository.dart'
    as _i208;
import 'package:profile_avatar_picker/src/flow/profile_avatar_picker_flow_state.dart'
    as _i886;
import 'package:profile_avatar_picker/src/navigator/profile_avatar_picker_navigator.dart'
    as _i568;
import 'package:profile_avatar_picker/src/presentation/bloc/avatar_details_bloc.dart'
    as _i958;
import 'package:profile_avatar_picker/src/presentation/bloc/avatar_favourite_bloc.dart'
    as _i236;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i868.ProfileAvatarPickerApi>(
      () => _i868.ProfileAvatarPickerApi(gh<_i361.Dio>()),
    );
    gh.factory<_i208.ProfileAvatarPickerRepository>(
      () => _i208.ProfileAvatarPickerRepository(
        gh<_i868.ProfileAvatarPickerApi>(),
      ),
    );
    gh.factory<_i958.AvatarDetailsBloc>(
      () => _i958.AvatarDetailsBloc(
        gh<_i208.ProfileAvatarPickerRepository>(),
        gh<_i551.FeatureFlowController<_i886.ProfileAvatarPickerFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i236.AvatarFavouriteBloc>(
      () => _i236.AvatarFavouriteBloc(
        gh<_i208.ProfileAvatarPickerRepository>(),
        gh<_i551.FeatureFlowController<_i886.ProfileAvatarPickerFlowState>>(),
        gh<_i568.ProfileAvatarPickerNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

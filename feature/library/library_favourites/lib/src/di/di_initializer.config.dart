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
import 'package:library_favourites/src/domain/api/library_favourites_api.dart'
    as _i919;
import 'package:library_favourites/src/domain/model/favourite.dart' as _i529;
import 'package:library_favourites/src/domain/repository/library_favourites_repository.dart'
    as _i545;
import 'package:library_favourites/src/flow/library_favourites_flow_state.dart'
    as _i508;
import 'package:library_favourites/src/navigator/library_favourites_navigator.dart'
    as _i314;
import 'package:library_favourites/src/presentation/bloc/favourite_preview_bloc.dart'
    as _i1032;
import 'package:library_favourites/src/presentation/bloc/library_favourites_bloc.dart'
    as _i389;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i919.LibraryFavouritesApi>(
      () => _i919.LibraryFavouritesApi(gh<_i361.Dio>()),
    );
    gh.factory<_i545.LibraryFavouritesRepository>(
      () => _i545.LibraryFavouritesRepository(gh<_i919.LibraryFavouritesApi>()),
    );
    gh.factory<_i389.LibraryFavouritesBloc>(
      () => _i389.LibraryFavouritesBloc(
        gh<_i545.LibraryFavouritesRepository>(),
        gh<_i551.FeatureFlowController<_i508.LibraryFavouritesFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i1032.FavouritePreviewBloc, _i529.Favourite, dynamic>(
      (favourite, _) => _i1032.FavouritePreviewBloc(
        favourite,
        gh<_i314.LibraryFavouritesNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

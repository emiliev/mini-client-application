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
import 'package:store_catalog/src/domain/api/store_catalog_api.dart' as _i479;
import 'package:store_catalog/src/domain/model/product.dart' as _i1017;
import 'package:store_catalog/src/domain/repository/store_catalog_repository.dart'
    as _i171;
import 'package:store_catalog/src/flow/store_catalog_flow_state.dart' as _i531;
import 'package:store_catalog/src/navigator/store_catalog_navigator.dart'
    as _i207;
import 'package:store_catalog/src/presentation/bloc/product_preview_bloc.dart'
    as _i432;
import 'package:store_catalog/src/presentation/bloc/store_catalog_bloc.dart'
    as _i809;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i432.ProductPreviewBloc, _i1017.Product, dynamic>(
      (product, _) => _i432.ProductPreviewBloc(
        product,
        gh<_i207.StoreCatalogNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i479.StoreCatalogApi>(
      () => _i479.StoreCatalogApi(gh<_i361.Dio>()),
    );
    gh.factory<_i171.StoreCatalogRepository>(
      () => _i171.StoreCatalogRepository(gh<_i479.StoreCatalogApi>()),
    );
    gh.factory<_i809.StoreCatalogBloc>(
      () => _i809.StoreCatalogBloc(
        gh<_i171.StoreCatalogRepository>(),
        gh<_i551.FeatureFlowController<_i531.StoreCatalogFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

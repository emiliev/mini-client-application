// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/navigator/store_catalog_navigator.dart';

/// What the preview page asks for.
sealed class ProductPreviewEvent {
  const ProductPreviewEvent();

  /// "Open details": hand over to the app.
  const factory ProductPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends ProductPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the product the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class ProductPreviewBloc extends McBloc<ProductPreviewEvent, Product> {
  ProductPreviewBloc(
    @factoryParam Product product,
    this._navigator,
    Monitoring monitoring,
  ) : super(product, monitoring: monitoring) {
    on<ProductPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openProduct(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final StoreCatalogNavigator _navigator;
}

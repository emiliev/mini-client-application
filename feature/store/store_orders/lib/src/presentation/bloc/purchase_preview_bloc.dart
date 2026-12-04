// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/navigator/store_orders_navigator.dart';

/// What the preview page asks for.
sealed class PurchasePreviewEvent {
  const PurchasePreviewEvent();

  /// "Open details": hand over to the app.
  const factory PurchasePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends PurchasePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the purchase the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class PurchasePreviewBloc extends McBloc<PurchasePreviewEvent, Purchase> {
  PurchasePreviewBloc(
    @factoryParam Purchase purchase,
    this._navigator,
    Monitoring monitoring,
  ) : super(purchase, monitoring: monitoring) {
    on<PurchasePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openPurchase(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final StoreOrdersNavigator _navigator;
}

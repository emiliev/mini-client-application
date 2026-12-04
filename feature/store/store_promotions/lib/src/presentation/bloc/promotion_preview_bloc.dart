// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/navigator/store_promotions_navigator.dart';

/// What the preview page asks for.
sealed class PromotionPreviewEvent {
  const PromotionPreviewEvent();

  /// "Open details": hand over to the app.
  const factory PromotionPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends PromotionPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the promotion the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class PromotionPreviewBloc
    extends McBloc<PromotionPreviewEvent, Promotion> {
  PromotionPreviewBloc(
    @factoryParam Promotion promotion,
    this._navigator,
    Monitoring monitoring,
  ) : super(promotion, monitoring: monitoring) {
    on<PromotionPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openPromotion(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final StorePromotionsNavigator _navigator;
}

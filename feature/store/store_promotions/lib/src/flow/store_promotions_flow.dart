// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:store_promotions/src/di/di_initializer.dart';
import 'package:store_promotions/src/di/flow_scope.dart';
import 'package:store_promotions/src/flow/store_promotions_flow_state.dart';
import 'package:store_promotions/src/l10n/store_promotions_l10n.dart';
import 'package:store_promotions/src/navigator/store_promotions_navigator.dart';
import 'package:store_promotions/src/presentation/page/promotion_preview_page.dart';
import 'package:store_promotions/src/presentation/page/store_promotions_page.dart';

/// The feature's only entry point (R4): a paged grid of promotions whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class StorePromotionsFlow extends StatelessWidget {
  const StorePromotionsFlow({required this.navigator, super.key});

  final StorePromotionsNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<StorePromotionsFlowState>(
    flowInitializer: const StorePromotionsDIInitializer(),
    rootImports: storePromotionsRootImports,
    provide: (scope) =>
        scope.registerSingleton<StorePromotionsNavigator>(navigator),
    localizationsDelegates: const [StorePromotionsL10n.delegate],
    state: const StorePromotionsFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: StorePromotionsPage()),
      if (state.preview case final promotion?)
        McFlowPage(
          name: 'preview',
          arguments: promotion.id,
          child: PromotionPreviewPage(
            key: ValueKey(promotion.id),
            promotion: promotion,
          ),
        ),
    ],
  );
}

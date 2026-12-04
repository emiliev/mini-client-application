// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:store_orders/src/di/di_initializer.dart';
import 'package:store_orders/src/di/flow_scope.dart';
import 'package:store_orders/src/flow/store_orders_flow_state.dart';
import 'package:store_orders/src/l10n/store_orders_l10n.dart';
import 'package:store_orders/src/navigator/store_orders_navigator.dart';
import 'package:store_orders/src/presentation/page/purchase_preview_page.dart';
import 'package:store_orders/src/presentation/page/store_orders_page.dart';

/// The feature's only entry point (R4): a paged grid of purchases whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class StoreOrdersFlow extends StatelessWidget {
  const StoreOrdersFlow({required this.navigator, super.key});

  final StoreOrdersNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoreOrdersFlowState>(
    flowInitializer: const StoreOrdersDIInitializer(),
    rootImports: storeOrdersRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoreOrdersNavigator>(navigator),
    localizationsDelegates: const [StoreOrdersL10n.delegate],
    state: const StoreOrdersFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: StoreOrdersPage()),
      if (state.preview case final purchase?)
        McFlowPage(
          name: 'preview',
          arguments: purchase.id,
          child: PurchasePreviewPage(
            key: ValueKey(purchase.id),
            purchase: purchase,
          ),
        ),
    ],
  );
}

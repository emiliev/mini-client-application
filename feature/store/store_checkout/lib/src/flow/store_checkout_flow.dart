// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:store_checkout/src/di/di_initializer.dart';
import 'package:store_checkout/src/di/flow_scope.dart';
import 'package:store_checkout/src/domain/model/purchase_id.dart';
import 'package:store_checkout/src/flow/store_checkout_flow_state.dart';
import 'package:store_checkout/src/l10n/store_checkout_l10n.dart';
import 'package:store_checkout/src/navigator/store_checkout_navigator.dart';
import 'package:store_checkout/src/presentation/page/store_checkout_step_page.dart';

/// The feature's only entry point (R4): Address, shipping, mock payment, review, confirm; completes with order id (synthesised from the catalogue, resource purchases).
///
/// Immutable after creation: the flow reads its arguments once, when its
/// scope opens.
class StoreCheckoutFlow extends StatelessWidget {
  const StoreCheckoutFlow({
    required this.navigator,
    required this.onComplete,
    super.key,
  });

  final StoreCheckoutNavigator navigator;

  /// The flow's result. Called at most once.
  final ValueChanged<PurchaseId?> onComplete;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoreCheckoutFlowState>(
    flowInitializer: const StoreCheckoutDIInitializer(),
    rootImports: storeCheckoutRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoreCheckoutNavigator>(navigator),
    localizationsDelegates: const [StoreCheckoutL10n.delegate],
    state: const StoreCheckoutFlowState(),
    onComplete: (result) => onComplete(result as PurchaseId?),
    onGeneratePages: (state) => [
      const McFlowPage(
        name: 'reference',
        child: StoreCheckoutStepPage(step: 0),
      ),
      if (state.step >= 1)
        const McFlowPage(name: 'note', child: StoreCheckoutStepPage(step: 1)),
      if (state.step >= 2)
        const McFlowPage(name: 'review', child: StoreCheckoutStepPage(step: 2)),
    ],
  );
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:store_order_details/src/di/di_initializer.dart';
import 'package:store_order_details/src/di/flow_scope.dart';
import 'package:store_order_details/src/domain/model/purchase_id.dart';
import 'package:store_order_details/src/flow/store_order_details_flow_state.dart';
import 'package:store_order_details/src/l10n/store_order_details_l10n.dart';
import 'package:store_order_details/src/navigator/store_order_details_navigator.dart';
import 'package:store_order_details/src/presentation/page/purchase_details_page.dart';

/// The feature's only entry point (R4): one purchase's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [purchaseId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [purchaseId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class StoreOrderDetailsFlow extends StatelessWidget {
  const StoreOrderDetailsFlow({
    required this.navigator,
    required this.purchaseId,
    super.key,
  });

  final StoreOrderDetailsNavigator navigator;

  /// The purchase to show.
  final PurchaseId purchaseId;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoreOrderDetailsFlowState>(
    key: ValueKey(purchaseId),
    flowInitializer: const StoreOrderDetailsDIInitializer(),
    rootImports: storeOrderDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoreOrderDetailsNavigator>(navigator),
    localizationsDelegates: const [StoreOrderDetailsL10n.delegate],
    state: StoreOrderDetailsFlowState(purchaseId: purchaseId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.purchaseId,
        child: const PurchaseDetailsPage(),
      ),
    ],
  );
}

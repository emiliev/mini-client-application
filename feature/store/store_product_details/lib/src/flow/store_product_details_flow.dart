// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:store_product_details/src/di/di_initializer.dart';
import 'package:store_product_details/src/di/flow_scope.dart';
import 'package:store_product_details/src/domain/model/product_id.dart';
import 'package:store_product_details/src/flow/store_product_details_flow_state.dart';
import 'package:store_product_details/src/l10n/store_product_details_l10n.dart';
import 'package:store_product_details/src/navigator/store_product_details_navigator.dart';
import 'package:store_product_details/src/presentation/page/product_details_page.dart';

/// The feature's only entry point (R4): one product's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [productId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [productId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class StoreProductDetailsFlow extends StatelessWidget {
  const StoreProductDetailsFlow({
    required this.navigator,
    required this.productId,
    super.key,
  });

  final StoreProductDetailsNavigator navigator;

  /// The product to show.
  final ProductId productId;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<StoreProductDetailsFlowState>(
        key: ValueKey(productId),
        flowInitializer: const StoreProductDetailsDIInitializer(),
        rootImports: storeProductDetailsRootImports,
        provide: (scope) =>
            scope.registerSingleton<StoreProductDetailsNavigator>(navigator),
        localizationsDelegates: const [StoreProductDetailsL10n.delegate],
        state: StoreProductDetailsFlowState(productId: productId),
        onGeneratePages: (state) => [
          McFlowPage(
            name: 'details',
            arguments: state.productId,
            child: const ProductDetailsPage(),
          ),
        ],
      );
}

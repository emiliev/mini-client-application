// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:store_catalog/src/di/di_initializer.dart';
import 'package:store_catalog/src/di/flow_scope.dart';
import 'package:store_catalog/src/flow/store_catalog_flow_state.dart';
import 'package:store_catalog/src/l10n/store_catalog_l10n.dart';
import 'package:store_catalog/src/navigator/store_catalog_navigator.dart';
import 'package:store_catalog/src/presentation/page/product_preview_page.dart';
import 'package:store_catalog/src/presentation/page/store_catalog_page.dart';

/// The feature's only entry point (R4): a paged grid of products whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class StoreCatalogFlow extends StatelessWidget {
  const StoreCatalogFlow({required this.navigator, super.key});

  final StoreCatalogNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<StoreCatalogFlowState>(
    flowInitializer: const StoreCatalogDIInitializer(),
    rootImports: storeCatalogRootImports,
    provide: (scope) =>
        scope.registerSingleton<StoreCatalogNavigator>(navigator),
    localizationsDelegates: const [StoreCatalogL10n.delegate],
    state: const StoreCatalogFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: StoreCatalogPage()),
      if (state.preview case final product?)
        McFlowPage(
          name: 'preview',
          arguments: product.id,
          child: ProductPreviewPage(
            key: ValueKey(product.id),
            product: product,
          ),
        ),
    ],
  );
}

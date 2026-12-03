// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/di/di_initializer.dart';
import 'package:developer_network_inspector/src/di/flow_scope.dart';
import 'package:developer_network_inspector/src/flow/developer_network_inspector_flow_state.dart';
import 'package:developer_network_inspector/src/l10n/developer_network_inspector_l10n.dart';
import 'package:developer_network_inspector/src/navigator/developer_network_inspector_navigator.dart';
import 'package:developer_network_inspector/src/presentation/page/developer_network_inspector_page.dart';
import 'package:developer_network_inspector/src/presentation/page/request_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of requests whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class DeveloperNetworkInspectorFlow extends StatelessWidget {
  const DeveloperNetworkInspectorFlow({required this.navigator, super.key});

  final DeveloperNetworkInspectorNavigator navigator;

  @override
  Widget build(
    BuildContext context,
  ) => FeatureFlow<DeveloperNetworkInspectorFlowState>(
    flowInitializer: const DeveloperNetworkInspectorDIInitializer(),
    rootImports: developerNetworkInspectorRootImports,
    provide: (scope) =>
        scope.registerSingleton<DeveloperNetworkInspectorNavigator>(navigator),
    localizationsDelegates: const [DeveloperNetworkInspectorL10n.delegate],
    state: const DeveloperNetworkInspectorFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: DeveloperNetworkInspectorPage()),
      if (state.preview case final request?)
        McFlowPage(
          name: 'preview',
          arguments: request.id,
          child: RequestPreviewPage(
            key: ValueKey(request.id),
            request: request,
          ),
        ),
    ],
  );
}

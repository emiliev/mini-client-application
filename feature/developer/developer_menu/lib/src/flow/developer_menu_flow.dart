// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_menu/src/di/di_initializer.dart';
import 'package:developer_menu/src/di/flow_scope.dart';
import 'package:developer_menu/src/domain/developer_menu_analytics.dart';
import 'package:developer_menu/src/flow/developer_menu_flow_state.dart';
import 'package:developer_menu/src/l10n/developer_menu_l10n.dart';
import 'package:developer_menu/src/navigator/developer_menu_navigator.dart';
import 'package:developer_menu/src/presentation/page/developer_menu_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// The feature's only entry point (R4): the settings pages of developer_menu.
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens.
class DeveloperMenuFlow extends StatelessWidget {
  const DeveloperMenuFlow({required this.navigator, super.key});

  final DeveloperMenuNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<DeveloperMenuFlowState>(
    flowInitializer: const DeveloperMenuDIInitializer(),
    rootImports: developerMenuRootImports,
    provide: (scope) =>
        scope.registerSingleton<DeveloperMenuNavigator>(navigator),
    localizationsDelegates: const [DeveloperMenuL10n.delegate],
    // The flow's page is a screen: resolved inside the flow, without a
    // dependency on the host route (F-0056 §4).
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const DeveloperMenuFlowState(),
    onGeneratePages: (state) => const [
      McFlowPage(name: developerMenuScreen, child: DeveloperMenuPage()),
    ],
  );
}

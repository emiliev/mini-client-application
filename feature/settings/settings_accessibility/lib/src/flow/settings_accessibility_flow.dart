// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_accessibility/src/di/di_initializer.dart';
import 'package:settings_accessibility/src/di/flow_scope.dart';
import 'package:settings_accessibility/src/domain/settings_accessibility_analytics.dart';
import 'package:settings_accessibility/src/flow/settings_accessibility_flow_state.dart';
import 'package:settings_accessibility/src/l10n/settings_accessibility_l10n.dart';
import 'package:settings_accessibility/src/navigator/settings_accessibility_navigator.dart';
import 'package:settings_accessibility/src/presentation/page/settings_accessibility_page.dart';

/// The feature's only entry point (R4): the settings pages of settings_accessibility.
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens.
class SettingsAccessibilityFlow extends StatelessWidget {
  const SettingsAccessibilityFlow({required this.navigator, super.key});

  final SettingsAccessibilityNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<SettingsAccessibilityFlowState>(
        flowInitializer: const SettingsAccessibilityDIInitializer(),
        rootImports: settingsAccessibilityRootImports,
        provide: (scope) =>
            scope.registerSingleton<SettingsAccessibilityNavigator>(navigator),
        localizationsDelegates: const [SettingsAccessibilityL10n.delegate],
        // The flow's page is a screen: resolved inside the flow, without a
        // dependency on the host route (F-0056 §4).
        observers: [
          AnalyticsFlowObserver(
            (context) => context.di<AnalyticsTracker>(),
            host: (context) => FlowScope.read(context).outerRoute,
          ),
        ],
        state: const SettingsAccessibilityFlowState(),
        onGeneratePages: (state) => const [
          McFlowPage(
            name: settingsAccessibilityScreen,
            child: SettingsAccessibilityPage(),
          ),
        ],
      );
}

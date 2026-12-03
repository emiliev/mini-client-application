// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_privacy/src/di/di_initializer.dart';
import 'package:settings_privacy/src/di/flow_scope.dart';
import 'package:settings_privacy/src/domain/settings_privacy_analytics.dart';
import 'package:settings_privacy/src/flow/settings_privacy_flow_state.dart';
import 'package:settings_privacy/src/l10n/settings_privacy_l10n.dart';
import 'package:settings_privacy/src/navigator/settings_privacy_navigator.dart';
import 'package:settings_privacy/src/presentation/page/settings_privacy_page.dart';

/// The feature's only entry point (R4): the settings pages of settings_privacy.
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens.
class SettingsPrivacyFlow extends StatelessWidget {
  const SettingsPrivacyFlow({required this.navigator, super.key});

  final SettingsPrivacyNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<SettingsPrivacyFlowState>(
    flowInitializer: const SettingsPrivacyDIInitializer(),
    rootImports: settingsPrivacyRootImports,
    provide: (scope) =>
        scope.registerSingleton<SettingsPrivacyNavigator>(navigator),
    localizationsDelegates: const [SettingsPrivacyL10n.delegate],
    // The flow's page is a screen: resolved inside the flow, without a
    // dependency on the host route (F-0056 §4).
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const SettingsPrivacyFlowState(),
    onGeneratePages: (state) => const [
      McFlowPage(name: settingsPrivacyScreen, child: SettingsPrivacyPage()),
    ],
  );
}

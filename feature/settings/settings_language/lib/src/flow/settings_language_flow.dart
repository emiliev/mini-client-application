// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_language/src/di/di_initializer.dart';
import 'package:settings_language/src/di/flow_scope.dart';
import 'package:settings_language/src/domain/settings_language_analytics.dart';
import 'package:settings_language/src/flow/settings_language_flow_state.dart';
import 'package:settings_language/src/l10n/settings_language_l10n.dart';
import 'package:settings_language/src/navigator/settings_language_navigator.dart';
import 'package:settings_language/src/presentation/page/settings_language_page.dart';

/// The feature's only entry point (R4): the settings pages of settings_language.
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens.
class SettingsLanguageFlow extends StatelessWidget {
  const SettingsLanguageFlow({required this.navigator, super.key});

  final SettingsLanguageNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<SettingsLanguageFlowState>(
    flowInitializer: const SettingsLanguageDIInitializer(),
    rootImports: settingsLanguageRootImports,
    provide: (scope) =>
        scope.registerSingleton<SettingsLanguageNavigator>(navigator),
    localizationsDelegates: const [SettingsLanguageL10n.delegate],
    // The flow's page is a screen: resolved inside the flow, without a
    // dependency on the host route (F-0056 §4).
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const SettingsLanguageFlowState(),
    onGeneratePages: (state) => const [
      McFlowPage(name: settingsLanguageScreen, child: SettingsLanguagePage()),
    ],
  );
}

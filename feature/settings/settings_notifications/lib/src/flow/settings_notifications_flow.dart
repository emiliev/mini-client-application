// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_notifications/src/di/di_initializer.dart';
import 'package:settings_notifications/src/di/flow_scope.dart';
import 'package:settings_notifications/src/domain/settings_notifications_analytics.dart';
import 'package:settings_notifications/src/flow/settings_notifications_flow_state.dart';
import 'package:settings_notifications/src/l10n/settings_notifications_l10n.dart';
import 'package:settings_notifications/src/navigator/settings_notifications_navigator.dart';
import 'package:settings_notifications/src/presentation/page/settings_notifications_page.dart';

/// The feature's only entry point (R4): the settings pages of settings_notifications.
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens.
class SettingsNotificationsFlow extends StatelessWidget {
  const SettingsNotificationsFlow({required this.navigator, super.key});

  final SettingsNotificationsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<SettingsNotificationsFlowState>(
        flowInitializer: const SettingsNotificationsDIInitializer(),
        rootImports: settingsNotificationsRootImports,
        provide: (scope) =>
            scope.registerSingleton<SettingsNotificationsNavigator>(navigator),
        localizationsDelegates: const [SettingsNotificationsL10n.delegate],
        // The flow's page is a screen: resolved inside the flow, without a
        // dependency on the host route (F-0056 §4).
        observers: [
          AnalyticsFlowObserver(
            (context) => context.di<AnalyticsTracker>(),
            host: (context) => FlowScope.read(context).outerRoute,
          ),
        ],
        state: const SettingsNotificationsFlowState(),
        onGeneratePages: (state) => const [
          McFlowPage(
            name: settingsNotificationsScreen,
            child: SettingsNotificationsPage(),
          ),
        ],
      );
}

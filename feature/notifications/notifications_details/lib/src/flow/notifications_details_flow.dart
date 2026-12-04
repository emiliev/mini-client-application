// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:notifications_details/src/di/di_initializer.dart';
import 'package:notifications_details/src/di/flow_scope.dart';
import 'package:notifications_details/src/domain/model/alert_id.dart';
import 'package:notifications_details/src/flow/notifications_details_flow_state.dart';
import 'package:notifications_details/src/l10n/notifications_details_l10n.dart';
import 'package:notifications_details/src/navigator/notifications_details_navigator.dart';
import 'package:notifications_details/src/presentation/page/alert_details_page.dart';

/// The feature's only entry point (R4): one alert's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [alertId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [alertId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class NotificationsDetailsFlow extends StatelessWidget {
  const NotificationsDetailsFlow({
    required this.navigator,
    required this.alertId,
    super.key,
  });

  final NotificationsDetailsNavigator navigator;

  /// The alert to show.
  final AlertId alertId;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<NotificationsDetailsFlowState>(
        key: ValueKey(alertId),
        flowInitializer: const NotificationsDetailsDIInitializer(),
        rootImports: notificationsDetailsRootImports,
        provide: (scope) =>
            scope.registerSingleton<NotificationsDetailsNavigator>(navigator),
        localizationsDelegates: const [NotificationsDetailsL10n.delegate],
        state: NotificationsDetailsFlowState(alertId: alertId),
        onGeneratePages: (state) => [
          McFlowPage(
            name: 'details',
            arguments: state.alertId,
            child: const AlertDetailsPage(),
          ),
        ],
      );
}

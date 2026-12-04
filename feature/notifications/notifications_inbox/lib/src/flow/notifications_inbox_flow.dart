// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:notifications_inbox/src/di/di_initializer.dart';
import 'package:notifications_inbox/src/di/flow_scope.dart';
import 'package:notifications_inbox/src/flow/notifications_inbox_flow_state.dart';
import 'package:notifications_inbox/src/l10n/notifications_inbox_l10n.dart';
import 'package:notifications_inbox/src/navigator/notifications_inbox_navigator.dart';
import 'package:notifications_inbox/src/presentation/page/alert_preview_page.dart';
import 'package:notifications_inbox/src/presentation/page/notifications_inbox_page.dart';

/// The feature's only entry point (R4): a paged grid of alerts whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class NotificationsInboxFlow extends StatelessWidget {
  const NotificationsInboxFlow({required this.navigator, super.key});

  final NotificationsInboxNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<NotificationsInboxFlowState>(
        flowInitializer: const NotificationsInboxDIInitializer(),
        rootImports: notificationsInboxRootImports,
        provide: (scope) =>
            scope.registerSingleton<NotificationsInboxNavigator>(navigator),
        localizationsDelegates: const [NotificationsInboxL10n.delegate],
        state: const NotificationsInboxFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: NotificationsInboxPage()),
          if (state.preview case final alert?)
            McFlowPage(
              name: 'preview',
              arguments: alert.id,
              child: AlertPreviewPage(
                key: ValueKey(alert.id),
                alert: alert,
              ),
            ),
        ],
      );
}

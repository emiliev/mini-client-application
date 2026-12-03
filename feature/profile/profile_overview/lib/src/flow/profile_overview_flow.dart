// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:profile_overview/src/di/di_initializer.dart';
import 'package:profile_overview/src/di/flow_scope.dart';
import 'package:profile_overview/src/domain/model/profile_overview_analytics.dart';
import 'package:profile_overview/src/flow/profile_overview_flow_state.dart';
import 'package:profile_overview/src/l10n/profile_overview_l10n.dart';
import 'package:profile_overview/src/navigator/profile_overview_navigator.dart';
import 'package:profile_overview/src/presentation/page/profile_overview_page.dart';

/// The feature's only entry point (R4): the profile overview in independent sections, whose items leave the feature through
/// [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock.
///
/// Immutable after creation: the flow reads [navigator] once, when its
/// scope opens (`provide:` runs once per flow instance).
class ProfileOverviewFlow extends StatelessWidget {
  const ProfileOverviewFlow({
    required this.navigator,
    super.key,
  });

  final ProfileOverviewNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<ProfileOverviewFlowState>(
    flowInitializer: const ProfileOverviewDIInitializer(),
    rootImports: profileOverviewRootImports,
    provide: (scope) =>
        scope.registerSingleton<ProfileOverviewNavigator>(navigator),
    localizationsDelegates: const [ProfileOverviewL10n.delegate],
    // The flow's pages are screens (P-103): resolved inside the flow.
    observers: [
      AnalyticsFlowObserver(
        (context) => context.di<AnalyticsTracker>(),
        // Without a dependency on the host route (F-0056 §4).
        host: (context) => FlowScope.read(context).outerRoute,
      ),
    ],
    state: const ProfileOverviewFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(
        name: profileOverviewScreen,
        child: ProfileOverviewPage(),
      ),
    ],
  );
}

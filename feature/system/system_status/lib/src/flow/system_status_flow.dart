// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:system_status/src/di/di_initializer.dart';
import 'package:system_status/src/di/flow_scope.dart';
import 'package:system_status/src/domain/model/service_id.dart';
import 'package:system_status/src/flow/system_status_flow_state.dart';
import 'package:system_status/src/l10n/system_status_l10n.dart';
import 'package:system_status/src/navigator/system_status_navigator.dart';
import 'package:system_status/src/presentation/page/service_details_page.dart';

/// The feature's only entry point (R4): one service's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [serviceId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [serviceId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class SystemStatusFlow extends StatelessWidget {
  const SystemStatusFlow({
    required this.navigator,
    required this.serviceId,
    super.key,
  });

  final SystemStatusNavigator navigator;

  /// The service to show.
  final ServiceId serviceId;

  @override
  Widget build(BuildContext context) => FeatureFlow<SystemStatusFlowState>(
    key: ValueKey(serviceId),
    flowInitializer: const SystemStatusDIInitializer(),
    rootImports: systemStatusRootImports,
    provide: (scope) =>
        scope.registerSingleton<SystemStatusNavigator>(navigator),
    localizationsDelegates: const [SystemStatusL10n.delegate],
    state: SystemStatusFlowState(serviceId: serviceId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.serviceId,
        child: const ServiceDetailsPage(),
      ),
    ],
  );
}

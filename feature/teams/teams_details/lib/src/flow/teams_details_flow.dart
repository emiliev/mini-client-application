// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:teams_details/src/di/di_initializer.dart';
import 'package:teams_details/src/di/flow_scope.dart';
import 'package:teams_details/src/domain/model/team_id.dart';
import 'package:teams_details/src/flow/teams_details_flow_state.dart';
import 'package:teams_details/src/l10n/teams_details_l10n.dart';
import 'package:teams_details/src/navigator/teams_details_navigator.dart';
import 'package:teams_details/src/presentation/page/team_details_page.dart';

/// The feature's only entry point (R4): one team's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [teamId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [teamId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class TeamsDetailsFlow extends StatelessWidget {
  const TeamsDetailsFlow({
    required this.navigator,
    required this.teamId,
    super.key,
  });

  final TeamsDetailsNavigator navigator;

  /// The team to show.
  final TeamId teamId;

  @override
  Widget build(BuildContext context) => FeatureFlow<TeamsDetailsFlowState>(
    key: ValueKey(teamId),
    flowInitializer: const TeamsDetailsDIInitializer(),
    rootImports: teamsDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<TeamsDetailsNavigator>(navigator),
    localizationsDelegates: const [TeamsDetailsL10n.delegate],
    state: TeamsDetailsFlowState(teamId: teamId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.teamId,
        child: const TeamDetailsPage(),
      ),
    ],
  );
}

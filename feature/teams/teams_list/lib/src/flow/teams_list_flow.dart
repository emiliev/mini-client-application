// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:teams_list/src/di/di_initializer.dart';
import 'package:teams_list/src/di/flow_scope.dart';
import 'package:teams_list/src/flow/teams_list_flow_state.dart';
import 'package:teams_list/src/l10n/teams_list_l10n.dart';
import 'package:teams_list/src/navigator/teams_list_navigator.dart';
import 'package:teams_list/src/presentation/page/team_preview_page.dart';
import 'package:teams_list/src/presentation/page/teams_list_page.dart';

/// The feature's only entry point (R4): a paged grid of teams whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class TeamsListFlow extends StatelessWidget {
  const TeamsListFlow({required this.navigator, super.key});

  final TeamsListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<TeamsListFlowState>(
    flowInitializer: const TeamsListDIInitializer(),
    rootImports: teamsListRootImports,
    provide: (scope) => scope.registerSingleton<TeamsListNavigator>(navigator),
    localizationsDelegates: const [TeamsListL10n.delegate],
    state: const TeamsListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: TeamsListPage()),
      if (state.preview case final team?)
        McFlowPage(
          name: 'preview',
          arguments: team.id,
          child: TeamPreviewPage(
            key: ValueKey(team.id),
            team: team,
          ),
        ),
    ],
  );
}

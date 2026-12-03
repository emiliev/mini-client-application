// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:teams_builder/src/di/di_initializer.dart';
import 'package:teams_builder/src/di/flow_scope.dart';
import 'package:teams_builder/src/domain/model/team_id.dart';
import 'package:teams_builder/src/flow/teams_builder_flow_state.dart';
import 'package:teams_builder/src/l10n/teams_builder_l10n.dart';
import 'package:teams_builder/src/navigator/teams_builder_navigator.dart';
import 'package:teams_builder/src/presentation/page/teams_builder_step_page.dart';

/// The feature's only entry point (R4): Build-your-team wizard with roster rules and power budget (synthesised from the catalogue, resource teams).
///
/// Immutable after creation: the flow reads its arguments once, when its
/// scope opens.
class TeamsBuilderFlow extends StatelessWidget {
  const TeamsBuilderFlow({
    required this.navigator,
    required this.onComplete,
    super.key,
  });

  final TeamsBuilderNavigator navigator;

  /// The flow's result. Called at most once.
  final ValueChanged<TeamId?> onComplete;

  @override
  Widget build(BuildContext context) => FeatureFlow<TeamsBuilderFlowState>(
    flowInitializer: const TeamsBuilderDIInitializer(),
    rootImports: teamsBuilderRootImports,
    provide: (scope) =>
        scope.registerSingleton<TeamsBuilderNavigator>(navigator),
    localizationsDelegates: const [TeamsBuilderL10n.delegate],
    state: const TeamsBuilderFlowState(),
    onComplete: (result) => onComplete(result as TeamId?),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'name', child: TeamsBuilderStepPage(step: 0)),
      if (state.step >= 1)
        const McFlowPage(name: 'motto', child: TeamsBuilderStepPage(step: 1)),
      if (state.step >= 2)
        const McFlowPage(name: 'review', child: TeamsBuilderStepPage(step: 2)),
    ],
  );
}

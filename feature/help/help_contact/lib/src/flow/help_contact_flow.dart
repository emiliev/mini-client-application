// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:help_contact/src/di/di_initializer.dart';
import 'package:help_contact/src/di/flow_scope.dart';
import 'package:help_contact/src/domain/model/ticket_id.dart';
import 'package:help_contact/src/flow/help_contact_flow_state.dart';
import 'package:help_contact/src/l10n/help_contact_l10n.dart';
import 'package:help_contact/src/navigator/help_contact_navigator.dart';
import 'package:help_contact/src/presentation/page/help_contact_step_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): Support ticket form (synthesised from the catalogue, resource tickets).
///
/// Immutable after creation: the flow reads its arguments once, when its
/// scope opens.
class HelpContactFlow extends StatelessWidget {
  const HelpContactFlow({
    required this.navigator,
    required this.onComplete,
    super.key,
  });

  final HelpContactNavigator navigator;

  /// The flow's result. Called at most once.
  final ValueChanged<TicketId?> onComplete;

  @override
  Widget build(BuildContext context) => FeatureFlow<HelpContactFlowState>(
    flowInitializer: const HelpContactDIInitializer(),
    rootImports: helpContactRootImports,
    provide: (scope) =>
        scope.registerSingleton<HelpContactNavigator>(navigator),
    localizationsDelegates: const [HelpContactL10n.delegate],
    state: const HelpContactFlowState(),
    onComplete: (result) => onComplete(result as TicketId?),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'subject', child: HelpContactStepPage(step: 0)),
      if (state.step >= 1)
        const McFlowPage(name: 'message', child: HelpContactStepPage(step: 1)),
      if (state.step >= 2)
        const McFlowPage(name: 'review', child: HelpContactStepPage(step: 2)),
    ],
  );
}

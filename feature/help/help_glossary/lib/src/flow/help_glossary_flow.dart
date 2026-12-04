// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:help_glossary/src/di/di_initializer.dart';
import 'package:help_glossary/src/di/flow_scope.dart';
import 'package:help_glossary/src/flow/help_glossary_flow_state.dart';
import 'package:help_glossary/src/l10n/help_glossary_l10n.dart';
import 'package:help_glossary/src/navigator/help_glossary_navigator.dart';
import 'package:help_glossary/src/presentation/page/help_glossary_page.dart';
import 'package:help_glossary/src/presentation/page/term_preview_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of terms whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class HelpGlossaryFlow extends StatelessWidget {
  const HelpGlossaryFlow({required this.navigator, super.key});

  final HelpGlossaryNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<HelpGlossaryFlowState>(
    flowInitializer: const HelpGlossaryDIInitializer(),
    rootImports: helpGlossaryRootImports,
    provide: (scope) =>
        scope.registerSingleton<HelpGlossaryNavigator>(navigator),
    localizationsDelegates: const [HelpGlossaryL10n.delegate],
    state: const HelpGlossaryFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: HelpGlossaryPage()),
      if (state.preview case final term?)
        McFlowPage(
          name: 'preview',
          arguments: term.id,
          child: TermPreviewPage(
            key: ValueKey(term.id),
            term: term,
          ),
        ),
    ],
  );
}

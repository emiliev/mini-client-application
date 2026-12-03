// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/di/di_initializer.dart';
import 'package:characters_appearances/src/di/flow_scope.dart';
import 'package:characters_appearances/src/flow/characters_appearances_flow_state.dart';
import 'package:characters_appearances/src/l10n/characters_appearances_l10n.dart';
import 'package:characters_appearances/src/navigator/characters_appearances_navigator.dart';
import 'package:characters_appearances/src/presentation/page/appearance_preview_page.dart';
import 'package:characters_appearances/src/presentation/page/characters_appearances_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of appearances whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class CharactersAppearancesFlow extends StatelessWidget {
  const CharactersAppearancesFlow({required this.navigator, super.key});

  final CharactersAppearancesNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<CharactersAppearancesFlowState>(
        flowInitializer: const CharactersAppearancesDIInitializer(),
        rootImports: charactersAppearancesRootImports,
        provide: (scope) =>
            scope.registerSingleton<CharactersAppearancesNavigator>(navigator),
        localizationsDelegates: const [CharactersAppearancesL10n.delegate],
        state: const CharactersAppearancesFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: CharactersAppearancesPage()),
          if (state.preview case final appearance?)
            McFlowPage(
              name: 'preview',
              arguments: appearance.id,
              child: AppearancePreviewPage(
                key: ValueKey(appearance.id),
                appearance: appearance,
              ),
            ),
        ],
      );
}

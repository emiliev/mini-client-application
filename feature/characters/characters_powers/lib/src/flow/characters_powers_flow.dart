// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_powers/src/di/di_initializer.dart';
import 'package:characters_powers/src/di/flow_scope.dart';
import 'package:characters_powers/src/domain/model/power_id.dart';
import 'package:characters_powers/src/flow/characters_powers_flow_state.dart';
import 'package:characters_powers/src/l10n/characters_powers_l10n.dart';
import 'package:characters_powers/src/navigator/characters_powers_navigator.dart';
import 'package:characters_powers/src/presentation/page/power_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): one power's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [powerId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [powerId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class CharactersPowersFlow extends StatelessWidget {
  const CharactersPowersFlow({
    required this.navigator,
    required this.powerId,
    super.key,
  });

  final CharactersPowersNavigator navigator;

  /// The power to show.
  final PowerId powerId;

  @override
  Widget build(BuildContext context) => FeatureFlow<CharactersPowersFlowState>(
    key: ValueKey(powerId),
    flowInitializer: const CharactersPowersDIInitializer(),
    rootImports: charactersPowersRootImports,
    provide: (scope) =>
        scope.registerSingleton<CharactersPowersNavigator>(navigator),
    localizationsDelegates: const [CharactersPowersL10n.delegate],
    state: CharactersPowersFlowState(powerId: powerId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.powerId,
        child: const PowerDetailsPage(),
      ),
    ],
  );
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_timeline/src/di/di_initializer.dart';
import 'package:characters_timeline/src/di/flow_scope.dart';
import 'package:characters_timeline/src/domain/model/moment_id.dart';
import 'package:characters_timeline/src/flow/characters_timeline_flow_state.dart';
import 'package:characters_timeline/src/l10n/characters_timeline_l10n.dart';
import 'package:characters_timeline/src/navigator/characters_timeline_navigator.dart';
import 'package:characters_timeline/src/presentation/page/moment_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): one moment's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [momentId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [momentId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class CharactersTimelineFlow extends StatelessWidget {
  const CharactersTimelineFlow({
    required this.navigator,
    required this.momentId,
    super.key,
  });

  final CharactersTimelineNavigator navigator;

  /// The moment to show.
  final MomentId momentId;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<CharactersTimelineFlowState>(
        key: ValueKey(momentId),
        flowInitializer: const CharactersTimelineDIInitializer(),
        rootImports: charactersTimelineRootImports,
        provide: (scope) =>
            scope.registerSingleton<CharactersTimelineNavigator>(navigator),
        localizationsDelegates: const [CharactersTimelineL10n.delegate],
        state: CharactersTimelineFlowState(momentId: momentId),
        onGeneratePages: (state) => [
          McFlowPage(
            name: 'details',
            arguments: state.momentId,
            child: const MomentDetailsPage(),
          ),
        ],
      );
}

// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_details/src/di/di_initializer.dart';
import 'package:creators_details/src/di/flow_scope.dart';
import 'package:creators_details/src/domain/model/creator_id.dart';
import 'package:creators_details/src/flow/creators_details_flow_state.dart';
import 'package:creators_details/src/l10n/creators_details_l10n.dart';
import 'package:creators_details/src/navigator/creators_details_navigator.dart';
import 'package:creators_details/src/presentation/page/creator_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): one creator's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [creatorId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [creatorId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class CreatorsDetailsFlow extends StatelessWidget {
  const CreatorsDetailsFlow({
    required this.navigator,
    required this.creatorId,
    super.key,
  });

  final CreatorsDetailsNavigator navigator;

  /// The creator to show.
  final CreatorId creatorId;

  @override
  Widget build(BuildContext context) => FeatureFlow<CreatorsDetailsFlowState>(
    key: ValueKey(creatorId),
    flowInitializer: const CreatorsDetailsDIInitializer(),
    rootImports: creatorsDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<CreatorsDetailsNavigator>(navigator),
    localizationsDelegates: const [CreatorsDetailsL10n.delegate],
    state: CreatorsDetailsFlowState(creatorId: creatorId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.creatorId,
        child: const CreatorDetailsPage(),
      ),
    ],
  );
}

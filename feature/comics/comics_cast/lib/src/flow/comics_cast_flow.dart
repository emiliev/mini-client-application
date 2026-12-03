// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_cast/src/di/di_initializer.dart';
import 'package:comics_cast/src/di/flow_scope.dart';
import 'package:comics_cast/src/domain/model/issue_id.dart';
import 'package:comics_cast/src/flow/comics_cast_flow_state.dart';
import 'package:comics_cast/src/l10n/comics_cast_l10n.dart';
import 'package:comics_cast/src/navigator/comics_cast_navigator.dart';
import 'package:comics_cast/src/presentation/page/issue_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): one issue's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [issueId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [issueId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class ComicsCastFlow extends StatelessWidget {
  const ComicsCastFlow({
    required this.navigator,
    required this.issueId,
    super.key,
  });

  final ComicsCastNavigator navigator;

  /// The issue to show.
  final IssueId issueId;

  @override
  Widget build(BuildContext context) => FeatureFlow<ComicsCastFlowState>(
    key: ValueKey(issueId),
    flowInitializer: const ComicsCastDIInitializer(),
    rootImports: comicsCastRootImports,
    provide: (scope) => scope.registerSingleton<ComicsCastNavigator>(navigator),
    localizationsDelegates: const [ComicsCastL10n.delegate],
    state: ComicsCastFlowState(issueId: issueId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.issueId,
        child: const IssueDetailsPage(),
      ),
    ],
  );
}

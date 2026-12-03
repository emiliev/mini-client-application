// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_variants/src/di/di_initializer.dart';
import 'package:comics_variants/src/di/flow_scope.dart';
import 'package:comics_variants/src/domain/model/issue_id.dart';
import 'package:comics_variants/src/flow/comics_variants_flow_state.dart';
import 'package:comics_variants/src/l10n/comics_variants_l10n.dart';
import 'package:comics_variants/src/navigator/comics_variants_navigator.dart';
import 'package:comics_variants/src/presentation/page/issue_details_page.dart';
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
class ComicsVariantsFlow extends StatelessWidget {
  const ComicsVariantsFlow({
    required this.navigator,
    required this.issueId,
    super.key,
  });

  final ComicsVariantsNavigator navigator;

  /// The issue to show.
  final IssueId issueId;

  @override
  Widget build(BuildContext context) => FeatureFlow<ComicsVariantsFlowState>(
    key: ValueKey(issueId),
    flowInitializer: const ComicsVariantsDIInitializer(),
    rootImports: comicsVariantsRootImports,
    provide: (scope) =>
        scope.registerSingleton<ComicsVariantsNavigator>(navigator),
    localizationsDelegates: const [ComicsVariantsL10n.delegate],
    state: ComicsVariantsFlowState(issueId: issueId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.issueId,
        child: const IssueDetailsPage(),
      ),
    ],
  );
}

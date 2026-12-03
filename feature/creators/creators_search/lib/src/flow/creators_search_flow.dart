// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_search/src/di/di_initializer.dart';
import 'package:creators_search/src/di/flow_scope.dart';
import 'package:creators_search/src/flow/creators_search_flow_state.dart';
import 'package:creators_search/src/l10n/creators_search_l10n.dart';
import 'package:creators_search/src/navigator/creators_search_navigator.dart';
import 'package:creators_search/src/presentation/page/creators_search_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): search creators, whose results leave
/// the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from its
/// wiring; tests pass a mock. It can start from a query alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [initialQuery]
/// once, when its scope opens (`provide:` runs once per flow instance). A
/// rebuild with a different navigator keeps the first one; a different
/// [initialQuery] builds a new flow (its `FeatureFlow` is keyed by it), with
/// a fresh scope, state and page.
class CreatorsSearchFlow extends StatelessWidget {
  const CreatorsSearchFlow({
    required this.navigator,
    this.initialQuery,
    super.key,
  });

  final CreatorsSearchNavigator navigator;

  /// Starts the search with this text in the field, searched at once. Null
  /// or blank opens on the recent searches, with the keyboard up.
  final String? initialQuery;

  /// [initialQuery], with a blank one as none.
  String? get _query {
    final query = initialQuery;
    return query == null || query.trim().isEmpty ? null : query;
  }

  @override
  Widget build(BuildContext context) => FeatureFlow<CreatorsSearchFlowState>(
    key: ValueKey(_query),
    flowInitializer: const CreatorsSearchDIInitializer(),
    rootImports: creatorsSearchRootImports,
    provide: (scope) =>
        scope.registerSingleton<CreatorsSearchNavigator>(navigator),
    localizationsDelegates: const [CreatorsSearchL10n.delegate],
    state: CreatorsSearchFlowState(initialQuery: _query),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'search',
        arguments: state.initialQuery,
        child: CreatorsSearchPage(initialQuery: state.initialQuery),
      ),
    ],
  );
}

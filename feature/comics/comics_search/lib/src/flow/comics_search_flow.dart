// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_search/src/di/di_initializer.dart';
import 'package:comics_search/src/di/flow_scope.dart';
import 'package:comics_search/src/flow/comics_search_flow_state.dart';
import 'package:comics_search/src/l10n/comics_search_l10n.dart';
import 'package:comics_search/src/navigator/comics_search_navigator.dart';
import 'package:comics_search/src/presentation/page/comics_search_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): search issues, whose results leave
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
class ComicsSearchFlow extends StatelessWidget {
  const ComicsSearchFlow({
    required this.navigator,
    this.initialQuery,
    super.key,
  });

  final ComicsSearchNavigator navigator;

  /// Starts the search with this text in the field, searched at once. Null
  /// or blank opens on the recent searches, with the keyboard up.
  final String? initialQuery;

  /// [initialQuery], with a blank one as none.
  String? get _query {
    final query = initialQuery;
    return query == null || query.trim().isEmpty ? null : query;
  }

  @override
  Widget build(BuildContext context) => FeatureFlow<ComicsSearchFlowState>(
    key: ValueKey(_query),
    flowInitializer: const ComicsSearchDIInitializer(),
    rootImports: comicsSearchRootImports,
    provide: (scope) =>
        scope.registerSingleton<ComicsSearchNavigator>(navigator),
    localizationsDelegates: const [ComicsSearchL10n.delegate],
    state: ComicsSearchFlowState(initialQuery: _query),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'search',
        arguments: state.initialQuery,
        child: ComicsSearchPage(initialQuery: state.initialQuery),
      ),
    ],
  );
}

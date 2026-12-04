// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:help_center/src/di/di_initializer.dart';
import 'package:help_center/src/di/flow_scope.dart';
import 'package:help_center/src/flow/help_center_flow_state.dart';
import 'package:help_center/src/l10n/help_center_l10n.dart';
import 'package:help_center/src/navigator/help_center_navigator.dart';
import 'package:help_center/src/presentation/page/help_center_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): search topics, whose results leave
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
class HelpCenterFlow extends StatelessWidget {
  const HelpCenterFlow({
    required this.navigator,
    this.initialQuery,
    super.key,
  });

  final HelpCenterNavigator navigator;

  /// Starts the search with this text in the field, searched at once. Null
  /// or blank opens on the recent searches, with the keyboard up.
  final String? initialQuery;

  /// [initialQuery], with a blank one as none.
  String? get _query {
    final query = initialQuery;
    return query == null || query.trim().isEmpty ? null : query;
  }

  @override
  Widget build(BuildContext context) => FeatureFlow<HelpCenterFlowState>(
    key: ValueKey(_query),
    flowInitializer: const HelpCenterDIInitializer(),
    rootImports: helpCenterRootImports,
    provide: (scope) => scope.registerSingleton<HelpCenterNavigator>(navigator),
    localizationsDelegates: const [HelpCenterL10n.delegate],
    state: HelpCenterFlowState(initialQuery: _query),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'search',
        arguments: state.initialQuery,
        child: HelpCenterPage(initialQuery: state.initialQuery),
      ),
    ],
  );
}

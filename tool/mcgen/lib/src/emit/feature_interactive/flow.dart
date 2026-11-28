// The interactive flow layer: the barrel, the ids, DI, the navigator
// contract and the flow (Tide nav 3.3, 3.4; ADR-0012, ADR-0014). The flow
// state, the analytics vocabulary and the ticker are the module's own.
// `flow_scope.dart` is wire's (ADR-0018).

import 'package:mcgen/src/emit/feature_interactive/model.dart';
import 'package:mcgen/src/emit/feature_interactive/text.dart';

void emitFlow(Out ctx, IxModel m) {
  _barrel(ctx, m);
  for (final id in m.ids) {
    ctx.file(
      'lib/src/domain/model/${id.file}',
      '${docBlock(id.doc)}extension type const ${id.name}(${id.type} value) {}\n',
    );
  }
  ctx.file('lib/src/di/di_initializer.dart', _di(m));
  ctx.file('lib/src/navigator/${m.module}_navigator.dart', _navigator(m));
  ctx.file('lib/src/flow/${m.module}_flow.dart', _flow(m));
}

void _barrel(Out ctx, IxModel m) {
  final nav = m.spec.navigator!;
  final argTypes = {
    for (final o in nav.outbound) ...o.args,
  };
  final exports = <String, List<String>>{
    for (final id in m.ids)
      if (argTypes.contains(id.name))
        m.uri('domain/model/${id.file}'): [id.name],
    m.uri('flow/${m.module}_flow.dart'): [m.flow],
    m.uri('navigator/${m.module}_navigator.dart'): [m.navigator],
  };
  final preamble = commentLines(
    m.text(
      'barrel.preamble',
      'The public surface (R4, checked by mc_arch_check and the architecture\n'
          "test): the flow, its navigator and the navigator's argument types. No\n"
          "`library;` directive (Tide's `unnecessary_library_directive`).",
    ),
  );
  final uris = exports.keys.toList()..sort();
  ctx.file(
    'lib/${m.module}.dart',
    '$preamble${[for (final u in uris) "export '$u' show ${(exports[u]!..sort()).join(', ')};"].join('\n')}\n',
  );
}

String _di(IxModel m) => tpl(
  '''
import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_di/mc_di.dart';
import '<<config_uri>>';

/// Registers this feature's types in its flow's own container (Tide's
/// boilerplate shape; plan 01 §3.3).
class <<DIInitializer>> extends McDIInitializer {
  const <<DIInitializer>>() : super(_init);
}

@InjectableInit()
FutureOr<GetIt> _init(GetIt getIt, String? environment) =>
    getIt.init(environment: environment);
''',
  {
    'config_uri': m.uri('di/di_initializer.config.dart'),
    'DIInitializer': m.diInitializer,
  },
);

String _navigator(IxModel m) {
  final nav = m.spec.navigator!;
  final argUris = {
    for (final o in nav.outbound)
      for (final a in o.args)
        if (m.idOf(a) case final id?) m.uri('domain/model/${id.file}'),
  };
  final methods = [
    for (final o in nav.outbound)
      docBlock(
            m.text('navigator.${o.name}', 'Leaves the feature: ${o.name}.'),
            indent: '  ',
          ) +
          '  ${o.returns ?? 'void'} ${o.name}(${[for (final (i, a) in o.args.indexed) '$a ${i == 0 ? 'id' : 'id${i + 1}'}'].join(', ')});',
  ];
  return '${imports(argUris)}${argUris.isEmpty ? '' : '\n\n'}'
      '${docBlock(nav.doc)}abstract interface class ${m.navigator} {\n'
      '${methods.join('\n\n')}\n}\n';
}

String _flow(IxModel m) {
  final timed = m.timed;
  final req = m.request;
  final uris = [
    'package:flutter/widgets.dart',
    'package:mc_analytics/mc_analytics.dart',
    'package:mc_feature_flow/mc_feature_flow.dart',
    'package:mc_monitoring/mc_monitoring.dart',
    m.uri('di/di_initializer.dart'),
    m.uri('di/flow_scope.dart'),
    m.uri(m.file('seeds')),
    m.uri(m.file('analytics')),
    if (timed) m.uri(m.file('ticker')),
    m.uri('flow/${m.module}_flow_state.dart'),
    m.uri('l10n/${m.module}_l10n.dart'),
    m.uri('navigator/${m.module}_navigator.dart'),
    m.uri(
      'presentation/page/${m.prefixSnake}_play_page.dart',
    ),
    m.uri('presentation/page/${m.prefixSnake}_results_page.dart'),
    m.uri('presentation/page/${m.prefixSnake}_setup_page.dart'),
  ];
  final request = m.name('request');
  final seeds = m.name('seeds');
  final fieldNames = [for (final f in req) f.name];
  final linkedSwitch = fieldNames.length == 1
      ? 'switch (${fieldNames.single}) {\n'
            '      final a? => $request(${fieldNames.single}: a, seed: seed),\n'
            '      _ => null,\n'
            '    }'
      : 'switch ((${fieldNames.join(', ')})) {\n'
            '      (${[for (final (i, _) in fieldNames.indexed) 'final ${String.fromCharCode(99 + i)}?'].join(', ')}) => $request(\n'
            '        ${[for (final (i, n) in fieldNames.indexed) '$n: ${String.fromCharCode(99 + i)}'].join(',\n        ')},\n'
            '        seed: seed,\n'
            '      ),\n'
            '      _ => null,\n'
            '    }';
  final requestDoc = docBlock(
    m.text(
      'flow.request_doc',
      'Opens the flow at that round. The server checks the values: an unknown\none shows the round\'s error.',
    ),
    indent: '  ',
  );
  final ctor = [
    'required this.navigator',
    if (timed) 'required this.clock',
    'required this.nextSeed',
    for (final f in req) 'this.${f.name}',
    'this.seed',
    'super.key',
  ];
  final provide = [
    '..registerSingleton<${m.navigator}>(navigator)',
    if (timed)
      '..registerSingleton<${m.name('ticker')}>(${m.name('ticker')}(clock))',
    '..registerSingleton<$seeds>($seeds(nextSeed))',
  ];
  return tpl(
    '${imports(uris)}\n\n'
    '${docBlock(m.text('flow.doc', "The feature's only entry point (R4): a setup page, a round and its\nresults. Its items and signing in leave the feature through [navigator]."))}'
    r'''
class <<Flow>> extends StatelessWidget {
  const <<Flow>>({
    <<ctor>>,
  });

  final <<Navigator>> navigator;

<<clock>>  <<nextSeedDoc>>final int Function() nextSeed;

<<requestDoc>>  <<requestFields>>

<<seedDoc>>  final int? seed;

  @override
  Widget build(BuildContext context) {
    final linked = <<linked>>;
    return FeatureFlow<<<FlowState>>>(
      key: ValueKey((<<keyFields>>)),
      flowInitializer: const <<DIInitializer>>(),
      rootImports: <<rootImports>>,
      provide: (scope) => scope
        <<provide>>,
      localizationsDelegates: const [<<L10n>>.delegate],
      observers: [
        AnalyticsFlowObserver(
          (context) => context.di<AnalyticsTracker>(),
          host: (context) => FlowScope.read(context).outerRoute,
        ),
      ],
<<onCompleteComment>>      onComplete: (_) => _leave(context),
      state: <<FlowState>>(linked: linked != null, round: linked),
      onGeneratePages: (state) => [
        if (!state.linked)
          const McFlowPage(name: <<setupScreen>>, child: <<SetupPage>>()),
        if (state.result != null)
          const McFlowPage(
            name: <<resultsScreen>>,
            child: <<ResultsPage>>(),
          )
        else if (state.round case final round?)
          McFlowPage(
            name: <<playScreen>>,
            arguments: round,
            child: <<PlayPage>>(key: ValueKey(round)),
          ),
      ],
    );
  }
}

void _leave(BuildContext context) {
  final navigator = Navigator.maybeOf(context);
  if (navigator != null && navigator.canPop()) {
    navigator.pop();
  }
}
''',
    {
      'Flow': m.flow,
      'Navigator': m.navigator,
      'FlowState': m.flowState,
      'DIInitializer': m.diInitializer,
      'rootImports': m.rootImports,
      'L10n': m.l10nClass,
      'ctor': ctor.join(',\n    '),
      'clock': timed
          ? '${docBlock(m.text('flow.clock_doc', 'Monotonic milliseconds: the round\'s time (ADR-0014).'), indent: '  ')}  final int Function() clock;\n\n'
          : '',
      'nextSeedDoc':
          '${docBlock(m.text('flow.next_seed_doc', 'A new round seed when the player starts a round.')).replaceAll(RegExp(r'^', multiLine: true), '  ').trimLeft()}',
      'requestDoc': requestDoc.trimLeft(),
      'requestFields': [
        for (final f in req) 'final ${f.type}? ${f.name};',
      ].join('\n  '),
      'seedDoc': docBlock(
        m.text(
          'flow.seed_doc',
          'The round seed; a new one from [nextSeed] when null (drawn once, when\nthe round loads).',
        ),
        indent: '  ',
      ),
      'linked': linkedSwitch,
      'keyFields': [...fieldNames, 'seed'].join(', '),
      'provide': provide.join('\n        '),
      'onCompleteComment': docBlock(
        m.text(
          'flow.on_complete',
          'A linked round that is left leaves the flow (to the route below). A\npop, not `maybePop`: the play page guards the route against pops it\ndid not ask for (the back swipe), and this one it did ask for.',
        ),
        indent: '      ',
      ).replaceAll('///', '//'),
      'setupScreen': m.name('setup_screen'),
      'playScreen': m.name('play_screen'),
      'resultsScreen': m.name('results_screen'),
      'SetupPage': m.name('setup_page'),
      'PlayPage': m.name('play_page'),
      'ResultsPage': m.name('results_page'),
    },
  );
}

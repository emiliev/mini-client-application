// The settings flow layer, rendered from the spec: the barrel, DI, the
// navigator contract, the flow state, the flow and the spacing extension
// (Tide nav 3.3, 3.4; ADR-0013). `lib/src/di/flow_scope.dart` is `mcgen
// wire`'s (ADR-0018).

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/emit/feature_settings/model.dart';
import 'package:mcgen/src/emit/feature_settings/text.dart';

void emitFlow(Out ctx, StModel m) {
  _barrel(ctx, m);
  _di(ctx, m);
  _navigator(ctx, m);
  _flowState(ctx, m);
  _flow(ctx, m);
  if (m.spacing != null) _spacing(ctx, m);
}

void _barrel(Out ctx, StModel m) {
  final preamble = commentLines(
    m.text(
      'barrel.preamble',
      'The public surface (R4, checked by mc_arch_check and the architecture\n'
          'test): the flow and its navigator. No `library;` directive (Tide\'s\n'
          '`unnecessary_library_directive`).',
    ),
  );
  ctx.file(
    'lib/${m.module}.dart',
    '$preamble'
        "export 'package:${m.module}/src/flow/${m.module}_flow.dart' show ${m.flow};\n"
        "export 'package:${m.module}/src/navigator/${m.module}_navigator.dart' show ${m.navigator};\n",
  );
}

void _di(Out ctx, StModel m) {
  ctx.file(
    'lib/src/di/di_initializer.dart',
    '${imports([
          'dart:async',
          'package:get_it/get_it.dart',
          'package:injectable/injectable.dart',
          'package:mc_di/mc_di.dart',
          'package:${m.module}/src/di/di_initializer.config.dart',
        ])}\n\n'
        '${docBlock(m.text('di.doc', "Registers this feature's types in its flow's own container (Tide's\nboilerplate shape; plan 01 §3.3)."))}'
        'class ${m.diInitializer} extends McDIInitializer {\n'
        '  const ${m.diInitializer}() : super(_init);\n'
        '}\n\n'
        '@InjectableInit()\n'
        'FutureOr<GetIt> _init(GetIt getIt, String? environment) =>\n'
        '    getIt.init(environment: environment);\n',
  );
}

void _navigator(Out ctx, StModel m) {
  final nav = m.spec.navigator!;
  final b = StringBuffer(
    docBlock(
      nav.doc ??
          'What ${m.module} needs from outside: intents in the feature\'s own\n'
              'language, never routes (plan 01 §4.1). Only blocs call it.',
    ),
  )..writeln('abstract interface class ${m.navigator} {');
  for (final (i, o) in nav.outbound.indexed) {
    if (i > 0) b.writeln();
    b
      ..write(
        docBlock(
          m.text(
            'navigator.${o.name}',
            'Leaves the feature: ${snakeCase(o.name).replaceAll('_', ' ')}.',
          ),
          indent: '  ',
        ),
      )
      ..writeln(
        '  ${o.returns == null ? 'void' : 'Future<${o.returns}>'} ${o.name}();',
      );
  }
  b.writeln('}');
  ctx.file('lib/src/navigator/${m.module}_navigator.dart', '$b');
}

void _flowState(Out ctx, StModel m) {
  final fields = m.stateFields;
  final path = 'lib/src/flow/${m.module}_flow_state.dart';
  if (fields == null) {
    ctx.file(
      path,
      '${docBlock(m.text('flow_state.doc', 'The flow\'s state: none. What the page shows lives in its bloc.'))}'
      'final class ${m.flowState} {\n'
      '  const ${m.flowState}();\n'
      '}\n',
    );
    return;
  }
  final b = StringBuffer();
  for (final (i, f) in fields.indexed) {
    if (i > 0) b.writeln();
    b.write(docBlock(f.doc, indent: '    '));
    final d = f.defaultValue;
    final nullable = f.type.endsWith('?');
    b.writeln(
      d != null
          ? '    @Default($d) ${f.type} ${f.name},'
          : nullable
          ? '    ${f.type} ${f.name},'
          : '    required ${f.type} ${f.name},',
    );
  }
  ctx.file(
    path,
    "import 'package:freezed_annotation/freezed_annotation.dart';\n\n"
    "part '${m.module}_flow_state.freezed.dart';\n\n"
    '${docBlock(m.text('flow_state.doc', 'What the flow shows, not which page is on top (plan 01 §4.1). Pure Dart,\nso the bloc that updates it stays Flutter-free (R15).'))}'
    '@freezed\n'
    'abstract class ${m.flowState} with _\$${m.flowState} {\n'
    '  const factory ${m.flowState}({\n'
    '$b'
    '  }) = _${m.flowState};\n'
    '}\n',
  );
}

void _flow(Out ctx, StModel m) {
  final conditional = m.pages.any((p) => p.when != null);
  String page(StPage p) =>
      'McFlowPage(name: ${p.screen}, child: ${p.widget}())';
  final pages = conditional
      ? '[\n'
            '${[for (final p in m.pages) p.when == null ? '          const ${page(p)},' : '          if (state.${p.when}) const ${page(p)},'].join('\n')}\n'
            '        ]'
      : 'const [\n'
            '${[for (final p in m.pages) '          ${page(p)},'].join('\n')}\n'
            '        ]';
  ctx.file(
    'lib/src/flow/${m.module}_flow.dart',
    '${imports([
          'package:flutter/widgets.dart',
          'package:mc_analytics/mc_analytics.dart',
          'package:mc_feature_flow/mc_feature_flow.dart',
          'package:mc_monitoring/mc_monitoring.dart',
          'package:${m.module}/src/di/di_initializer.dart',
          'package:${m.module}/src/di/flow_scope.dart',
          'package:${m.module}/src/domain/${m.analyticsFile}',
          'package:${m.module}/src/flow/${m.module}_flow_state.dart',
          'package:${m.module}/src/l10n/${m.module}_l10n.dart',
          'package:${m.module}/src/navigator/${m.module}_navigator.dart',
          for (final p in m.pages) 'package:${m.module}/src/presentation/page/${p.file}',
        ])}\n\n'
        '${docBlock(m.text('flow.doc', "The feature's only entry point (R4): the settings pages of ${m.module}.\n\nThe app builds it from a route with the navigator implementation from\nits wiring; tests pass a mock.\n\nImmutable after creation: the flow reads [navigator] once, when its\nscope opens."))}'
        'class ${m.flow} extends StatelessWidget {\n'
        '  const ${m.flow}({required this.navigator, super.key});\n\n'
        '  final ${m.navigator} navigator;\n\n'
        '  @override\n'
        '  Widget build(BuildContext context) => FeatureFlow<${m.flowState}>(\n'
        '        flowInitializer: const ${m.diInitializer}(),\n'
        '        rootImports: ${m.rootImports},\n'
        '        provide: (scope) =>\n'
        '            scope.registerSingleton<${m.navigator}>(navigator),\n'
        '        localizationsDelegates: const [${m.l10nClass}.delegate],\n'
        '${commentLines(m.text('flow.observer_comment', "The flow's ${m.pages.length == 1 ? 'page is a screen' : 'pages are screens'}: resolved inside the flow, without a\ndependency on the host route (F-0056 §4)."), indent: '        ').trimRight()}\n'
        '        observers: [\n'
        '          AnalyticsFlowObserver(\n'
        '            (context) => context.di<AnalyticsTracker>(),\n'
        '            host: (context) => FlowScope.read(context).outerRoute,\n'
        '          ),\n'
        '        ],\n'
        '        state: const ${m.flowState}(),\n'
        '        onGeneratePages: (state) => $pages,\n'
        '      );\n'
        '}\n',
  );
}

void _spacing(Out ctx, StModel m) {
  final s = m.spacing!;
  final plural = '${s.word}s';
  ctx.file(
    'lib/src/presentation/widget/settings_spacing.dart',
    '${imports([
          'package:flutter/material.dart',
          'package:mc_ds_tokens/mc_ds_tokens.dart',
          'package:${m.module}/src/l10n/${m.module}_l10n.dart',
        ])}\n\n'
        '${docBlock(m.text('spacing.doc', "The screen's spacing under the app's density (ADR-0013): `Compact` sets\n`ThemeData.visualDensity` to `VisualDensity.compact`, and every gap of\nthis screen tightens with it."))}'
        'extension ${s.extension} on BuildContext {\n'
        '  /// Whether the app runs at a compact density.\n'
        '  bool get isCompact => Theme.of(this).visualDensity == VisualDensity.compact;\n\n'
        '  /// The gap between two $plural of the screen.\n'
        '  double get ${s.gap} => isCompact ? McSpacing.md : McSpacing.xl;\n\n'
        '${docBlock(m.text('spacing.header_gap', "The gap between a ${s.word}'s header and its rows."), indent: '  ')}'
        '  double get headerGap => isCompact ? McSpacing.xs : McSpacing.sm;\n\n'
        "  /// The feature's strings.\n"
        '  ${m.l10nClass} get settingsL10n => ${m.l10nClass}.of(this);\n'
        '}\n',
  );
}

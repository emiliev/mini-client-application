// The interactive tests mcgen manages: a failing owned stub for every step
// of the features that is not one of `mc_test_steps`' shared steps. A round's
// steps read the module's own env, engine fixtures and widgets (what a
// choice looks like, which seed plays), so they are the module's own from
// the first write; the architecture test (it checks the engine's purity, an
// IX rule of ADR-0014), the env, the contract, flow-scope and painter tests
// are owned too.

import 'package:mcgen/src/emit/common/bdd.dart';
import 'package:mcgen/src/emit/feature_interactive/model.dart';
import 'package:mcgen/src/emit/feature_interactive/text.dart';
import 'package:mcgen/src/core/naming.dart';

void emitTests(Out ctx, IxModel m) {
  final usage = <String, String>{};
  for (final line in allSteps(m.spec.bdd).where((l) => !l.startsWith('#'))) {
    usage.putIfAbsent(stepFileName(line), () => stepText(line));
  }
  for (final MapEntry(key: name, value: text) in usage.entries) {
    if (sharedSteps.contains(name)) continue;
    final fn = camelCase(name);
    ctx.file(
      'test/feature/step/$name.dart',
      _stub(fn, m.text('step.$name.usage', text), text),
      owned: true,
    );
  }
}

/// A step mcgen has no template for: written once, for a human to fill in.
String _stub(String fn, String usage, String text) {
  final params = [
    'WidgetTester tester',
    for (final (i, p) in stepParams(text).indexed)
      '${RegExp(r'^-?[0-9]+$').hasMatch(p) ? 'int' : 'String'} p${i + 1}',
  ];
  return "import 'package:flutter_test/flutter_test.dart';\n\n"
      '/// Usage: $usage\n'
      '///\n'
      '/// Written once by mcgen (no interactive template); owned from now on.\n'
      'Future<void> $fn(${params.join(', ')}) async {\n'
      "  fail('step \"$fn\" is not written yet');\n"
      '}\n';
}

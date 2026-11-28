// The settings tests mcgen manages: the sign-in and scroll steps every
// settings feature shares, from templates, and a failing stub for every
// other step (or, for a module with a `skeleton`, the skeleton's own step).
// The test env, the architecture, flow-scope and contract tests are the
// module's own (owned).
//
// A step calls into the env by name (`pendingSignIns`, `signIn`,
// `signInRequests`, the body key): the env is where the module's fixtures
// and finders live, so a step file stays the same for every settings
// feature.

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/emit/common/bdd.dart';
import 'package:mcgen/src/emit/feature_settings/model.dart';
import 'package:mcgen/src/emit/feature_settings/skeleton.dart';
import 'package:mcgen/src/emit/feature_settings/step_templates.dart';
import 'package:mcgen/src/emit/feature_settings/text.dart';

/// The step file name -> the template key.
const _stepKeys = {
  'signing_in_fails': 'sign_in_fails',
  'signing_in_is_cancelled': 'sign_in_cancel',
  'signing_in_succeeds_as': 'sign_in_ok',
  'signs_in_elsewhere': 'signs_in_elsewhere',
  'the_session_ends_elsewhere': 'session_ends',
  'the_app_was_asked_to_sign_in_time': 'asked_sign_in_time',
  'the_app_was_asked_to_sign_in_times': 'asked_sign_in_times',
  'i_scroll_through_the_settings': 'scroll_through',
};

/// The steps whose templates read the sign-in half of the env.
const needsSignIn = {
  'signing_in_fails',
  'signing_in_is_cancelled',
  'signing_in_succeeds_as',
  'signs_in_elsewhere',
  'the_app_was_asked_to_sign_in_time',
  'the_app_was_asked_to_sign_in_times',
};

/// Every step file this module's features use that is not a shared step,
/// with the feature text of its first use.
Map<String, String> stepsUsed(StModel m) {
  final usage = <String, String>{};
  for (final line in allSteps(m.spec.bdd)) {
    usage.putIfAbsent(stepFileName(line), () => stepText(line));
  }
  return {
    for (final e in usage.entries)
      if (!sharedSteps.contains(e.key)) e.key: e.value,
  };
}

void emitTests(Out ctx, StModel m) {
  final skeletonSteps = m.kind == null
      ? const <String, StepBuilder>{}
      : skeletonStepBuilders(m);
  for (final MapEntry(key: name, value: text) in stepsUsed(m).entries) {
    final fn = camelCase(name);
    final path = 'test/feature/step/$name.dart';
    final usage = m.text('step.$name.usage', text);
    final key =
        _stepKeys[name] ??
        (m.openStep != null && stepFileName(m.openStep!) == name
            ? 'open'
            : null);
    if (key != null) {
      final t = stepTemplates[key]!;
      // A slot may spell the parameter list the way the exemplar's author
      // broke it (a trailing comma is kept by the formatter).
      final params = m.optionalText('step.$name.params');
      final file = params == null
          ? t.file
          : t.file.replaceFirst(
              '(WidgetTester tester, int count)',
              '($params)',
            );
      ctx.file(
        path,
        tpl(file, {
          'module': m.module,
          'body_key': m.bodyKey,
          'usage': usage,
          'fn': fn,
          'doc': docBlock(m.text('step.$name.doc', t.doc)).trimRight(),
        }),
      );
      continue;
    }
    final own = skeletonSteps[name];
    if (own != null) {
      ctx.file(path, own(usage), owned: true);
      continue;
    }
    ctx.file(path, _stub(fn, usage, text), owned: true);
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
      '/// Written once by mcgen (no settings template); owned from now on.\n'
      'Future<void> $fn(${params.join(', ')}) async {\n'
      "  fail('step \"$fn\" is not written yet');\n"
      '}\n';
}

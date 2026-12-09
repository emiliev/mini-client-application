import 'dart:io';

import 'package:mc_gen/src/bdd/bdd_generator.dart';
import 'package:mc_gen/src/bdd/suite.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// T-0094 OPT 3: each shared step is its own library and its own Bazel
/// target, so the index maps a step to its own URI and a suite imports (and
/// depends on) the steps it uses only.
void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('mc-gen-steps-');
    for (final f in [
      'lib/mc_test_steps.dart',
      'lib/data_table.dart',
      'lib/src/helper.dart',
      'lib/interaction/i_tap.dart',
      'lib/assertions/i_see.dart',
    ]) {
      File(p.join(root.path, 'steps', f))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync('// $f\n');
    }
  });

  tearDown(() => root.deleteSync(recursive: true));

  test('T-0094-AC5: a step is indexed by its own URI; lib/src and lib/*.dart '
      'are not steps', () {
    expect(sharedSteps(root.path, 'steps'), {
      'i_see.dart': 'package:mc_test_steps/assertions/i_see.dart',
      'i_tap.dart': 'package:mc_test_steps/interaction/i_tap.dart',
    });
  });

  test('T-0094-AC5: two steps with one file name fail', () {
    File(p.join(root.path, 'steps', 'lib/assertions/i_tap.dart'))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync('//\n');
    expect(
      () => sharedSteps(root.path, 'steps'),
      throwsA(
        isA<BddGenerationError>().having(
          (e) => e.message,
          'message',
          contains('two steps named i_tap.dart'),
        ),
      ),
    );
  });

  test('T-0094-AC5: a step file below its group fails', () {
    File(p.join(root.path, 'steps', 'lib/interaction/deep/i_wave.dart'))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync('//\n');
    expect(
      () => sharedSteps(root.path, 'steps'),
      throwsA(
        isA<BddGenerationError>().having(
          (e) => e.message,
          'message',
          contains('lib/interaction/deep/i_wave.dart: a step is'),
        ),
      ),
    );
  });

  test('T-0094-AC5: a suite imports each step it uses once, sorted, and the '
      'table class from its own library', () {
    final dart = generateFeatureTest(
      input: '''
Feature: Counter
  Scenario: It counts
    When I tap {'+'}
    Then I see {'1'}
    And I tap {'+'}
''',
      inputAsset: 'test/feature/counter.feature',
      package: 'counter',
      localSteps: const [],
      sharedSteps: sharedSteps(root.path, 'steps'),
      config: bddConfig,
    );
    final imports = RegExp(
      "^import '([^']+)'",
      multiLine: true,
    ).allMatches(dart).map((m) => m.group(1)!).toList();
    expect(imports, [
      'package:flutter_test/flutter_test.dart',
      'package:mc_test_steps/assertions/i_see.dart',
      'package:mc_test_steps/interaction/i_tap.dart',
      'package:mc_test_utils/session.dart',
    ]);
    expect(
      bddConfig['dataTableImport'],
      'package:mc_test_steps/data_table.dart',
    );
  });
}

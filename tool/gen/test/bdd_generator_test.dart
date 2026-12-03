import 'package:mc_gen/src/bdd/bdd_generator.dart';
import 'package:test/test.dart';

const _feature = '''
@T-0001-AC9
Feature: Counter
  Background:
    Given the app is ready

  @T-0001-AC1 @smoke
  Scenario: It counts
    When I tap {'+'}
    Then I see {'1'}

  Scenario: It lists
    Then I see the rows
      | 'name' |
      | 'a'    |
''';

const _shared = {
  'i_tap.dart': 'package:steps/steps.dart',
  'i_see.dart': 'package:steps/steps.dart',
  'i_see_the_rows.dart': 'package:steps/steps.dart',
};

String _generate({
  String input = _feature,
  List<String> local = const ['test/feature/step/the_app_is_ready.dart'],
  Map<String, String> shared = _shared,
  Map<String, Object?> config = const {
    'testMethodName': 'mcTestWidgets',
    'customHeaders': ["import 'package:flutter_test/flutter_test.dart';"],
    'dataTableImport': 'package:steps/steps.dart',
  },
}) => generateFeatureTest(
  input: input,
  inputAsset: 'test/feature/counter.feature',
  package: 'counter',
  localSteps: local,
  sharedSteps: shared,
  config: config,
  languageVersion: '3.13',
);

void main() {
  test('scenario tags and feature tags reach the test method as tags', () {
    final String dart = _generate();
    expect(dart, contains("mcTestWidgets('''It counts'''"));
    expect(dart, contains("tags: ['T-0001-AC9', 'T-0001-AC1', 'smoke']"));
    expect(dart, contains("tags: ['T-0001-AC9']"));
    expect(dart, isNot(contains('@Tags')));
  });

  test('local steps import relatively, shared steps once by URI', () {
    final String dart = _generate();
    expect(dart, contains("import './step/the_app_is_ready.dart';"));
    expect(
      RegExp("import 'package:steps/steps.dart';").allMatches(dart),
      hasLength(1),
    );
    expect(dart, isNot(contains('mc_shared_step')));
  });

  test('a data table uses the configured DataTable library', () {
    final String dart = _generate();
    expect(dart, isNot(contains('package:bdd_widget_test')));
    expect(dart, contains("import 'package:steps/steps.dart' as bdd;"));
    expect(dart, contains('const bdd.DataTable(['));
  });

  test('missing steps fail naming each of them', () {
    expect(
      () => _generate(local: const [], shared: const {}),
      throwsA(
        isA<BddGenerationError>().having(
          (e) => e.message,
          'message',
          allOf(
            contains('4 step(s) have no definition'),
            contains(
              '"the app is ready" -> test/feature/step/the_app_is_ready.dart',
            ),
            contains('i_tap.dart (iTap)'),
          ),
        ),
      ),
    );
  });

  test('a step outside the step folder does not count', () {
    expect(
      () => _generate(local: const ['test/feature/util/the_app_is_ready.dart']),
      throwsA(isA<BddGenerationError>()),
    );
  });

  test('a local step shadowing a shared one fails', () {
    expect(
      () => _generate(
        local: const [
          'test/feature/step/the_app_is_ready.dart',
          'test/feature/step/i_see.dart',
        ],
      ),
      throwsA(
        isA<BddGenerationError>().having(
          (e) => e.message,
          'message',
          contains(
            'test/feature/step/i_see.dart shadows package:steps/steps.dart',
          ),
        ),
      ),
    );
  });

  test('skip and wip tags are refused', () {
    expect(
      () => _generate(input: _feature.replaceFirst('@smoke', '@skip')),
      throwsA(isA<BddGenerationError>()),
    );
  });

  test('options that need undeclared files are refused', () {
    for (final key in ['addHooks', 'include', 'externalSteps']) {
      expect(
        () => _generate(config: {key: true}),
        throwsA(isA<BddGenerationError>()),
        reason: key,
      );
    }
  });

  test('stubs are only made for missing steps', () {
    final List<({String asset, String content})> stubs = missingStepStubs(
      input: _feature,
      inputAsset: 'test/feature/counter.feature',
      package: 'counter',
      localSteps: const [],
      sharedSteps: const {'i_tap.dart': 'package:steps/steps.dart'},
      config: const {'dataTableImport': 'package:steps/steps.dart'},
    );
    expect(stubs.map((s) => s.asset), [
      'test/feature/step/the_app_is_ready.dart',
      'test/feature/step/i_see.dart',
      'test/feature/step/i_see_the_rows.dart',
    ]);
    expect(stubs.first.content, contains('/// Usage: the app is ready'));
    expect(stubs.first.content, contains('Future<void> theAppIsReady('));
    expect(
      stubs.last.content,
      contains("import 'package:steps/steps.dart' as bdd;"),
    );
  });

  test('imports are sorted for directives_ordering', () {
    final String dart = _generate();
    final List<String> imports = RegExp(
      "^import '([^']+)'",
      multiLine: true,
    ).allMatches(dart).map((m) => m.group(1)!).toList();
    expect(imports, [
      'package:flutter_test/flutter_test.dart',
      'package:steps/steps.dart',
      'package:steps/steps.dart',
      './step/the_app_is_ready.dart',
    ]);
  });

  test('a data-table stub sorts its DataTable import', () {
    final ({String asset, String content}) stub = missingStepStubs(
      input: _feature,
      inputAsset: 'test/feature/counter.feature',
      package: 'counter',
      localSteps: const ['test/feature/step/the_app_is_ready.dart'],
      sharedSteps: const {
        'i_tap.dart': 'package:steps/steps.dart',
        'i_see.dart': 'package:steps/steps.dart',
      },
      config: const {'dataTableImport': 'package:steps/steps.dart'},
      languageVersion: '3.13',
    ).single;
    expect(
      stub.content,
      startsWith(
        "import 'package:flutter_test/flutter_test.dart';\n"
        "import 'package:steps/steps.dart' as bdd;\n",
      ),
    );
  });

  test('two local steps with one file name fail', () {
    expect(
      () => _generate(
        local: const [
          'test/feature/step/the_app_is_ready.dart',
          'test/feature/step/sub/the_app_is_ready.dart',
        ],
      ),
      throwsA(
        isA<BddGenerationError>().having(
          (e) => e.message,
          'message',
          contains('two step files named the_app_is_ready.dart'),
        ),
      ),
    );
  });

  test('a step folder above the feature is accepted', () {
    final String dart = _generate(
      local: const ['test/step/the_app_is_ready.dart'],
      config: const {
        'stepFolderName': '../step',
        'dataTableImport': 'package:steps/steps.dart',
      },
    );
    // As stock bdd_widget_test writes it: `p.join('.', '../step', file)`.
    expect(dart, contains("import './../step/the_app_is_ready.dart';"));
    expect(
      () => _generate(config: const {'stepFolderName': 'step'}),
      throwsA(isA<BddGenerationError>()),
    );
  });

  test('bad config and bad indexes are reported, not thrown raw', () {
    expect(() => decodeConfig('{'), throwsA(isA<BddGenerationError>()));
    expect(() => decodeConfig('[]'), throwsA(isA<BddGenerationError>()));
    expect(
      () => _generate(config: const {'testMethodName': 3}),
      throwsA(isA<BddGenerationError>()),
    );
    expect(
      () => parseStepIndex('{"import": "x", "steps": [1]}', 'x'),
      throwsA(isA<BddGenerationError>()),
    );
    expect(() => parseStepIndex('{', 'x'), throwsA(isA<BddGenerationError>()));
    expect(
      () => mergeStepIndexes({
        'a': '{"import": "package:a/a.dart", "steps": ["s.dart"]}',
        'b': '{"import": "package:b/b.dart", "steps": ["s.dart"]}',
      }),
      throwsA(isA<BddGenerationError>()),
    );
  });

  test('parseStepIndex maps file names to the import', () {
    expect(
      parseStepIndex(
        '{"import": "package:s/s.dart", "steps": ["a.dart"]}',
        'x',
      ),
      {'a.dart': 'package:s/s.dart'},
    );
    expect(() => parseStepIndex('[]', 'x'), throwsA(isA<BddGenerationError>()));
  });
}

import 'dart:convert';
import 'dart:io';

import 'package:mc_gen/src/bdd/suite.dart';
import 'package:mc_gen/src/gen.dart';
import 'package:mc_gen/src/workspace.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// A one-member workspace whose only generator is BDD (no SDK tools run).
Directory _workspace() {
  final root = Directory.systemTemp.createTempSync('mc-gen-test-');
  void write(String rel, String text) {
    File(p.join(root.path, rel))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(text);
  }

  write('pubspec.yaml', 'name: ws\nworkspace:\n  - pkg/greeting\n');
  write(
    '.dart_tool/package_config.json',
    jsonEncode({'configVersion': 2, 'packages': <Object>[]}),
  );
  write('.dart_tool/package_graph.json', jsonEncode({'packages': <Object>[]}));
  write(
    'pkg/greeting/pubspec.yaml',
    'name: greeting\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\n',
  );
  write(
    'pkg/greeting/test/feature/greeting.feature',
    "Feature: Greeting\n  @T-0001-AC1\n  Scenario: Hello\n    Given the app is running\n",
  );
  write(
    'pkg/greeting/test/feature/step/the_app_is_running.dart',
    "import 'package:flutter_test/flutter_test.dart';\n\n"
        'Future<void> theAppIsRunning(WidgetTester tester) async {}\n',
  );
  write(
    'pkg/greeting/test/feature/util/greeting_env.dart',
    'void bddSetUpAll() {}\n',
  );
  // The resolution is newer than every pubspec (no pub get in the tests).
  File(p.join(root.path, '.dart_tool/package_config.json'))
      .setLastModifiedSync(DateTime.now().add(const Duration(hours: 1)));
  return root;
}

Future<(int, String)> _gen(
  Directory root, {
  bool check = false,
  _Sink? errors,
}) async {
  final sink = _Sink();
  final code = await runGen(
    GenOptions(
      root: root.path,
      dart: Platform.resolvedExecutable,
      flutter: 'flutter-is-not-needed',
      packages: const ['pkg/greeting'],
      check: check,
    ),
    log: sink,
    errors: errors,
  );
  return (code, sink.text);
}

void main() {
  group('compare', () {
    final a = utf8.encode('a');
    final b = utf8.encode('b');
    test('T-0086-AC1_stale: a generated file whose bytes differ is STALE', () {
      expect(
        compare('x', {'lib/a.g.dart': a}, {'lib/a.g.dart': b}).join(),
        'STALE x/lib/a.g.dart',
      );
    });
    test('T-0086-AC1_missing: a generated file the tree lacks is MISSING', () {
      expect(
        compare('x', {'lib/a.g.dart': a}, {}).join(),
        'MISSING x/lib/a.g.dart',
      );
    });
    test('T-0086-AC1_orphan: a generated file nothing produces is ORPHAN', () {
      expect(
        compare('x', {}, {'lib/a.g.dart': a}).join(),
        'ORPHAN x/lib/a.g.dart',
      );
    });
    test('equal bytes are no finding', () {
      expect(
        compare(
          'x',
          {'lib/a.g.dart': a},
          {
            'lib/a.g.dart': [...a],
          },
        ),
        isEmpty,
      );
    });
  });

  group('tool/gen.sh end to end (BDD only)', () {
    late Directory root;
    setUp(() => root = _workspace());
    tearDown(() => root.deleteSync(recursive: true));
    String file(String rel) => p.join(root.path, 'pkg/greeting', rel);

    test('T-0086-AC1_deterministic: generates, then a second run and --check change nothing', () async {
      final (code, out) = await _gen(root);
      expect(code, 0, reason: out);
      expect(
        out,
        contains('GEN pkg/greeting: wrote 2, unchanged 0, removed 0'),
      );
      final first = File(file('test/feature/greeting_test.dart'))
          .readAsStringSync();
      expect(first, contains("'''Hello'''"));
      final (code2, out2) = await _gen(root);
      expect(code2, 0);
      expect(out2, contains('wrote 0, unchanged 2, removed 0'));
      expect(
        File(file('test/feature/greeting_test.dart')).readAsStringSync(),
        first,
      );
      final (code3, out3) = await _gen(root, check: true);
      expect(code3, 0, reason: out3);
      expect(out3, contains('GEN_CHECK ok packages=1'));
    });

    test(
      'T-0086-AC1_stale_missing_orphan: --check names each and writes nothing',
      () async {
        expect((await _gen(root)).$1, 0);
        File(file('test/feature/greeting_test.dart'))
            .writeAsStringSync('// edited\n');
        File(file('test/feature/bdd_test_main.dart')).deleteSync();
        File(file('test/feature/old_test.dart'))
            .writeAsStringSync('$generatedHeader\n// left over\n');
        final (code, out) = await _gen(root, check: true);
        expect(code, 1);
        expect(
          out,
          allOf(
            contains('STALE pkg/greeting/test/feature/greeting_test.dart'),
            contains('MISSING pkg/greeting/test/feature/bdd_test_main.dart'),
            contains('ORPHAN pkg/greeting/test/feature/old_test.dart'),
            contains(
              'GEN_CHECK FAILED packages=1 stale=1 missing=1 orphaned=1',
            ),
          ),
        );
        // --check writes nothing.
        expect(
          File(file('test/feature/greeting_test.dart')).readAsStringSync(),
          '// edited\n',
        );
        expect(
          File(file('test/feature/bdd_test_main.dart')).existsSync(),
          isFalse,
        );
        // A regeneration fixes all three.
        final (code2, out2) = await _gen(root);
        expect(code2, 0);
        expect(out2, contains('wrote 2, unchanged 0, removed 1'));
        expect((await _gen(root, check: true)).$1, 0);
      },
    );

    test(
      'T-0086-AC1_stale_input: an edited .feature makes its test STALE',
      () async {
        expect((await _gen(root)).$1, 0);
        final f = File(file('test/feature/greeting.feature'));
        f.writeAsStringSync(f.readAsStringSync().replaceFirst('Hello', 'Hi'));
        final (code, out) = await _gen(root, check: true);
        expect(code, 1);
        expect(
          out,
          contains('STALE pkg/greeting/test/feature/greeting_test.dart'),
        );
      },
    );

    test('T-0091-AC3_gen_refuses_l10n_yaml: an l10n.yaml fails generate and --check, naming it (ADR-0019)', () async {
      File(file('l10n.yaml')).writeAsStringSync('arb-dir: lib/src/l10n\n');
      for (final check in [false, true]) {
        final errors = _Sink();
        final (code, _) = await _gen(root, check: check, errors: errors);
        expect(code, 1, reason: 'check: $check');
        expect(errors.text, contains('pkg/greeting/l10n.yaml'));
        expect(errors.text, contains('ADR-0019'));
      }
    });

    test('a missing step fails generation, naming it', () async {
      File(file('test/feature/step/the_app_is_running.dart')).deleteSync();
      final errors = _Sink();
      final (code, _) = await _gen(root, errors: errors);
      expect(code, 1);
      expect(
        errors.text,
        contains(
          '"the app is running" -> test/feature/step/the_app_is_running.dart',
        ),
      );
    });
  });

  group('review round: never delete what no generator owns', () {
    late Directory root;
    setUp(() => root = _workspace());
    tearDown(() => root.deleteSync(recursive: true));
    String file(String rel) => p.join(root.path, 'pkg/greeting', rel);

    for (final (name, rel) in [
      (
        'a hand-written test/feature test',
        'test/feature/manual_widget_test.dart',
      ),
      ('an l10n look-alike', 'lib/src/l10n/foo_l10n_ext.dart'),
      ('a .g.dart no part names', 'lib/src/notes.g.dart'),
    ]) {
      test(
        'T-0086-AC1_unowned: $name is an error naming it, never deleted',
        () async {
          expect((await _gen(root)).$1, 0);
          File(file(rel))
            ..parent.createSync(recursive: true)
            ..writeAsStringSync('// hand-written\nvoid f() {}\n');
          final want = 'UNOWNED pkg/greeting/$rel: looks generated';
          // Write mode refuses and keeps the file.
          final e1 = _Sink();
          final (w, _) = await _gen(root, errors: e1);
          expect(w, 1);
          expect(e1.text, contains(want));
          expect(File(file(rel)).existsSync(), isTrue);
          // --check reports it, exits non-zero, and gives no advice to
          // regenerate (which would delete it).
          final e2 = _Sink();
          final (c, out) = await _gen(root, check: true, errors: e2);
          expect(c, 1);
          expect(e2.text, contains(want));
          expect('$out${e2.text}', isNot(contains('Run tool/gen.sh')));
          expect(File(file(rel)).existsSync(), isTrue);
        },
      );
    }

    test(
      'T-0086-AC1_provably_generated: header, part, feature or l10n options',
      () {
        final pkg = p.join(root.path, 'pkg/greeting');
        void write(String rel, String text) => File(p.join(pkg, rel))
          ..parent.createSync(recursive: true)
          ..writeAsStringSync(text);
        write('lib/src/a.g.dart', '$generatedHeader\n');
        write('lib/src/b.dart', "part 'b.freezed.dart';\n");
        write('lib/src/b.freezed.dart', 'x\n');
        write('lib/src/c.freezed.dart', 'x\n');
        write('test/feature/greeting_test.dart', 'x\n');
        write('test/feature/other_test.dart', 'x\n');
        write('lib/src/l10n/g_l10n_de.dart', 'x\n');
        expect(provablyGenerated(pkg, 'lib/src/a.g.dart'), isTrue);
        expect(provablyGenerated(pkg, 'lib/src/b.freezed.dart'), isTrue);
        expect(provablyGenerated(pkg, 'lib/src/c.freezed.dart'), isFalse);
        expect(
          provablyGenerated(pkg, 'test/feature/greeting_test.dart'),
          isTrue,
        );
        expect(provablyGenerated(pkg, 'test/feature/other_test.dart'), isFalse);
        expect(
          provablyGenerated(pkg, 'test/feature/bdd_test_main.dart'),
          isTrue,
        );
        expect(provablyGenerated(pkg, 'lib/src/l10n/g_l10n_de.dart'), isFalse);
        write(
          'l10n.gen.yaml',
          'arb-dir: lib/src/l10n\noutput-dir: lib/src/l10n\noutput-localization-file: g_l10n.dart\n'
              'template-arb-file: g_en.arb\n',
        );
        // Options alone prove nothing (Verifier D1): an ARB of the language does.
        expect(provablyGenerated(pkg, 'lib/src/l10n/g_l10n_de.dart'), isFalse);
        write('lib/src/l10n/g_de.arb', '{"@@locale": "de"}');
        expect(provablyGenerated(pkg, 'lib/src/l10n/g_l10n_de.dart'), isTrue);
        expect(provablyGenerated(pkg, 'lib/src/l10n/g_l10n_ext.dart'), isFalse);
      },
    );
  });

  group('review round: the BUILD file decides the BDD setup', () {
    late Directory root;
    setUp(() => root = _workspace());
    tearDown(() => root.deleteSync(recursive: true));
    String file(String rel) => p.join(root.path, 'pkg/greeting', rel);
    void build(String setup) => File(file('BUILD.bazel')).writeAsStringSync(
      'mc_bdd_tests(\n    name = "bdd_test",\n'
      '    features = glob(["test/feature/*.feature"]),\n$setup'
      // T-0094 OPT 3: the split library the generated suite imports.
      '    deps = ["//utility/mc_test_utils:session"],\n)\n',
    );

    test(
      'T-0086-AC1_setup_declared: an async setup anywhere under test/feature/',
      () async {
        File(file('test/feature/util/greeting_env.dart')).deleteSync();
        File(file('test/feature/fixtures/sets.dart'))
          ..parent.createSync(recursive: true)
          ..writeAsStringSync('Future<void> bddSetUpAll() async {}\n');
        build('    setup = "test/feature/fixtures/sets.dart",\n');
        expect((await _gen(root)).$1, 0);
        final main = File(file('test/feature/bdd_test_main.dart'))
            .readAsStringSync();
        expect(main, contains("import 'fixtures/sets.dart' as bdd_setup;"));
        expect(main, contains('setUpAll(bdd_setup.bddSetUpAll);'));
      },
    );

    test(
      'T-0086-AC1_setup_found: without a BUILD file, FutureOr<void> counts',
      () async {
        File(file('test/feature/util/greeting_env.dart')).writeAsStringSync(
          "import 'dart:async';\n\nFutureOr<void> bddSetUpAll() {}\n",
        );
        expect((await _gen(root)).$1, 0);
        expect(
          File(file('test/feature/bdd_test_main.dart')).readAsStringSync(),
          contains('setUpAll(bdd_setup.bddSetUpAll);'),
        );
      },
    );

    test('T-0086-AC1_setup_none: a BUILD without setup gets a main without setUpAll', () async {
      build('');
      expect((await _gen(root)).$1, 0);
      expect(
        File(file('test/feature/bdd_test_main.dart')).readAsStringSync(),
        isNot(contains('setUpAll')),
      );
    });

    test('T-0086-AC1_setup_mismatch: a declared setup without bddSetUpAll fails', () async {
      File(file('test/feature/util/other.dart'))
          .writeAsStringSync('void x() {}\n');
      build('    setup = "test/feature/util/other.dart",\n');
      final errors = _Sink();
      expect((await _gen(root, errors: errors)).$1, 1);
      expect(
        errors.text,
        contains(
          'defines no `void`, `Future<void>` or `FutureOr<void>` bddSetUpAll()',
        ),
      );
    });

    test('T-0086-AC1_setup_check: --check sees a main the BUILD file disagrees with', () async {
      build('    setup = "test/feature/util/greeting_env.dart",\n');
      expect((await _gen(root)).$1, 0);
      build('');
      final (code, out) = await _gen(root, check: true);
      expect(code, 1);
      expect(
        out,
        contains('STALE pkg/greeting/test/feature/bdd_test_main.dart'),
      );
    });
  });

  group('review round: the root resolution', () {
    test('T-0086-AC1_stale_root_config: a member pubspec newer than the resolution', () {
      final root = _workspace();
      addTearDown(() => root.deleteSync(recursive: true));
      expect(rootConfigStale(root.path, ['pkg/greeting']), isFalse);
      File(p.join(root.path, 'pkg/greeting/pubspec.yaml'))
          .setLastModifiedSync(DateTime.now().add(const Duration(hours: 2)));
      expect(rootConfigStale(root.path, ['pkg/greeting']), isTrue);
      File(p.join(root.path, '.dart_tool/package_config.json')).deleteSync();
      expect(rootConfigStale(root.path, const []), isTrue);
    });
  });

  group('suite main', () {
    test('matches the retired bdd_suite_main byte for byte', () {
      expect(
        suiteMain(
          label: '@@//feature/x:bdd_test_main',
          outDir: 'test/feature',
          tests: ['test/feature/b_test.dart', 'test/feature/a_test.dart'],
          setup: 'test/feature/util/x_env.dart',
        ),
        '// GENERATED CODE - DO NOT MODIFY BY HAND (bdd_suite_main @@//feature/x:bdd_test_main)\n'
        '// ignore_for_file: type=lint\n'
        "import 'package:flutter_test/flutter_test.dart';\n"
        "import 'util/x_env.dart' as bdd_setup;\n"
        "import 'a_test.dart' as t0;\n"
        "import 'b_test.dart' as t1;\n"
        '\n'
        'void main() {\n'
        '  setUpAll(bdd_setup.bddSetUpAll);\n'
        "  group('a', t0.main);\n"
        "  group('b', t1.main);\n"
        '}\n',
      );
    });
  });

  group('generated paths', () {
    test('every generator output and nothing hand-written', () {
      for (final g in [
        'lib/src/x.g.dart',
        'test/support/s.freezed.dart',
        'lib/src/di/di_initializer.config.dart',
        'lib/src/l10n/x_l10n.dart',
        'lib/src/l10n/x_l10n_de.dart',
        'test/feature/x_test.dart',
        'test/feature/bdd_test_main.dart',
      ]) {
        expect(isGenerated(g), isTrue, reason: g);
      }
      for (final h in [
        'lib/src/di/di_initializer.dart',
        'lib/src/l10n/x_en.arb',
        'test/feature/step/x_test.dart',
        'test/x_test.dart',
        'lib/src/config.dart',
      ]) {
        expect(isGenerated(h), isFalse, reason: h);
      }
    });
  });
}

class _Sink implements IOSink {
  final _b = StringBuffer();
  String get text => '$_b';
  @override
  void writeln([Object? o = '']) => _b.writeln(o);
  @override
  void write(Object? o) => _b.write(o);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

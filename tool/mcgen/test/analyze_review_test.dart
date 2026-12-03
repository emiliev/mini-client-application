// T-0080 review round: the gen-l10n stand-in's parameters, who a failed
// dependency generator is reported against, the lock, `--check --analyze`,
// the wording by severity, the generator stamp's dependencies, and an
// exemplar that is never analysed.

import 'dart:convert';
import 'dart:io';

import 'package:mcgen/mcgen.dart';
import 'package:mcgen/src/analyze/analyze.dart';
import 'package:mcgen/src/analyze/stubs.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/analyze_support.dart';
import 'support/support.dart';

String _stub(Map<String, Object?> arb) {
  final dir = Directory.systemTemp.createTempSync('mcgen-l10n-review');
  addTearDown(() => dir.deleteSync(recursive: true));
  File(p.join(dir.path, 'l10n.gen.yaml')).writeAsStringSync(
    'arb-dir: lib/l10n\ntemplate-arb-file: x_en.arb\n'
    'output-localization-file: x_l10n.dart\noutput-class: XL10n\n',
  );
  Directory(p.join(dir.path, 'lib/l10n')).createSync(recursive: true);
  File(p.join(dir.path, 'lib/l10n/x_en.arb'))
      .writeAsStringSync(jsonEncode(arb));
  return l10nStub(dir.path)!.$2;
}

void main() {
  group('T-0080-AC1 the gen-l10n stand-in follows gen-l10n', () {
    test('declared placeholders keep their declaration order, not the order '
        'of their first use', () {
      final text = _stub({
        'count': '{name} has {n} items',
        '@count': {
          'placeholders': {
            'n': {'type': 'int'},
            'name': {'type': 'String'},
          },
        },
      });
      expect(text, contains('String count(int n, String name);'));
    });

    test('a placeholder the message uses and @key does not declare is a '
        'parameter, typed Object, sorted by name after the declared ones', () {
      final text = _stub({
        'hi': 'Hi {who}',
        'two': '{zed} and {alpha}, {n}',
        '@two': {
          'placeholders': {
            'n': {'type': 'int'},
          },
        },
      });
      expect(text, contains('String hi(Object who);'));
      expect(text, contains('String two(int n, Object alpha, Object zed);'));
    });

    test('an undeclared plural is num and an undeclared select is String', () {
      final text = _stub({
        'items': '{count, plural, =0{none} other{{count} items}}',
        'who': '{gender, select, male{He} other{They}}',
      });
      expect(text, contains('String items(num count);'));
      expect(text, contains('String who(String gender);'));
    });
  });

  group('T-0080-AC1 a failed dependency generator', () {
    final module = AnalyzeRequest(
      module: 'zz_m',
      moduleDir: 'feature/zz_m',
      archetype: 'settings',
      specPath: 'feature/zz_m/mcgen.yaml',
      reportable: {'lib/a.dart'},
    );

    test('is reported against the dependency, once each, and the modules '
        'keep their own diagnostics', () {
      final issues = generatorIssues(
        {
          'dep:mc_paging': 'E freezed on lib/x.dart: boom',
          'dep:mc_l10n_core': 'E freezed on lib/y.dart: bang',
          'zz_m': 'E freezed on lib/src/flow/zz_m_flow_state.dart: bad',
        },
        [module],
      );
      expect(issues.map((i) => i.module), [
        'mc_paging',
        'mc_l10n_core',
        'zz_m',
      ]);
      expect(issues[0].code, 'dependency_generator_failed');
      expect(issues[0].message, contains('mc_paging'));
      expect(issues[1].message, contains('bang'));
      expect(issues[2].code, 'generator_failed');
      expect(issues[2].file, 'lib/src/flow/zz_m_flow_state.dart');
    });

    test('is not reported as the first module\'s failure', () {
      final issues = generatorIssues(
        {'dep:mc_paging': 'E freezed on lib/x.dart: boom'},
        [module],
      );
      expect(issues.single.module, 'mc_paging');
      expect(issues.where((i) => i.module == 'zz_m'), isEmpty);
    });
  });

  group('T-0080-AC1 the analysis lock', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('mcgen-lock'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('a lock whose owner is dead is taken over, not waited for', () {
      final dead = Process.runSync('true', const []).pid;
      final lock = File(p.join(dir.path, '.lock'))..writeAsStringSync('$dead');
      acquireAnalyzeLock(lock);
      expect(lock.readAsStringSync(), '$pid');
    });

    test('a lock whose owner lives is waited for, with a note, and taken '
        'when it is released', () async {
      final lock = File(p.join(dir.path, '.lock'))..writeAsStringSync('$pid');
      await Process.start('/bin/sh', [
        '-c',
        'sleep 0.5; rm "${lock.path}"',
      ]);
      final notes = <String>[];
      acquireAnalyzeLock(lock, onWait: notes.add);
      expect(notes, hasLength(1));
      expect(notes.single, contains('waiting for another analysis'));
      expect(lock.readAsStringSync(), '$pid');
    });

    test('an error that is not "exists" is rethrown, not retried forever', () {
      final lock = File(p.join(dir.path, 'missing', '.lock'));
      expect(
        () => acquireAnalyzeLock(lock),
        throwsA(isA<FileSystemException>()),
      );
    });
  });

  group('T-0080-AC2 gen --check and --analyze', () {
    test('are refused together, with a message', () {
      final root = tempRoot('check-analyze');
      addTearDown(() => root.deleteSync(recursive: true));
      final out = StringBuffer();
      final err = StringBuffer();
      final code = runMcgen(
        ['gen', '--root', root.path, '--check', '--analyze', 'x'],
        out: out,
        err: err,
        cwd: root.path,
      );
      expect(code, 64);
      expect(err.toString(), contains('--analyze cannot go with --check'));
    });
  });

  group('T-0080-AC1 the message follows the severity', () {
    AnalyzeIssue issue(String severity) => AnalyzeIssue(
      module: 'm',
      file: 'lib/a.dart',
      line: 1,
      column: 1,
      severity: severity,
      code: 'c',
      message: 'x',
    );

    test('an error is "does not compile"', () {
      expect(
        specNote('m/mcgen.yaml', [issue('ERROR'), issue('INFO')]),
        contains('does not compile'),
      );
    });

    test('infos and warnings say the lint gate fails on them, and not that '
        'the code does not compile', () {
      final note = specNote('m/mcgen.yaml', [issue('INFO'), issue('WARNING')]);
      expect(note, contains('--fatal-infos'));
      expect(note, isNot(contains('does not compile')));
    });
  });

  group('T-0080-AC3 the generator stamp reads the dependencies', () {
    test('a changed source of a package the module depends on changes the '
        'digest; a generated file of it does not', () {
      final root = tempRoot('digest');
      addTearDown(() => root.deleteSync(recursive: true));
      writeFile(root, 'utility/dep/pubspec.yaml', 'name: dep\n');
      writeFile(root, 'utility/dep/lib/dto.dart', 'class Dto {}\n');
      final config = {
        'dep': {
          'name': 'dep',
          'rootUri': Uri.directory(p.join(root.path, 'utility', 'dep'))
              .toString()
              .replaceFirst(RegExp(r'/$'), ''),
        },
      };
      final graph = <String, Map<String, Object?>>{
        'dep': {'name': 'dep', 'dependencies': <String>[]},
      };
      String digest() => depsDigest(root.path, 'm', ['dep'], config, graph);
      final before = digest();
      expect(digest(), before);
      writeFile(root, 'utility/dep/lib/dto.freezed.dart', '// generated\n');
      expect(digest(), before);
      writeFile(
        root,
        'utility/dep/lib/dto.dart',
        'class Dto { int id = 0; }\n',
      );
      expect(digest(), isNot(before));
    });
  });

  group('T-0080-AC2 an exemplar is never analysed', () {
    test('gen on an exemplar spec writes and does not run the analysis', () {
      final r = genInRepo(
        'zzexem',
        specOf(
          'zz_sc_plain',
          'zzexem',
          edit: (s) => s.replaceFirst(
            'ownership: mixed\n',
            'ownership: mixed\nexemplar: true\n',
          ),
        ),
      );
      expect(r.out, isNot(contains('analysed')), reason: '$r');
      expect(r.err, isNot(contains('the analyzer found')), reason: '$r');
    });
  });
}

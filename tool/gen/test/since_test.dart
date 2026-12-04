// T-0087-AC4 (P-139 a): `tool/gen.sh --check --since <ref>` checks the
// packages with a file changed since <ref> and every package that depends on
// them; a change to the generation itself checks everything. It is as strict
// as `--all` for what it covers, and leaves the rest alone.

import 'dart:convert';
import 'dart:io';

import 'package:mc_gen/src/gen.dart';
import 'package:mc_gen/src/since.dart';
import 'package:mc_gen/src/workspace.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// A git checkout with three BDD-only members: `b` depends on `a`, `c` on
/// nothing. Generated and committed; the packages in [staleInBase] are
/// committed with a stale generated test, as a missed regeneration would
/// leave them.
Future<Directory> _checkout({List<String> staleInBase = const []}) async {
  final root = Directory.systemTemp.createTempSync('mc-gen-since-');
  addTearDown(() => root.deleteSync(recursive: true));
  void write(String rel, String text) {
    File(p.join(root.path, rel))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(text);
  }

  write(
    'pubspec.yaml',
    'name: ws\nworkspace:\n  - pkg/a\n  - pkg/b\n  - pkg/c\n',
  );
  write(
    '.dart_tool/package_config.json',
    jsonEncode({'configVersion': 2, 'packages': <Object>[]}),
  );
  write('.dart_tool/package_graph.json', jsonEncode({'packages': <Object>[]}));
  write('.gitignore', '.dart_tool/\n');
  for (final (name, deps) in [
    ('a', ''),
    ('b', 'dependencies:\n  a: any\n'),
    ('c', ''),
  ]) {
    write(
      'pkg/$name/pubspec.yaml',
      'name: $name\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\n$deps',
    );
    write(
      'pkg/$name/test/feature/$name.feature',
      'Feature: $name\n  @T-0001-AC1\n  Scenario: Hello $name\n    Given the app is running\n',
    );
    write(
      'pkg/$name/test/feature/step/the_app_is_running.dart',
      "import 'package:flutter_test/flutter_test.dart';\n\n"
          'Future<void> theAppIsRunning(WidgetTester tester) async {}\n',
    );
    write(
      'pkg/$name/test/feature/util/${name}_env.dart',
      'void bddSetUpAll() {}\n',
    );
  }
  File(p.join(root.path, '.dart_tool/package_config.json'))
      .setLastModifiedSync(DateTime.now().add(const Duration(hours: 1)));
  expect(await _run(root, all: true), 0, reason: 'the first generation');
  for (final pkg in staleInBase) {
    _stale(root, pkg);
  }
  _git(root, ['init', '-q']);
  _git(root, ['add', '-A']);
  _git(root, [
    '-c',
    'user.name=t',
    '-c',
    'user.email=t@t',
    'commit',
    '-qm',
    'base',
  ]);
  return root;
}

void _git(Directory root, List<String> args) {
  final r = Process.runSync('git', ['-C', root.path, ...args]);
  if (r.exitCode != 0) fail('git $args: ${r.stderr}');
}

final _log = StringBuffer();

Future<int> _run(Directory root, {bool all = false, String? since}) {
  _log.clear();
  final sink = _Sink(_log);
  return runGen(
    GenOptions(
      root: root.path,
      dart: Platform.resolvedExecutable,
      flutter: 'flutter-is-not-needed',
      all: all,
      check: since != null || !all ? true : false,
      since: since,
    ),
    log: sink,
    errors: sink,
  );
}

Future<int> _runAllCheck(Directory root) {
  _log.clear();
  final sink = _Sink(_log);
  return runGen(
    GenOptions(
      root: root.path,
      dart: Platform.resolvedExecutable,
      flutter: 'flutter-is-not-needed',
      all: true,
      check: true,
    ),
    log: sink,
    errors: sink,
  );
}

/// Makes [pkg]'s generated BDD test stale (a byte the generator would not
/// write).
void _stale(Directory root, String pkg) {
  final f = File(p.join(root.path, 'pkg/$pkg/test/feature/${pkg}_test.dart'));
  expect(f.existsSync(), isTrue, reason: '$pkg has a generated test');
  f.writeAsStringSync('${f.readAsStringSync()}// stale\n');
}

void main() {
  group('selection', () {
    final all = [
      Package(name: 'a', dir: 'pkg/a', deps: {}, languageVersion: '3.13'),
      Package(name: 'b', dir: 'pkg/b', deps: {'a'}, languageVersion: '3.13'),
      Package(
        name: 'd',
        dir: 'pkg/d',
        deps: {},
        devDeps: {'b'},
        languageVersion: '3.13',
      ),
      Package(name: 'c', dir: 'pkg/c', deps: {}, languageVersion: '3.13'),
    ];
    String names(SinceSelection s) =>
        [for (final x in s.packages) x.name].join(',');

    test('T-0087-AC4_since_dependents: a changed package brings its dependents, through dev_dependencies too', () {
      expect(names(selectSince(all, ['pkg/a/lib/x.dart'])), 'a,b,d');
    });
    test(
      'T-0087-AC4_since_untouched: an untouched package is not selected',
      () {
        expect(names(selectSince(all, ['pkg/c/README.md'])), 'c');
        expect(names(selectSince(all, ['documents/x.md'])), '');
      },
    );
    test(
      'T-0087-AC4_since_tool: a change to the generation selects everything',
      () {
        for (final f in [
          'tool/gen/lib/src/gen.dart',
          'tool/gen.sh',
          'tool/build_runner_overlay/pubspec.yaml',
          'pubspec.lock',
          '.fvmrc',
        ]) {
          final s = selectSince(all, [f]);
          expect(names(s), 'a,b,d,c', reason: f);
          expect(s.fullBecause, f);
        }
      },
    );
  });

  group('end to end (BDD only)', () {
    test('T-0087-AC4_since_changed: a stale file in a changed package fails the check', () async {
      final root = await _checkout();
      _stale(root, 'a');
      expect(await _run(root, since: 'HEAD'), 1, reason: '$_log');
      expect('$_log', contains('pkg/a/test/feature/a_test.dart'));
    });

    test('T-0087-AC4_since_dependent: a stale file in a dependent of a changed package fails the check', () async {
      // b is committed stale and not touched since; a, which b depends on,
      // changes. b is checked because it depends on a.
      final root = await _checkout(staleInBase: ['b']);
      File(p.join(root.path, 'pkg/a/lib/a.dart'))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync('const int a = 1;\n');
      expect(await _run(root, since: 'HEAD'), 1, reason: '$_log');
      expect(
        '$_log',
        contains('1 changed package(s), 2 with their dependents, of 3'),
      );
      expect('$_log', contains('pkg/b/test/feature/b_test.dart'));
    });

    test('T-0087-AC4_since_untouched_e2e: a stale file in an untouched package is not checked; --all finds it', () async {
      final root = await _checkout(staleInBase: ['c']);
      File(p.join(root.path, 'pkg/a/lib/a.dart'))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync('const int a = 1;\n');
      expect(await _run(root, since: 'HEAD'), 0, reason: '$_log');
      expect(
        '$_log',
        contains('1 changed package(s), 2 with their dependents, of 3'),
      );
      expect(await _runAllCheck(root), 1, reason: '--all sees c: $_log');
      expect('$_log', contains('pkg/c/test/feature/c_test.dart'));
    });

    test(
      'T-0087-AC4_since_tool_e2e: a change to the generation checks everything',
      () async {
        final root = await _checkout(staleInBase: ['c']);
        File(p.join(root.path, 'tool/gen/lib/src/x.dart'))
          ..parent.createSync(recursive: true)
          ..writeAsStringSync('// a generator change\n');
        expect(await _run(root, since: 'HEAD'), 1, reason: '$_log');
        expect(
          '$_log',
          contains('tool/gen/lib/src/x.dart changed, checking all 3 packages'),
        );
        expect('$_log', contains('pkg/c/test/feature/c_test.dart'));
      },
    );

    test('T-0087-AC4_since_rename: a generator input moved between two packages checks both', () async {
      // c and a are unrelated: only the move connects them. git sees a
      // rename; without --no-renames it lists only the new path, and c, which
      // lost its feature and keeps its generated test, would not be checked.
      final root = await _checkout();
      _git(root, [
        'mv',
        'pkg/c/test/feature/c.feature',
        'pkg/a/test/feature/c.feature',
      ]);
      expect(
        changedSince(root.path, 'HEAD'),
        containsAll([
          'pkg/a/test/feature/c.feature',
          'pkg/c/test/feature/c.feature',
        ]),
      );
      expect(await _run(root, since: 'HEAD'), 1, reason: '$_log');
      expect(
        '$_log',
        contains('2 changed package(s), 3 with their dependents, of 3'),
      );
      expect('$_log', contains('pkg/c/'));
    });

    test('an unknown ref is a usage error', () async {
      final root = await _checkout();
      expect(await _run(root, since: 'no-such-ref'), 2);
    });
  });
}

class _Sink implements IOSink {
  _Sink(this.b);
  final StringBuffer b;

  @override
  void writeln([Object? o = '']) => b.writeln(o);
  @override
  void write(Object? o) => b.write(o);
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

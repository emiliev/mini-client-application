// T-0086 Verifier round: D1 (gen-l10n owns only what it writes), D2
// (--check names what a regeneration deletes), D3 (ordering over the whole
// workspace), and the write-run lock. The l10n tests run the pinned SDK's
// `flutter gen-l10n`.
@Timeout(Duration(minutes: 5))
library;

import 'dart:convert';
import 'dart:io';

import 'package:mc_gen/src/gen.dart';
import 'package:mc_gen/src/workspace.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// This Dart is `<flutter>/bin/cache/dart-sdk/bin/dart` (tool/gen.sh's).
final _flutter = p.join(
  p.dirname(
    p.dirname(p.dirname(p.dirname(p.dirname(Platform.resolvedExecutable)))),
  ),
  'bin',
  'flutter',
);

/// A one-member workspace with gen-l10n only: `store_home`, en, en_XA, de.
Directory _l10nWorkspace() {
  final root = Directory.systemTemp.createTempSync('mc-gen-l10n-');
  void write(String rel, String text) => File(p.join(root.path, rel))
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(text);
  write('pubspec.yaml', 'name: ws\nworkspace:\n  - pkg/store_home\n');
  write(
    '.dart_tool/package_graph.json',
    jsonEncode({'packages': <Object>[]}),
  );
  write(
    'pkg/store_home/pubspec.yaml',
    'name: store_home\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\n'
        'dependencies:\n  flutter:\n    sdk: flutter\n  flutter_localizations:\n'
        '    sdk: flutter\n  intl: any\nflutter:\n  generate: true\n',
  );
  write(
    'pkg/store_home/l10n.gen.yaml',
    'arb-dir: lib/src/l10n\ntemplate-arb-file: store_home_en.arb\n'
        'output-localization-file: store_home_l10n.dart\n'
        'output-class: StoreHomeL10n\noutput-dir: lib/src/l10n\n'
        'nullable-getter: false\n',
  );
  for (final (locale, text) in [
    ('en', 'Shop'),
    ('en_XA', '[Šĥóþ ~~]'),
    ('de', 'Laden'),
  ]) {
    write(
      'pkg/store_home/lib/src/l10n/store_home_$locale.arb',
      jsonEncode({'@@locale': locale, 'storeHomeTitle': text}),
    );
  }
  write(
    '.dart_tool/package_config.json',
    jsonEncode({'configVersion': 2, 'packages': <Object>[]}),
  );
  File(p.join(root.path, '.dart_tool/package_config.json'))
      .setLastModifiedSync(DateTime.now().add(const Duration(hours: 1)));
  return root;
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

Future<(int, String, String)> _run(
  Directory root, {
  bool check = false,
  bool all = false,
}) async {
  final out = _Sink();
  final err = _Sink();
  final code = await runGen(
    GenOptions(
      root: root.path,
      dart: Platform.resolvedExecutable,
      flutter: _flutter,
      packages: all ? const [] : const ['pkg/store_home'],
      all: all,
      check: check,
    ),
    log: out,
    errors: err,
  );
  return (code, out.text, err.text);
}

void main() {
  group('D1: gen-l10n owns only what it writes', () {
    late Directory root;
    setUp(() => root = _l10nWorkspace());
    tearDown(() => root.deleteSync(recursive: true));
    String file(String rel) => p.join(root.path, 'pkg/store_home', rel);

    test('T-0086-AC1_unowned_l10n_ownership: <stem>.dart and one file per ARB language', () {
      final o = l10nOwnership(p.join(root.path, 'pkg/store_home'))!;
      expect(o.outputs, {
        'lib/src/l10n/store_home_l10n.dart',
        'lib/src/l10n/store_home_l10n_de.dart',
        'lib/src/l10n/store_home_l10n_en.dart',
      });
    });

    test('T-0086-AC1_unowned_l10n_verifier_repro: a hand-written '
        'store_home_l10n_ext.dart is UNOWNED, never deleted, for the package '
        'and for --all', () async {
      expect((await _run(root)).$1, 0);
      const rel = 'lib/src/l10n/store_home_l10n_ext.dart';
      const hand = '// hand-written, keep me\nvoid verifierProbe() {}\n';
      File(file(rel)).writeAsStringSync(hand);
      for (final all in [false, true]) {
        for (final check in [true, false]) {
          final (code, out, err) = await _run(root, check: check, all: all);
          final mode = '${check ? '--check' : 'write'}${all ? ' --all' : ''}';
          expect(code, 1, reason: mode);
          expect(
            err,
            contains('UNOWNED pkg/store_home/$rel: looks generated'),
            reason: mode,
          );
          expect('$out$err', isNot(contains('ORPHAN')), reason: mode);
          expect('$out$err', isNot(contains('Run tool/gen.sh')), reason: mode);
          expect(File(file(rel)).readAsStringSync(), hand, reason: mode);
        }
      }
    });

    test('T-0086-AC1_unowned_l10n_orphan: the locale file of a removed ARB '
        'is still an orphan, named and then deleted', () async {
      expect((await _run(root)).$1, 0);
      const de = 'lib/src/l10n/store_home_l10n_de.dart';
      expect(File(file(de)).existsSync(), isTrue);
      File(file('lib/src/l10n/store_home_de.arb')).deleteSync();
      final (c, out, _) = await _run(root, check: true);
      expect(c, 1);
      expect(out, contains('ORPHAN pkg/store_home/$de'));
      expect(
        out,
        contains('That run deletes 1 file(s):\n  pkg/store_home/$de'),
      );
      final (w, wout, _) = await _run(root);
      expect(w, 0);
      expect(wout, contains('removed 1'));
      expect(File(file(de)).existsSync(), isFalse);
    });

    test('T-0086-AC1_unowned_l10n_lookalike: a hand-written '
        '<stem>_<two letters>.dart without gen-l10n\'s shape is UNOWNED', () async {
      expect((await _run(root)).$1, 0);
      const rel = 'lib/src/l10n/store_home_l10n_fr.dart';
      File(file(rel)).writeAsStringSync(
        "import 'store_home_l10n.dart';\n\nextension Fr on StoreHomeL10n {}\n",
      );
      final (code, _, err) = await _run(root);
      expect(code, 1);
      expect(err, contains('UNOWNED pkg/store_home/$rel'));
      expect(File(file(rel)).existsSync(), isTrue);
    });
  });

  group('D3: ordering over the whole workspace', () {
    Package pkg(String n, Set<String> deps, [Set<String> dev = const {}]) =>
        Package(
          name: n,
          dir: 'pkg/$n',
          deps: deps,
          devDeps: dev,
          languageVersion: '3.13',
        );

    test('T-0086-AC1_levels_chain: x -> y -> z with nothing to do in y '
        'still runs z before x', () {
      final x = pkg('x', {'y'});
      final y = pkg('y', {'z'});
      final z = pkg('z', {});
      final order = levels([x, y, z], [x, z]);
      expect(order.map((l) => l.map((p) => p.name).toList()).toList(), [
        ['z'],
        ['x'],
      ]);
    });

    test('T-0086-AC1_levels_dev: a dev_dependency orders too, and a dev '
        'cycle is broken deterministically', () {
      // a dev-depends on b; b depends on a (a test kit pattern): the dev
      // edge would close a cycle, so it is dropped; c dev-depends on b.
      final a = pkg('a', {}, {'b'});
      final b = pkg('b', {'a'});
      final c = pkg('c', {}, {'b'});
      final order = levels([c, b, a]);
      expect(order.map((l) => l.map((p) => p.name).toList()).toList(), [
        ['a'],
        ['b'],
        ['c'],
      ]);
    });
  });

  group('D2 and the lock', () {
    late Directory root;
    setUp(() => root = _l10nWorkspace());
    tearDown(() => root.deleteSync(recursive: true));

    test('T-0086-AC1_check_names_deletions: --check lists a header-marked '
        'file a regeneration deletes', () async {
      expect((await _run(root)).$1, 0);
      const rel = 'lib/src/helpers.g.dart';
      File(p.join(root.path, 'pkg/store_home', rel)).writeAsStringSync(
        '$generatedHeader\n// a stray copy\n',
      );
      final (code, out, _) = await _run(root, check: true);
      expect(code, 1);
      expect(
        out,
        contains('That run deletes 1 file(s):\n  pkg/store_home/$rel'),
      );
    });

    test('T-0086-AC1_lock_dead_owner: a lock left by a dead process is taken '
        'over and released', () async {
      final lock = File(p.join(root.path, '.dart_tool', 'mc_gen.lock'))
        ..writeAsStringSync('999999');
      expect((await _run(root)).$1, 0);
      expect(lock.existsSync(), isFalse);
    });
  });
}

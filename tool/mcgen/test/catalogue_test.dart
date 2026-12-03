// T-0087-AC1: tool/mcgen/catalogue.yaml is plan 01 section 6.4 as data, and
// agrees with the tree: every package the repo has is a catalogue row (at
// its `tree` path) or a listed extra, and every row that exists is where the
// catalogue says.

import 'dart:io';

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'support/support.dart';

/// The plan's rows: id -> the nine cells, as the Markdown has them.
Map<String, List<String>> planRows() {
  final text = File(
    p.join(repoRoot, 'documents', 'plan', '01-architecture-and-modules.md'),
  ).readAsStringSync();
  final start = text.indexOf('### 6.4 Catalogue');
  final end = text.indexOf('**Counts by layer:**', start);
  if (start < 0) throw StateError('plan 01 has no section 6.4');
  final rows = <String, List<String>>{};
  for (final line in text.substring(start, end).split('\n')) {
    if (!RegExp(r'^\| [UFAT]\d{2,3} ').hasMatch(line)) continue;
    final cells = line
        .substring(1, line.length - 1)
        .split('|')
        .map((c) => c.trim())
        .toList();
    if (cells.length != 9) throw StateError('not 9 cells: $line');
    rows[cells.first] = cells;
  }
  return rows;
}

int loc(String cell) => cell.endsWith('k')
    ? (double.parse(cell.substring(0, cell.length - 1)) * 1000).round()
    : int.parse(cell);

/// Every directory with a pubspec.yaml under the package roots.
Set<String> treePackages() {
  final out = <String>{};
  for (final top in [
    'app',
    'feature',
    'utility',
    'tool',
    'spike',
    'third_party',
  ]) {
    final dir = Directory(p.join(repoRoot, top));
    if (!dir.existsSync()) continue;
    for (final f in dir.listSync(recursive: true)) {
      if (f is! File || p.basename(f.path) != 'pubspec.yaml') continue;
      final rel = p.posix.joinAll(
        p.split(p.relative(p.dirname(f.path), from: repoRoot)),
      );
      if (rel
          .split('/')
          .any(
            (s) =>
                s.startsWith('.') ||
                const {'build', 'test', 'fixtures'}.contains(s),
          )) {
        continue;
      }
      // mcgen's test fixtures and bricks are not packages of the app.
      if (rel.startsWith('tool/mcgen/')) continue;
      out.add(rel);
    }
  }
  // A package inside another (the overlay's own injectable copy) is part of
  // the outer one.
  return {
    for (final d in out)
      if (!out.any((o) => o != d && d.startsWith('$o/'))) d,
  };
}

void main() {
  final catalogue = Catalogue.load(mcgenDir);
  final rows = planRows();

  group('T-0087-AC1 catalogue.yaml matches plan 01 section 6.4', () {
    test(
      'T-0087-AC1 it has every row of the table, in order, and no other',
      () {
        expect(rows.length, 172, reason: '169 modules and 3 tooling packages');
        expect([for (final m in catalogue.modules) m.id], rows.keys.toList());
      },
    );

    test('T-0087-AC1 every column equals the table cell', () {
      for (final m in catalogue.modules) {
        final c = rows[m.id]!;
        final arch = c[6].split('/');
        expect(m.path, c[1].replaceAll('`', ''), reason: '${m.id} path');
        expect(m.layer, c[2], reason: '${m.id} layer');
        expect(m.purpose, c[3], reason: '${m.id} purpose');
        expect(m.dependsOn, c[4], reason: '${m.id} depends on');
        expect(
          m.generators,
          c[5] == '—' ? isEmpty : c[5].split(' '),
          reason: '${m.id} generators',
        );
        expect(m.archetype, arch.first, reason: '${m.id} archetype');
        expect(
          m.size,
          arch.length > 1 ? arch[1] : null,
          reason: '${m.id} size',
        );
        expect(m.handLoc, loc(c[7]), reason: '${m.id} hand LOC');
        expect(m.testLoc, loc(c[8]), reason: '${m.id} test LOC');
      }
    });

    test('T-0087-AC1 the counts are the plan\'s: 100 features in 7 groups', () {
      final features = catalogue.modules.where((m) => m.isFeature).toList();
      expect(features, hasLength(100));
      expect(
        catalogue.modules.where((m) => m.layer.startsWith('utility')),
        hasLength(52),
      );
      expect(
        catalogue.modules.where((m) => m.layer == 'app-lib'),
        hasLength(8),
      );
      expect(catalogue.modules.where((m) => m.layer == 'app'), hasLength(9));
      // Plan 01 section 6.2's "Features" column.
      final byGroup = <String, int>{};
      for (final f in features) {
        byGroup[f.group!] = (byGroup[f.group!] ?? 0) + 1;
      }
      expect(byGroup, {
        'universe': 16,
        'publishing': 22,
        'chronicle': 11,
        'account': 19,
        'library': 8,
        'commerce': 13,
        'discovery': 11,
      });
      // Plan 01 section 6.1's "#" column.
      final byArch = <String, int>{};
      for (final f in features) {
        byArch[f.archetype] = (byArch[f.archetype] ?? 0) + 1;
      }
      expect(byArch, {
        'LD': 32,
        'SC': 21,
        'SR': 8,
        'FW': 14,
        'DB': 7,
        'ST': 8,
        'IX': 10,
      });
    });
  });

  group('T-0087-AC1 catalogue.yaml matches the tree', () {
    final tree = treePackages();
    final paths = {for (final m in catalogue.modules) m.treePath};
    final extras = {for (final e in catalogue.extras) e.path};

    test('T-0087-AC1 every package in the tree is a row or a listed extra', () {
      final unknown = tree.difference(paths).difference(extras);
      expect(unknown, isEmpty, reason: 'add them to catalogue.yaml');
    });

    test('T-0087-AC1 every extra exists and is not also a row', () {
      expect(extras.difference(tree), isEmpty);
      expect(extras.intersection(paths), isEmpty);
    });

    test(
      'T-0087-AC1 a renamed row exists at its tree path, never at the plan\'s',
      () {
        for (final m in catalogue.modules.where((m) => m.tree != null)) {
          expect(tree, contains(m.tree), reason: m.id);
          expect(tree, isNot(contains(m.path)), reason: m.id);
          expect(m.treeNote, isNotNull, reason: '${m.id} says why');
        }
      },
    );

    test('T-0087-AC1 every built feature is in its group\'s domain folder', () {
      for (final m in catalogue.modules.where((m) => m.isFeature)) {
        if (!tree.contains(m.treePath)) continue;
        final pubspec = loadYaml(
          File(p.join(repoRoot, m.treePath, 'pubspec.yaml')).readAsStringSync(),
        ) as YamlMap;
        expect(pubspec['name'], m.module, reason: m.id);
      }
    });

    test('T-0087-AC1 wiring groups agree with mcgen.yaml wire.domains', () {
      final config = loadYaml(
        File(p.join(mcgenDir, 'mcgen.yaml')).readAsStringSync(),
      ) as YamlMap;
      final domains = (config['wire'] as YamlMap)['domains'] as YamlMap;
      for (final e in catalogue.wiringGroups.entries) {
        expect(catalogue.groupOf(e.key), e.value, reason: e.key);
        if (e.key != e.value) {
          expect(domains[e.key], e.value, reason: 'wire.domains.${e.key}');
        }
      }
      for (final g in catalogue.groups.values) {
        for (final d in g) {
          expect(catalogue.wiringGroups, contains(d));
        }
      }
    });

    test(
      'T-0087-AC1 every resource names a fixture package of the catalogue',
      () {
        for (final r in catalogue.resources.values) {
          final m = catalogue.byModule(r.package);
          expect(m, isNotNull, reason: r.name);
          expect(
            m!.archetype,
            'UM',
            reason: '${r.name}: ${r.package} is a fixture domain',
          );
          expect(
            r.titles.toSet(),
            hasLength(r.titles.length),
            reason: '${r.name} titles are unique',
          );
        }
      },
    );
  });
}

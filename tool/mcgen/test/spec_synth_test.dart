// T-0087-AC2: `mcgen spec synth` is deterministic per seed, and its output
// lints clean for the six archetypes it synthesises in full (LD, SC, SR, FW,
// DB, ST); IX gets a spec skeleton that lints clean too, with its hand work
// listed. The examples a synthesised scenario asserts are written in the
// spec and served by the resource's generated fixture (plan 02 C8).

import 'dart:io';

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/fixtures/fixtures_gen.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'support/support.dart';

/// One catalogue feature per archetype (the part 1 proof's modules).
const byArchetype = {
  'LD': 'teams_list',
  'SC': 'teams_details',
  'SR': 'creators_search',
  'FW': 'help_contact',
  'DB': 'profile_overview',
  'ST': 'settings_privacy',
};

/// A temp root whose `utility/` is the repo's, so lint knows the packages.
Directory lintRoot(String tag) {
  final root = tempRoot('synth-$tag');
  addTearDown(() => root.deleteSync(recursive: true));
  Link(p.join(root.path, 'utility')).createSync(p.join(repoRoot, 'utility'));
  return root;
}

void main() {
  final catalogue = Catalogue.load(mcgenDir);
  CatalogueModule entry(String module) => catalogue.byModule(module)!;

  group('T-0087-AC2 spec synth is deterministic per seed', () {
    for (final e in byArchetype.entries) {
      test(
        'T-0087-AC2 ${e.key}: the same entry and seed give the same bytes',
        () {
          final a = synthesise(catalogue, entry(e.value), 42);
          final b = synthesise(catalogue, entry(e.value), 42);
          expect(b.text, a.text);
          expect(b.ownedFiles, a.ownedFiles);
        },
      );
    }

    test('T-0087-AC2 another seed varies the spec, not the module', () {
      final texts = {
        for (final seed in [1, 2, 3, 4, 5, 6, 7, 8])
          synthesise(catalogue, entry('teams_list'), seed).text,
      };
      expect(texts.length, greaterThan(1), reason: 'the seed is used');
      for (final t in texts) {
        final y = loadYaml(t) as YamlMap;
        expect(y['module'], 'teams_list');
        expect(y['archetype'], 'list_detail');
      }
    });

    test('T-0087-AC2 the CLI without --seed uses the module default seed, twice the same', () {
      final root = lintRoot('cli');
      String run() {
        final r = mcgen([
          'spec',
          'synth',
          '--root',
          root.path,
          '--force',
          'teams_list',
        ]);
        expect(r.code, 0, reason: '$r');
        return File(p.join(root.path, 'feature/teams/teams_list/mcgen.yaml'))
            .readAsStringSync();
      }

      final first = run();
      expect(run(), first);
      final cfg = loadYaml(
        File(p.join(mcgenDir, 'mcgen.yaml')).readAsStringSync(),
      ) as YamlMap;
      expect(
        first,
        synthesise(
          catalogue,
          entry('teams_list'),
          defaultSeed(cfg['global_seed'] as int, 'teams_list'),
        ).text,
      );
    });

    test('T-0087-AC2 an existing spec is never replaced without --force', () {
      final root = lintRoot('force');
      expect(
        mcgen(['spec', 'synth', '--root', root.path, 'teams_list']).code,
        0,
      );
      final again = mcgen(['spec', 'synth', '--root', root.path, 'teams_list']);
      expect(again.code, 1);
      expect(again.err, contains('pass --force'));
    });
  });

  group('T-0087-AC2 spec synth output lints clean', () {
    for (final e in byArchetype.entries) {
      test('T-0087-AC2 ${e.key}: ${e.value} lints clean', () {
        final root = lintRoot(e.key);
        final r = mcgen(['spec', 'synth', '--root', root.path, e.value]);
        expect(r.code, 0, reason: '$r');
        final lint = mcgen(['spec', 'lint', '--root', root.path, e.value]);
        expect(lint.code, 0, reason: '$lint');
        expect(lint.out, contains('0 error(s)'));
      });
    }

    test('T-0087-AC2 IX: a spec skeleton that lints clean, with its hand work listed', () {
      final root = lintRoot('IX');
      final r = mcgen([
        'spec',
        'synth',
        '--root',
        root.path,
        'characters_compare',
      ]);
      expect(r.code, 0, reason: '$r');
      expect(
        r.out,
        contains('needs hand work: the engine CharactersCompareEngine'),
      );
      final lint = mcgen([
        'spec',
        'lint',
        '--root',
        root.path,
        'characters_compare',
      ]);
      expect(lint.code, 0, reason: '$lint');
    });

    test('T-0087-AC2 DB: the owned first writes are written once, next to the spec', () {
      final root = lintRoot('DBowned');
      expect(
        mcgen(['spec', 'synth', '--root', root.path, 'profile_overview']).code,
        0,
      );
      final env = File(
        p.join(
          root.path,
          'feature/profile/profile_overview/test/feature/util/profile_overview_env.dart',
        ),
      );
      expect(env.existsSync(), isTrue);
      env.writeAsStringSync('// mine\n');
      expect(
        mcgen([
          'spec',
          'synth',
          '--root',
          root.path,
          '--force',
          'profile_overview',
        ]).code,
        0,
      );
      expect(
        env.readAsStringSync(),
        '// mine\n',
        reason: 'an owned file is never rewritten',
      );
    });

    test(
      'T-0087-AC2 --group synthesises every feature of the group not built yet',
      () {
        final root = lintRoot('group');
        final r = mcgen([
          'spec',
          'synth',
          '--root',
          root.path,
          '--group',
          'universe',
        ]);
        // Some universe features have no hints yet: they are reported, not guessed.
        for (final m in catalogue.modules.where((m) => m.group == 'universe')) {
          final spec = File(p.join(root.path, m.treePath, 'mcgen.yaml'));
          final built = File(p.join(root.path, m.treePath, 'pubspec.yaml'))
              .existsSync();
          if (spec.existsSync()) {
            expect(built, isFalse);
          } else {
            expect(r.err, contains(m.id), reason: '${m.module} is reported');
          }
        }
      },
    );
  });

  group('T-0087-AC2 the examples a spec asserts are in its fixture', () {
    for (final module in [
      'teams_list',
      'teams_details',
      'creators_search',
      'profile_overview',
    ]) {
      test(
        'T-0087-AC2 every quoted record title of $module is a record of its resource',
        () {
          final m = entry(module);
          final text = synthesise(catalogue, m, 7).text;
          final resources = m.synth!.resource != null
              ? [catalogue.resources[m.synth!.resource]!]
              : [
                  for (final s in m.synth!.sections)
                    catalogue.resources[s.resource]!,
                ];
          final titles = {for (final r in resources) ...r.titles};
          final firstWords = {for (final r in resources) ...r.words.first};
          final quoted = RegExp(r"\{'([^']+)'\}")
              .allMatches(text)
              .map((x) => x.group(1)!);
          final records = [
            for (final q in quoted)
              if (firstWords.any((w) => q.startsWith('$w '))) q,
          ];
          expect(records, isNotEmpty, reason: 'the scenarios name records');
          for (final r in records) {
            expect(
              titles,
              contains(r),
              reason: '"$r" is served by the fixture',
            );
          }
        },
      );
    }

    test('T-0087-AC2 a fixture serves each title the spec names, in its data table', () {
      final teams = catalogue.resources['teams']!;
      final spec = synthesise(catalogue, entry('teams_list'), 3).text;
      final first = RegExp(
        r'''I tap \{'Retry'\}"\s+- "Then I see \{'([^']+)'\}''',
      ).firstMatch(spec)!.group(1)!;
      expect(teams.titles.first, first, reason: 'Retry shows the first record');
      expect(FixtureNames(teams).records, 'teamRecords');
    });
  });
}

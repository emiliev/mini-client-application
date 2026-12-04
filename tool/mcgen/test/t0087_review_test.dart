// T-0087 review round: each finding of the part 1 review has a test here
// that failed on the code before the fix.

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:mcgen/mcgen.dart' show listTree, runMcgen;
import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/spec_synth/archetypes/db.dart' show dbPureFiles;
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/wire/app.dart'
    show appPubspecPath, appWiringsBzlPath, appWiringsPath;
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'support/support.dart';

final String _catalogueText = File(p.join(mcgenDir, 'catalogue.yaml'))
    .readAsStringSync();

/// The real catalogue with [from] replaced by [to] (each must occur).
Catalogue _edited(Map<String, String> edits) {
  var text = _catalogueText;
  edits.forEach((from, to) {
    expect(text, contains(from), reason: 'the catalogue has "$from"');
    text = text.replaceFirst(from, to);
  });
  return Catalogue.parse(text);
}

/// A temp root whose `utility/` is the repo's, so lint and gen know the
/// packages.
Directory _utilityRoot(String tag) {
  final root = tempRoot('rev-$tag');
  addTearDown(() => root.deleteSync(recursive: true));
  Link(p.join(root.path, 'utility')).createSync(p.join(repoRoot, 'utility'));
  return root;
}

void _copy(Directory root, String rel) {
  File(p.join(root.path, rel))
    ..parent.createSync(recursive: true)
    ..writeAsBytesSync(File(p.join(repoRoot, rel)).readAsBytesSync());
}

/// What `mcgen wire` reads (as route_spec_test's root): the root and app
/// pubspecs and lists, the wiring packages and the utility libraries.
Directory _wireRoot(String tag) {
  final root = tempRoot('rev-wire-$tag');
  addTearDown(() => root.deleteSync(recursive: true));
  for (final f in [
    'pubspec.yaml',
    appPubspecPath,
    appWiringsBzlPath,
    appWiringsPath,
  ]) {
    _copy(root, f);
  }
  for (final f in listTree(p.join(repoRoot, 'app/wiring'))) {
    if (f.startsWith('.dart_tool/') ||
        f.contains('/test/') ||
        f.endsWith('.g.dart'))
      continue;
    _copy(root, 'app/wiring/$f');
  }
  for (final d in Directory(p.join(repoRoot, 'utility')).listSync()) {
    if (d is! Directory) continue;
    for (final f in listTree(d.path)) {
      if (f == 'pubspec.yaml' || f.startsWith('lib/')) {
        _copy(root, p.join(p.relative(d.path, from: repoRoot), f));
      }
    }
  }
  return root;
}

/// Writes [module]'s synthesised spec (seed 7) into [root] at its tree path,
/// and removes a navigator skeleton the repo already has for it (copied with
/// the wiring packages), so wire writes it fresh.
void _synthInto(Directory root, String module, {Catalogue? catalogue}) {
  for (final d in Directory(p.join(root.path, 'app/wiring')).listSync()) {
    final impl = File(
      p.join(d.path, 'lib/src/navigators/${module}_navigator_impl.dart'),
    );
    if (impl.existsSync()) impl.deleteSync();
  }
  final c = catalogue ?? Catalogue.load(mcgenDir);
  final m = c.byModule(module)!;
  File(p.join(root.path, m.treePath, 'mcgen.yaml'))
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(synthesise(c, m, 7).text);
}

String _sha256(String text) => sha256.convert(utf8.encode(text)).toString();

Run _bash(List<String> args) {
  final r = Process.runSync('bash', args, workingDirectory: repoRoot);
  return Run(r.exitCode, '${r.stdout}', '${r.stderr}');
}

void main() {
  group('T-0087-AC1 catalogue list (review finding 1)', () {
    test('T-0087-AC1 catalogue list --group account --unbuilt lists a renamed row by its tree name, and not when it is built', () {
      final all = mcgen([
        'catalogue',
        'list',
        '--group',
        'account',
        '--root',
        repoRoot,
      ]);
      expect(all.code, 0, reason: '$all');
      expect(all.out, contains('auth_signin FW feature/auth/auth_signin\n'));
      expect(all.out, isNot(contains('auth_sign_in ')));
      final unbuilt = mcgen([
        'catalogue',
        'list',
        '--group',
        'account',
        '--unbuilt',
        '--root',
        repoRoot,
      ]);
      expect(unbuilt.out, isNot(contains('auth_signin')));
      expect(
        unbuilt.out,
        contains('auth_sign_up FW feature/auth/auth_sign_up\n'),
      );
    });

    test('T-0087-AC3 wave --plan --group account never plans auth_sign_in, which is built as auth_signin', () {
      final r = _bash([
        'tool/mcgen/tool/wave.sh',
        '--plan',
        '--group',
        'account',
      ]);
      expect(r.code, 0, reason: '$r');
      expect(r.out, isNot(contains('auth_sign_in')));
      expect(r.out, contains('auth_sign_up (FW)'));
    });
  });

  group('T-0087-AC3 the wave and interactive modules (review finding 2)', () {
    test('T-0087-AC3 wave --plan treats an IX module as hand work from its archetype', () {
      final r = _bash([
        'tool/mcgen/tool/wave.sh',
        '--plan',
        'characters_compare',
        'teams_list',
      ]);
      expect(r.code, 0, reason: '$r');
      expect(
        r.out,
        contains('characters_compare (IX): spec skeleton only; hand work'),
      );
      expect(r.out, contains('teams_list (LD): synth, gen'));
    });

    test('T-0087-AC4 wave --plan --group universe skips the interactive features and lists them', () {
      final r = _bash([
        'tool/mcgen/tool/wave.sh',
        '--plan',
        '--group',
        'universe',
      ]);
      expect(r.code, 0, reason: '$r');
      expect(r.out, contains('skipped, interactive'));
      for (final m in [
        'characters_relationships',
        'characters_gallery',
        'characters_compare',
        'locations_map',
      ]) {
        expect(r.out, contains(m));
        expect(r.out, isNot(contains('$m (IX)')), reason: '$m is not planned');
      }
    });

    test('T-0087-AC3 the wave reads the hand-work state from the archetype, not from a synth log', () {
      final text = File(p.join(repoRoot, 'tool/mcgen/tool/wave.sh'))
          .readAsStringSync();
      expect(text, contains(r'if [[ "$(get "$m" arch)" == IX ]]; then'));
      expect(
        text,
        isNot(
          contains(r'if grep -q "needs hand work" "$LOG/synth-$m.log"; then'),
        ),
      );
    });
  });

  group('T-0087-AC2 synth input checks (review findings 3, 4, 6)', () {
    for (final (item, library) in [
      ('order', 'package:injectable'),
      ('banner', 'package:flutter'),
    ]) {
      test(
        'T-0087-AC2 a resource whose entity is a name the generated files import ($item) is a SynthError (wave 5)',
        () {
          // store_catalog reads products; its entity becomes `${item}`'s.
          final c = _edited({
            '    item: product\n    items: products\n':
                '    item: $item\n    items: ${item}s\n',
          });
          expect(
            () => synthesise(c, c.byModule('store_catalog')!, 7),
            throwsA(
              isA<SynthError>().having(
                (e) => e.message,
                'message',
                allOf(contains('products'), contains(library)),
              ),
            ),
          );
        },
      );
    }

    test('T-0087-AC2 FW: a create example that is already a record title is a SynthError (wave 5)', () {
      // "A bold debut" is one of the reviews the words make; the backend
      // refuses it as a duplicate headline, so a submit could never end.
      final c = _edited({
        'example: A slow burn that pays off}': 'example: a BOLD debut}',
      });
      expect(
        () => synthesise(c, c.byModule('community_review_compose')!, 7),
        throwsA(
          isA<SynthError>().having(
            (e) => e.message,
            'message',
            allOf(contains('a BOLD debut'), contains('headline')),
          ),
        ),
      );
    });

    test('T-0087-AC2 every hinted catalogue module synthesises: no entity clash, no taken create example (wave 5)', () {
      final c = Catalogue.load(mcgenDir);
      for (final m in c.modules) {
        if (m.synth?.resource == null || !m.isFeature) continue;
        expect(
          () => synthesise(c, m, 7),
          returnsNormally,
          reason: '${m.module} (${m.synth!.resource})',
        );
      }
    });

    test('T-0087-AC2 SR: a one-letter first word is a SynthError, not a RangeError', () {
      final c = _edited({
        '[Ada, Adele, Adrian, Bram, Bruno, Clara, Cleo, Dario, Edda, Elio, Felix, Fern, Greta, Gus, Hana, Hugo]':
            '[A, B, C, D]',
      });
      expect(
        () => synthesise(c, c.byModule('creators_search')!, 7),
        throwsA(isA<SynthError>()),
      );
    });

    test('T-0087-AC2 SR: the query comes from a first word\'s first token and never holds a space', () {
      final c = _edited({
        '[Ada, Adele, Adrian, Bram, Bruno, Clara, Cleo, Dario, Edda, Elio, Felix, Fern, Greta, Gus, Hana, Hugo]':
            '[A bold, A grim, A wry, A quiet, Andrea, Anton, Anya]',
      });
      for (final seed in [1, 2, 3]) {
        final spec = loadYaml(
          synthesise(c, c.byModule('creators_search')!, seed).text,
        ) as YamlMap;
        final query =
            ((spec['options'] as YamlMap)['skeleton']
                as YamlMap)['example_query'];
        expect(query, 'an', reason: 'seed $seed');
      }
    });

    test(
      'T-0087-AC2 FW: synth.fields that leave out a create field are refused',
      () {
        final c = _edited({
          'fields: [subject, message]}': 'fields: [subject]}',
        });
        expect(
          () => synthesise(c, c.byModule('help_contact')!, 7),
          throwsA(
            isA<SynthError>().having(
              (e) => e.message,
              'message',
              contains('leaves out message'),
            ),
          ),
        );
      },
    );

    test('T-0087-AC2 LD: a resource with no image is a SynthError', () {
      // help_glossary's hint (wave 5) with tickets, which have no image.
      final c = _edited({
        '    synth: {resource: terms, title: {en: Glossary, de: Glossar}}\n':
            '    synth: {resource: tickets}\n',
      });
      expect(
        () => synthesise(c, c.byModule('help_glossary')!, 7),
        throwsA(
          isA<SynthError>().having(
            (e) => e.message,
            'message',
            contains('no image'),
          ),
        ),
      );
    });
  });

  group('T-0087-AC2 dashboard (review findings 8 and 10)', () {
    test('T-0087-AC2 DB: a two-word section is named by its wire name in the scenarios and the env (wave 2)', () {
      final c = Catalogue.load(mcgenDir);
      final r = synthesise(c, c.byModule('series_progress')!, 7);
      expect(r.text, contains("the {'continue_reading'} section is ready"));
      expect(r.text, isNot(contains("{'continueReading'}")));
      final env = r.ownedFiles['test/feature/util/series_progress_env.dart']!;
      expect(env, contains("'continue_reading'"));
      expect(env, isNot(contains("'continueReading'")));
    });

    test('T-0087-AC2 DB: the owned first writes of a module that sorts before mc_ import in order (wave 3)', () {
      final c = Catalogue.load(mcgenDir);
      final r = synthesise(c, c.byModule('library_collection_stats')!, 7);
      for (final e in r.ownedFiles.entries.where(
        (e) => e.key.endsWith('.dart'),
      )) {
        final uris = [
          for (final l in e.value.split('\n'))
            if (l.startsWith("import 'package:")) l.split("'")[1],
        ];
        expect(uris, [...uris]..sort(), reason: e.key);
      }
    });

    test('T-0087-AC2 DB: min_pure is the pure-file count less one', () {
      final c = Catalogue.load(mcgenDir);
      final spec = loadYaml(
        synthesise(c, c.byModule('profile_overview')!, 7).text,
      ) as YamlMap;
      final tests = (spec['options'] as YamlMap)['tests'] as YamlMap;
      expect(
        dbPureFiles(3),
        19,
        reason: 'profile_overview\'s architecture test lists 19',
      );
      expect(tests['min_pure'], '18');
    });

    test('T-0087-AC2 DB: a module whose name sorts before mc_ imports itself in directives_ordering order', () {
      final root = _utilityRoot('dbsort');
      final r = mcgen([
        'spec',
        'synth',
        '--root',
        root.path,
        'discovery_explore',
      ]);
      expect(r.code, 0, reason: '$r');
      final g = mcgen([
        'gen',
        '--no-analyze',
        '--root',
        root.path,
        'discovery_explore',
      ]);
      expect(g.code, 0, reason: '$g');
      const dir = 'feature/discovery/discovery_explore/lib/src';
      for (final f in [
        'di/di_initializer.dart',
        'presentation/bloc/discovery_explore_section_bloc.dart',
      ]) {
        final uris = [
          for (final l in readFile(root, '$dir/$f').split('\n'))
            if (l.startsWith("import 'package:")) l.split("'")[1],
        ];
        expect(
          uris,
          [...uris]..sort(),
          reason: '$f imports in code-unit order',
        );
        final own = uris.indexWhere(
          (u) => u.startsWith('package:discovery_explore/'),
        );
        final mc = uris.indexWhere((u) => u.startsWith('package:mc_'));
        expect(own, lessThan(mc), reason: '$f: the module sorts before mc_');
      }
    });
  });

  group('T-0087-AC2 settings (wave 4)', () {
    test('T-0087-AC2 ST: the skeleton of a module whose name sorts before mc_ imports itself in directives_ordering order', () {
      final root = _utilityRoot('stsort');
      final r = mcgen([
        'spec',
        'synth',
        '--root',
        root.path,
        'developer_menu',
      ]);
      expect(r.code, 0, reason: '$r');
      final g = mcgen([
        'gen',
        '--no-analyze',
        '--root',
        root.path,
        'developer_menu',
      ]);
      expect(g.code, 0, reason: '$g');
      const dir = 'feature/developer/developer_menu/lib/src/presentation';
      for (final f in [
        'bloc/developer_menu_bloc.dart',
        'page/developer_menu_page.dart',
      ]) {
        final uris = [
          for (final l in readFile(root, '$dir/$f').split('\n'))
            if (l.startsWith("import 'package:")) l.split("'")[1],
        ];
        expect(
          uris,
          [...uris]..sort(),
          reason: '$f imports in code-unit order',
        );
        final own = uris.indexWhere(
          (u) => u.startsWith('package:developer_menu/'),
        );
        final mc = uris.indexWhere((u) => u.startsWith('package:mc_'));
        expect(own, lessThan(mc), reason: '$f: the module sorts before mc_');
      }
    });
  });

  group('T-0087-AC2 spec synth writes the spec last (review finding 5)', () {
    test('T-0087-AC2 a formatter that cannot run leaves neither the spec nor owned files, and exits 1', () {
      final root = _utilityRoot('fmtfail');
      final out = StringBuffer();
      final err = StringBuffer();
      final code = runMcgen(
        ['spec', 'synth', '--root', root.path, 'profile_overview'],
        out: out,
        err: err,
        cwd: mcgenDir,
        dartExecutable: p.join(root.path, 'no-such-dart'),
      );
      expect(code, 1, reason: '$out$err');
      expect(err.toString(), contains('feature/profile/profile_overview'));
      expect(Directory(p.join(root.path, 'feature')).existsSync(), isFalse);
    });
  });

  group(
    'T-0087-AC2 fixtures remove what no resource renders (review finding 7)',
    () {
      test('T-0087-AC2 a generated file of a resource that is gone is reported by --check and deleted', () {
        final root = tempRoot('rev-orphan');
        addTearDown(() => root.deleteSync(recursive: true));
        for (final d in Directory(p.join(repoRoot, 'utility')).listSync()) {
          final name = p.basename(d.path);
          if (!name.startsWith('mc_fixtures_')) continue;
          for (final rel in listTree(d.path)) {
            if (!RegExp(r'\.(dart|md|json|yaml)$').hasMatch(rel)) continue;
            _copy(root, 'utility/$name/$rel');
          }
        }
        expect(mcgen(['fixtures', '--root', root.path]).code, 0);
        const orphan =
            'utility/mc_fixtures_characters/lib/src/generated/sidekicks.dart';
        writeFile(root, orphan, '// a resource the catalogue renamed\n');
        final check = mcgen(['fixtures', '--check', '--root', root.path]);
        expect(check.code, 1, reason: '$check');
        expect(
          check.out,
          contains('$orphan (no resource renders it): out of date'),
        );
        final fix = mcgen(['fixtures', '--root', root.path]);
        expect(fix.code, 0);
        expect(File(p.join(root.path, orphan)).existsSync(), isFalse);
        expect(mcgen(['fixtures', '--check', '--root', root.path]).code, 0);
      });
    },
  );

  group('T-0087-AC3 wire (review findings 9 and 11)', () {
    test('T-0087-AC3 a form/wizard flow in a hand-written group: its generated route test imports the routes through the barrel only', () {
      final root = _wireRoot('fw');
      _synthInto(root, 'help_contact');
      final w = mcgen(['wire', '--root', root.path]);
      expect(w.code, 0, reason: '$w');
      final test = readFile(
        root,
        'app/wiring/discovery_wiring/test/generated_routes_test.dart',
      );
      expect(
        test,
        contains("import 'package:discovery_wiring/discovery_wiring.dart';"),
      );
      expect(
        test,
        isNot(contains('src/routes/discovery_generated_routes.dart')),
      );
      expect(test, contains('GeneratedFlows.helpContact(router)'));
    });

    test('T-0087-AC3 a settings flow is a plain route the catalogue opens', () {
      final root = _wireRoot('st');
      _synthInto(root, 'settings_privacy');
      _synthInto(root, 'settings_accessibility');
      final w = mcgen(['wire', '--root', root.path]);
      expect(w.code, 0, reason: '$w');
      expect(w.err, isNot(contains('not wired')));
      final wirings = readFile(
        root,
        appWiringsPath,
      ).replaceAll(RegExp(r'\s+'), ' ');
      for (final m in ['settings_privacy', 'settings_accessibility']) {
        expect(
          wirings,
          contains("module: '$m', location: '/${m.replaceAll('_', '-')}'"),
        );
      }
      expect(wirings, isNot(contains('note:')));
      expect(mcgen(['wire', '--check', '--root', root.path]).code, 0);
    });

    test('T-0087-AC3 two unwired flows with one reason get notes the catalogue tells apart', () {
      final root = _wireRoot('ix');
      _synthInto(root, 'characters_compare');
      _synthInto(root, 'characters_gallery');
      final w = mcgen(['wire', '--root', root.path]);
      expect(w.code, 0, reason: '$w');
      final notes = [
        for (final m in RegExp(
          r"note: '([^']*)'",
        ).allMatches(readFile(root, appWiringsPath)))
          m.group(1)!,
      ];
      expect(notes, hasLength(2));
      expect(notes.toSet(), hasLength(2), reason: 'unique per module: $notes');
      expect(notes.first, startsWith('characters_compare is not wired: '));
    });
  });

  group('T-0087-AC4 generated navigators are working defaults (wave 2 review)', () {
    String impl(Directory root, String group, String module) => readFile(
      root,
      'app/wiring/${group}_wiring/lib/src/navigators/${module}_navigator_impl.dart',
    );

    test('T-0087-AC4 a list opens its domain\'s details module, and the details page signs in through the app', () {
      final root = _wireRoot('nav');
      for (final m in ['teams_list', 'teams_details', 'locations_list']) {
        _synthInto(root, m);
      }
      final w = mcgen(['wire', '--root', root.path]);
      expect(w.code, 0, reason: '$w');
      final list = impl(root, 'universe', 'teams_list');
      expect(
        list,
        contains(
          'routerRef.router.push(GeneratedLocations.teamsDetails(id.value))',
        ),
      );
      final details = impl(root, 'universe', 'teams_details');
      expect(details, contains('requestAppSignIn('));
      expect(details, contains('purpose: SignInPurpose.favourites,'));
      expect(details, contains('final SessionReader _session;'));
      // No details module over locations here: the placeholder, labelled.
      expect(
        impl(
          root,
          'universe',
          'locations_list',
        ).replaceAll(RegExp(r'\s+'), ' '),
        contains("AppLocations.placeholder(id.value, label: 'openLocation')"),
      );
      for (final m in ['teams_list', 'teams_details', 'locations_list']) {
        final text = impl(root, 'universe', m);
        expect(text, isNot(contains('UnimplementedError')), reason: m);
        expect(text, isNot(contains('map it here.')), reason: m);
      }
    });

    test('T-0087-AC4 an intent with no argument and no target opens the labelled placeholder', () {
      final root = _wireRoot('navrows');
      _synthInto(root, 'settings_privacy');
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      final text = impl(root, 'account', 'settings_privacy');
      expect(
        text.replaceAll(RegExp(r'\s+'), ' '),
        contains("AppLocations.placeholder(0, label: 'openConsent')"),
      );
    });

    test('T-0087-AC4 the group test calls every intent of every generated navigator', () {
      final root = _wireRoot('navtest');
      _synthInto(root, 'teams_list');
      _synthInto(root, 'teams_details');
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      final test = readFile(
        root,
        'app/wiring/universe_wiring/test/generated_routes_test.dart',
      );
      expect(
        test,
        contains(
          "T-0087-AC4 every intent of teams_list\\'s navigator pushes a route",
        ),
      );
      expect(test, contains('navigator.openTeam(const teams_list.TeamId(1));'));
      expect(
        test,
        contains('expect(at(), GeneratedLocations.teamsDetails(1));'),
      );
      expect(test, contains('unawaited(navigator.requestSignIn());'));
    });

    test('T-0087-AC4 a group whose generated navigators only open things imports no dart:async in its intent test (wave 3)', () {
      final root = _wireRoot('navasync');
      _synthInto(root, 'library_favourites');
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      final test = readFile(
        root,
        'app/wiring/library_wiring/test/generated_routes_test.dart',
      );
      expect(test, contains('T-0087-AC4 every intent of library_favourites'));
      expect(test, isNot(contains("import 'dart:async';")));
    });

    test('T-0087-AC4 wire --refresh-owned rewrites an unedited navigator skeleton and never an edited one', () {
      final root = _wireRoot('refresh');
      _synthInto(root, 'teams_list');
      _synthInto(root, 'locations_list');
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      const dir = 'app/wiring/universe_wiring/lib/src/navigators';
      // An old skeleton, as an earlier wire wrote it: rewrite it in place and
      // record its hash as the first write's.
      final markerPath = 'app/wiring/universe_wiring/.mcgen/wire.json';
      const old = '// an old skeleton\n';
      writeFile(root, '$dir/teams_list_navigator_impl.dart', old);
      final marker = readFile(root, markerPath);
      final teamsKey = 'lib/src/navigators/teams_list_navigator_impl.dart';
      final hash = RegExp('"${RegExp.escape(teamsKey)}": "([0-9a-f]+)"')
          .firstMatch(marker)!
          .group(1)!;
      final oldHash = _sha256(old);
      writeFile(root, markerPath, marker.replaceFirst(hash, oldHash));
      // An edited one: different from its recorded first write.
      writeFile(root, '$dir/locations_list_navigator_impl.dart', '// mine\n');
      final r = mcgen(['wire', '--refresh-owned', '--root', root.path]);
      expect(r.code, 0, reason: '$r');
      expect(
        readFile(
          root,
          '$dir/teams_list_navigator_impl.dart',
        ).replaceAll(RegExp(r'\s+'), ' '),
        contains("label: 'openTeam'"),
        reason: 'rewritten from today\'s skeleton',
      );
      expect(
        readFile(root, '$dir/locations_list_navigator_impl.dart'),
        '// mine\n',
      );
      expect(mcgen(['wire', '--check', '--root', root.path]).code, 0);
    });

    test('T-0087-AC4 a generated section-detail module catches a failing navigator in the favourite sign-in; the exemplars stay byte for byte', () {
      final root = _utilityRoot('guard');
      expect(
        mcgen(['spec', 'synth', '--root', root.path, 'teams_details']).code,
        0,
      );
      expect(
        mcgen([
          'gen',
          '--no-analyze',
          '--no-codegen',
          '--root',
          root.path,
          'teams_details',
        ]).code,
        0,
      );
      final bloc = readFile(
        root,
        'feature/teams/teams_details/lib/src/presentation/bloc/team_favourite_bloc.dart',
      );
      expect(bloc, contains('Future<bool> _signIn() async {'));
      expect(bloc, contains('addError(error, stackTrace);'));
      expect(bloc, contains('if (!await _signIn() || !_session.isSignedIn) {'));
      for (final m in ['comics_details', 'characters_details']) {
        final c = mcgen(['gen', '--check', '--root', repoRoot, m]);
        expect(c.code, 0, reason: '$m: $c');
      }
    });
  });
}

// `mcgen fixtures` (T-0087): the catalogue's resources become mocked domains
// in their fixture packages, the same bytes every run, never over a route a
// hand-written domain serves, and the hand-written files take them in once.

import 'dart:io';

import 'package:mcgen/mcgen.dart' show listTree;
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/support.dart';

/// A temp root with copies of the repo's fixture packages (their hand-written
/// files only: no generated folder), so the test writes nothing in the repo.
Directory fixtureRoot(String tag) {
  final root = tempRoot('fix-$tag');
  addTearDown(() => root.deleteSync(recursive: true));
  for (final d in Directory(p.join(repoRoot, 'utility')).listSync()) {
    final name = p.basename(d.path);
    if (!name.startsWith('mc_fixtures_')) continue;
    for (final rel in listTree(d.path)) {
      if (rel.startsWith('lib/src/generated/') ||
          rel == 'fixtures/generated_routes.json')
        continue;
      // Text only: the art is not what this test is about.
      if (!RegExp(r'\.(dart|md|json|yaml)$').hasMatch(rel)) continue;
      final out = File(p.join(root.path, 'utility', name, rel))
        ..parent.createSync(recursive: true);
      out.writeAsBytesSync(File(p.join(d.path, rel)).readAsBytesSync());
    }
  }
  return root;
}

String read(Directory root, String rel) =>
    File(p.join(root.path, rel)).readAsStringSync();

void main() {
  test('T-0087 fixtures: a second run writes nothing and --check is clean', () {
    final root = fixtureRoot('twice');
    final first = mcgen(['fixtures', '--root', root.path]);
    expect(first.code, 0, reason: '$first');
    final snap = snapshot(root.path);
    final second = mcgen(['fixtures', '--root', root.path]);
    expect(second.code, 0);
    expect(second.out, contains(', 0 written'));
    expect(snapshot(root.path), snap);
    expect(mcgen(['fixtures', '--check', '--root', root.path]).code, 0);
  });

  test('T-0087 fixtures: two roots get the same bytes', () {
    final a = fixtureRoot('a');
    final b = fixtureRoot('b');
    expect(mcgen(['fixtures', '--root', a.path]).code, 0);
    expect(mcgen(['fixtures', '--root', b.path]).code, 0);
    expect(snapshot(b.path), snapshot(a.path));
  });

  test('T-0087 fixtures: the hand-written files take the generated domains in', () {
    final root = fixtureRoot('adopt');
    expect(mcgen(['fixtures', '--root', root.path]).code, 0);
    const pkg = 'utility/mc_fixtures_characters';
    expect(
      read(root, '$pkg/lib/mc_fixtures_characters.dart'),
      contains(
        "export 'package:mc_fixtures_characters/src/generated/generated.dart';",
      ),
    );
    expect(
      read(root, '$pkg/lib/src/fixture_sets.dart'),
      contains('...charactersGeneratedFixtureSets,'),
    );
    final contract = read(root, '$pkg/CONTRACT.md');
    expect(contract, contains('`characters.teams`'));
    expect(contract, contains('`characters.teams_empty`'));
    expect(
      read(
        root,
        'utility/mc_fixtures_identity/lib/src/handlers/identity_handlers.dart',
      ),
      contains('...generatedFavouriteKinds,'),
    );
    final teams = read(root, '$pkg/lib/src/generated/teams.dart');
    expect(
      teams,
      contains("name: 'Amber Brigade'"),
      reason: 'the first title of the catalogue words',
    );
    expect(teams, contains("'GET /v1/teams/:id'"));
  });

  test('T-0087 fixtures: --check names a file a hand edit changed', () {
    final root = fixtureRoot('check');
    expect(mcgen(['fixtures', '--root', root.path]).code, 0);
    File(
      p.join(
        root.path,
        'utility/mc_fixtures_characters/lib/src/generated/teams.dart',
      ),
    ).writeAsStringSync('// edited\n');
    final r = mcgen(['fixtures', '--check', '--root', root.path]);
    expect(r.code, 1);
    expect(
      r.out,
      contains(
        'utility/mc_fixtures_characters/lib/src/generated/teams.dart: out of date',
      ),
    );
  });

  test('T-0087 fixtures: a resource never takes a route a hand-written domain serves', () {
    final root = fixtureRoot('collide');
    final routes = File(
      p.join(root.path, 'utility/mc_fixtures_platform/fixtures/routes.json'),
    );
    routes.writeAsStringSync(
      routes.readAsStringSync().replaceFirst(
        '"GET /v1/flags"',
        '"GET /v1/flags", "GET /v1/teams/:teamId"',
      ),
    );
    final r = mcgen(['fixtures', '--root', root.path]);
    expect(r.code, 1);
    expect(
      r.err,
      contains('GET /v1/teams/:id is already served by mc_fixtures_platform'),
    );
  });
}

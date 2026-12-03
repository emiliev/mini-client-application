// T-0079: route specs (`routes.yaml`, the ADR-0018 amendment). The 7 wiring
// groups the app had by hand are wire's now: their route libraries,
// RouteTargets, implementations, barrels, DI initializers and AppLocations
// regenerate byte for byte, with their prose carried over, and a generated
// flow of their domain joins them.

import 'dart:io';

import 'package:mcgen/src/core/roundtrip.dart' show listTree;
import 'package:mcgen/src/wire/app.dart';
import 'package:mcgen/src/wire/dart_carry.dart';
import 'package:mcgen/src/wire/flow_scope.dart';
import 'package:mcgen/src/wire/route_spec.dart';
import 'package:mcgen/src/wire/spec_groups.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/support.dart';

const _groups = [
  'account',
  'chronicle',
  'commerce',
  'discovery',
  'library',
  'publishing',
  'universe',
];

void _copy(Directory root, String rel) {
  File(p.join(root.path, rel))
    ..parent.createSync(recursive: true)
    ..writeAsBytesSync(File(p.join(repoRoot, rel)).readAsBytesSync());
}

void _copyTree(Directory root, String rel, {bool Function(String)? where}) {
  for (final f in listTree(p.join(repoRoot, rel))) {
    if (f.startsWith('.dart_tool/') || !(where?.call(f) ?? true)) continue;
    _copy(root, '$rel/$f');
  }
}

/// A temp root with what wire reads: the root and app pubspecs and lists,
/// every wiring package (sources, specs, markers), the utility packages'
/// pubspecs and libraries, and the given feature packages.
Directory _root(String tag, {List<String> features = const []}) {
  final root = tempRoot('T-0079-$tag');
  addTearDown(() => root.deleteSync(recursive: true));
  for (final f in [
    'pubspec.yaml',
    appPubspecPath,
    appWiringsBzlPath,
    appWiringsPath,
  ]) {
    _copy(root, f);
  }
  _copyTree(
    root,
    'app/wiring',
    where: (f) => !f.contains('/test/') && !f.endsWith('.g.dart'),
  );
  for (final d in Directory(p.join(repoRoot, 'utility')).listSync()) {
    if (d is! Directory) continue;
    _copyTree(
      root,
      p.relative(d.path, from: repoRoot),
      where: (f) => f == 'pubspec.yaml' || f.startsWith('lib/'),
    );
  }
  for (final f in features) {
    _copyTree(root, f);
  }
  return root;
}

String _read(Directory root, String rel) => readFile(root, rel);

/// The repo's generated (non-exemplar) feature packages of [domains].
List<String> _generatedFeatures(String a, [String? b, String? c]) => [
  for (final domain in [a, ?b, ?c])
    if (Directory(p.join(repoRoot, 'feature', domain)).existsSync())
      for (final d in Directory(p.join(repoRoot, 'feature', domain)).listSync())
        if (File(p.join(d.path, 'mcgen.yaml')).existsSync() &&
            !File(p.join(d.path, 'mcgen.yaml'))
                .readAsStringSync()
                .contains('exemplar: true'))
          p.relative(d.path, from: repoRoot),
]..sort();

void main() {
  group('T-0079-AC1 wire owns the 7 groups the app had by hand', () {
    test('T-0079-AC1 wire --check exits 0 on the repo: every group\'s route '
        'libraries, RouteTargets, impl, barrel, DI initializers and '
        'AppLocations are up to date', () {
      final r = mcgen(['wire', '--check'], cwd: repoRoot);
      expect(r.code, 0, reason: '$r');
      for (final g in _groups) {
        final dir = 'app/wiring/${g}_wiring';
        expect(File(p.join(repoRoot, dir, 'routes.yaml')).existsSync(), isTrue);
        for (final f in [
          'lib/src/routes/route_targets.dart',
          'lib/src/routes/route_targets_impl.dart',
          'lib/${g}_wiring.dart',
          'lib/src/di/${g}_wiring_di_initializer.dart',
          'lib/src/di/di_initializer.dart',
        ]) {
          expect(r.out, contains('$dir/$f: up to date'), reason: '$dir/$f');
        }
      }
      for (final lib in [
        'universe_wiring/lib/src/routes/characters_routes.dart',
        'account_wiring/lib/src/routes/auth_routes.dart',
        'account_wiring/lib/src/routes/settings_routes.dart',
        'library_wiring/lib/src/routes/reading_lists_routes.dart',
        'commerce_wiring/lib/src/routes/store_routes.dart',
        'chronicle_wiring/lib/src/routes/trivia_routes.dart',
        'publishing_wiring/lib/src/routes/comics_routes.dart',
        'publishing_wiring/lib/src/routes/creators_routes.dart',
        'discovery_wiring/lib/src/routes/search_routes.dart',
      ]) {
        expect(r.out, contains('app/wiring/$lib: up to date'), reason: lib);
      }
      expect(r.out, contains('$appLocationsPath: up to date'));
    });

    test('T-0079-AC1 a spec change reaches the route library, the targets and '
        'AppLocations; the prose stays', () {
      final root = _root('spec-change');
      const spec = 'app/wiring/publishing_wiring/routes.yaml';
      File(p.join(root.path, spec)).writeAsStringSync(
        _read(root, spec).replaceAll('/comics/:id', '/issues/:id'),
      );
      final c = mcgen(['wire', '--check', '--root', root.path]);
      expect(c.code, 1, reason: '$c');
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      final lib = _read(
        root,
        'app/wiring/publishing_wiring/lib/src/routes/comics_routes.dart',
      );
      expect(
        lib,
        contains("@TypedGoRoute<ComicDetailsRoute>(path: '/issues/:id'"),
      );
      expect(
        lib,
        contains('/// `/comics/:id`: one comic.'),
        reason: 'the doc is the file\'s prose, carried over as it was',
      );
      expect(
        _read(root, appLocationsPath),
        contains("static String comic(int id) => '/issues/\$id';"),
      );
    });

    test('T-0079-AC1 a hand edit to a route library is drift: --check names '
        'the file, wire restores the code and keeps an edited doc', () {
      final root = _root('hand-edit');
      const rel =
          'app/wiring/discovery_wiring/lib/src/routes/search_routes.dart';
      final f = File(p.join(root.path, rel));
      final before = f.readAsStringSync();
      f.writeAsStringSync(
        before
            .replaceFirst("name: 'discovery_search'", "name: 'search_by_hand'")
            .replaceFirst(
              '/// `/search`: the search,',
              '/// `/search`: my words; the search,',
            ),
      );
      final c = mcgen(['wire', '--check', '--root', root.path]);
      expect(c.code, 1, reason: '$c');
      expect(c.err, contains('$rel: out of date'));
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      final after = f.readAsStringSync();
      expect(after, contains("name: 'discovery_search'"));
      expect(after, contains('/// `/search`: my words; the search,'));
    });

    test('T-0079-AC1 a keep region (the sign-in route\'s build) keeps its body '
        'through a regeneration', () {
      final root = _root('keep');
      const rel = 'app/wiring/account_wiring/lib/src/routes/auth_routes.dart';
      final f = File(p.join(root.path, rel));
      f.writeAsStringSync(
        f.readAsStringSync().replaceFirst(
          '    final router = GoRouter.of(context);',
          '    final router = GoRouter.of(context); // kept',
        ),
      );
      expect(mcgen(['wire', '--root', root.path]).code, 0);
      expect(f.readAsStringSync(), contains('GoRouter.of(context); // kept'));
      expect(mcgen(['wire', '--check', '--root', root.path]).code, 0);
    });

    test('T-0079-AC1 AppLocations follows the specs: a route\'s location is '
        'written by its kind (constant, path, one query, several)', () {
      final al = File(p.join(repoRoot, appLocationsPath)).readAsStringSync();
      expect(al, contains("static const String store = '/store';"));
      expect(
        al,
        contains(
          "static String editReadingList(String id) =>\n      '/me/lists/\${Uri.encodeComponent(id)}/edit';",
        ),
      );
      expect(
        al,
        contains("queryParameters: query == null ? null : {'q': query},"),
      );
      expect(al, contains("if (reason != null) 'reason': reason.name,"));
      expect(al, contains("if (seed != null) 'seed': '\$seed',"));
    });

    test('T-0079-AC1 carryProse: a placeholder takes the doc above the same '
        'declaration, after annotations, else its default, else nothing', () {
      const existing = '''
// header
import 'x.dart';

/// A's doc.
@Anno(
  a: 1,
)
class A {}

class B {}
''';
      const generated = '''
import 'x.dart';

// «doc»
@Anno(
  a: 2,
)
class A {}

// «doc:B's default.»
class B {}

// «doc»
class C {}
''';
      expect(carryProse(generated, existing), '''
// header
import 'x.dart';

/// A's doc.
@Anno(
  a: 2,
)
class A {}

/// B's default.
class B {}

class C {}
''');
    });
  });

  group('T-0079-AC2 a generated flow joins a group the app had by hand', () {
    test('T-0079-AC2 a list-detail spec of the characters domain joins '
        'universe: its route library, targets member, impl field, DI '
        'registration, barrel routes, pubspec dep and drift test; removing it '
        'takes them away again', () {
      // The repo's generated universe flows come along (T-0087 wave 1), so
      // removing the probe returns the group to the repo's own state.
      final root = _root(
        'join',
        features: _generatedFeatures('characters', 'teams', 'locations'),
      );
      writeFile(
        root,
        'feature/characters/zz_universe_probe/mcgen.yaml',
        readFixture('zz_ld_probe/mcgen.yaml')
            .replaceAll('zz_ld_probe', 'zz_universe_probe')
            .replaceAll('ZzLdProbe', 'ZzUniverseProbe')
            .replaceAll('zzLdProbe', 'zzUniverseProbe'),
      );
      final w = mcgen(['wire', '--root', root.path]);
      expect(w.code, 0, reason: '$w');
      expect(w.err, isNot(contains('not wired')));
      const dir = 'app/wiring/universe_wiring';
      expect(
        _read(
          root,
          '$dir/lib/src/routes/universe_generated_routes.dart',
        ).replaceAll(RegExp(r'\s+'), ' '),
        contains(
          "@TypedGoRoute<ZzUniverseProbeRoute>( path: '/zz-universe-probe', name: 'zz_universe_probe', )",
        ),
      );
      // Its own targets (the group's RouteTargets and the tests that fake
      // it stay as they were), registered next to the group's.
      expect(
        _read(root, '$dir/lib/src/routes/universe_generated_targets.dart'),
        allOf(
          contains('abstract interface class UniverseGeneratedRouteTargets {'),
          contains('zz_universe_probe.ZzUniverseProbeFlow zzUniverseProbe();'),
          contains(
            'required zz_universe_probe.ZzUniverseProbeNavigator zzUniverseProbe,',
          ),
        ),
      );
      expect(
        _read(root, '$dir/lib/src/di/universe_wiring_di_initializer.dart'),
        allOf(
          contains(
            'getIt.registerLazySingleton<UniverseGeneratedRouteTargets>(',
          ),
          contains(
            'zzUniverseProbe: getIt<zz_universe_probe.ZzUniverseProbeNavigator>(),',
          ),
        ),
      );
      // The group's own routes are untouched; the app lists the generated
      // ones next to them.
      // (Next to the repo's generated universe routes, T-0087 wave 1.)
      expect(
        _read(
          root,
          '$dir/lib/universe_wiring.dart',
        ).replaceAll(RegExp(r'\s+'), ' '),
        matches(
          RegExp(
            r'universe_generated_routes\.dart\x27 show [^;]*\bZzUniverseProbeRoute, universeGeneratedRoutes;',
          ),
        ),
      );
      expect(
        _read(root, appWiringsPath),
        contains('  ...universeGeneratedRoutes,\n'),
      );
      expect(
        _read(root, '$dir/pubspec.yaml'),
        contains('  zz_universe_probe: any\n'),
      );
      expect(
        File(p.join(root.path, dir, 'test/generated_routes_test.dart'))
            .existsSync(),
        isTrue,
      );
      expect(
        File(
          p.join(
            root.path,
            dir,
            'lib/src/navigators/zz_universe_probe_navigator_impl.dart',
          ),
        ).existsSync(),
        isTrue,
      );
      expect(
        _read(root, appWiringsPath),
        contains(
          "CatalogueEntry(module: 'zz_universe_probe', location: '/zz-universe-probe')",
        ),
      );
      expect(mcgen(['wire', '--check', '--root', root.path]).code, 0);
      // buildgen gives universe's BUILD file the generated test; the routes
      // library is in the library's glob (its go_router part is committed,
      // ADR-0019), and buildgen agrees with itself on a second run.
      expect(mcgen(['buildgen', '--root', root.path]).code, 0);
      final build = _read(root, '$dir/BUILD.bazel');
      expect(build, contains('    srcs = glob(["lib/**/*.dart"]),\n'));
      expect(build, isNot(contains('dart_codegen')));
      expect(build, contains('name = "generated_routes_test",'));
      final again = mcgen(['buildgen', '--check', '--root', root.path]);
      expect(again.code, 0, reason: 'idempotent: $again');
      // The group's own files are untouched.
      for (final f in [
        'lib/src/routes/characters_routes.dart',
        'lib/src/routes/route_targets.dart',
        'lib/src/routes/route_targets_impl.dart',
      ]) {
        expect(
          _read(root, '$dir/$f'),
          File(p.join(repoRoot, dir, f)).readAsStringSync(),
          reason: f,
        );
      }

      Directory(p.join(root.path, 'feature/characters/zz_universe_probe'))
          .deleteSync(recursive: true);
      final gone = mcgen(['wire', '--root', root.path]);
      expect(gone.code, 0, reason: '$gone');
      expect(
        File(
          p.join(
            root.path,
            dir,
            'lib/src/routes/universe_generated_routes.dart',
          ),
        ).existsSync(),
        File(
          p.join(
            repoRoot,
            dir,
            'lib/src/routes/universe_generated_routes.dart',
          ),
        ).existsSync(),
        reason: 'the generated routes are there exactly when the repo has generated universe flows',
      );
      expect(
        _read(root, '$dir/pubspec.yaml'),
        isNot(contains('zz_universe_probe')),
      );
      for (final f in [
        'lib/src/routes/route_targets.dart',
        'lib/src/routes/route_targets_impl.dart',
        'lib/universe_wiring.dart',
        'lib/src/di/universe_wiring_di_initializer.dart',
      ]) {
        expect(
          _read(root, '$dir/$f'),
          File(p.join(repoRoot, dir, f)).readAsStringSync(),
          reason: '$f is back to the repo\'s',
        );
      }
    });
  });

  group('T-0079 review round', () {
    Map<String, String> snapshotOf(Directory root, String rel) => {
      for (final f in listTree(p.join(root.path, rel)))
        f: File(p.join(root.path, rel, f)).readAsStringSync(),
    };

    test('T-0079-AC1 a missing routes.yaml stops wire with a clear message, '
        'and nothing of the group is deleted or written', () {
      final root = _root('no-spec');
      const dir = 'app/wiring/discovery_wiring';
      File(p.join(root.path, dir, 'routes.yaml')).deleteSync();
      final before = snapshotOf(root, 'app');
      final workspace = _read(root, 'pubspec.yaml');
      for (final args in [
        ['wire'],
        ['wire', '--check'],
      ]) {
        final r = mcgen([...args, '--root', root.path]);
        expect(r.code, 1, reason: '$r');
        expect(r.err, contains('routes.yaml missing for the discovery group'));
        expect(r.err, contains('$dir/.mcgen/wire.json'));
      }
      expect(
        snapshotOf(root, 'app'),
        before,
        reason: 'nothing deleted or written',
      );
      expect(_read(root, 'pubspec.yaml'), workspace);
      expect(_read(root, 'pubspec.yaml'), contains('  - $dir\n'));
    });

    test('T-0079-AC1 a declared gateway nothing in the package registers '
        'stays a root import (from its own file); a registered class and a '
        'typedef\'d value do not', () {
      final root = _root('gateway');
      const f = 'feature/x/zz_gate';
      writeFile(root, '$f/pubspec.yaml', 'name: zz_gate\n');
      writeFile(root, '$f/lib/src/di/di_initializer.dart', '// init\n');
      writeFile(root, '$f/lib/src/flow/zz_gate_flow.dart', '// flow\n');
      writeFile(root, '$f/lib/src/domain/foo_gateway.dart', '''
/// Implemented by the app's wiring, not by this package.
abstract interface class FooGateway {}

typedef FooClock = DateTime Function();
''');
      writeFile(root, '$f/lib/src/domain/foo_repo.dart', '''
import 'package:zz_gate/src/domain/foo_gateway.dart';

@injectable
class FooRepo {
  const FooRepo(this._gateway, this._clock);

  final FooGateway _gateway;
  final FooClock _clock;
}

@injectable
class FooBloc {
  FooBloc(FooRepo repo);
}
''');
      final imports = rootImports('zz_gate', p.join(root.path, f), root.path);
      expect([for (final i in imports) i.type], ['FooGateway']);
      expect(imports.single.uri, 'package:zz_gate/src/domain/foo_gateway.dart');
    });

    test('T-0079-AC1 a child route\'s location takes its ancestors\' path '
        'parameters; a segment no parameter names is a clear error', () {
      RouteNode tree({required bool parentParams}) => RouteNode(
        cls: 'BookRoute',
        path: '/books/:id',
        name: 'book',
        call: 'book(id)',
        params: parentParams ? [RouteParam('id', 'int')] : const [],
        children: [
          RouteNode(
            cls: 'BookReviewsRoute',
            path: 'reviews',
            name: 'book_reviews',
            call: 'bookReviews(id)',
            location: RouteLocation('bookReviews', const []),
          ),
        ],
      );
      GroupRouteSpec spec(RouteNode r) => GroupRouteSpec(
        file: 'app/wiring/zz_wiring/routes.yaml',
        group: 'zz',
        flows: const [],
        fields: const [],
        targets: const [],
        libraries: [
          RouteLibrary('books_routes', [r]),
        ],
      );
      final out = appLocations(
        [spec(tree(parentParams: true))],
        imports: const [],
        before: const [],
        after: const [],
      );
      expect(
        out,
        contains("static String bookReviews(int id) => '/books/\$id/reviews';"),
      );
      expect(
        () => appLocations(
          [spec(tree(parentParams: false))],
          imports: const [],
          before: const [],
          after: const [],
        ),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            allOf(
              contains('app/wiring/zz_wiring/routes.yaml: BookReviewsRoute'),
              contains(
                'no parameter names the path segment ":id" of /books/:id/reviews',
              ),
            ),
          ),
        ),
      );
    });
  });
}

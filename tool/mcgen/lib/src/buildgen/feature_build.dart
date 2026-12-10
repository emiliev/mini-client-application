// The canonical BUILD.bazel of a feature package (T-0074, ADR-0018): every
// statement follows from the package's files. Generated code is committed and
// compiled as ordinary sources (ADR-0019, T-0086): the library globs `lib/`,
// the BDD suite builds over the committed tests, and no rule runs a
// generator. Every dep list is the packages the files of that target import,
// plus the runtimes generated code uses without an import in the source.

import 'dart:io';

import 'package:mcgen/src/buildgen/dart_scan.dart';
import 'package:mcgen/src/buildgen/merge.dart';
import 'package:mcgen/src/buildgen/starlark.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// The pure (Flutter-free) source globs a feature may have, in BUILD order.
/// Each is used when the package has a file it matches.
const _pureCandidates = [
  'lib/src/di/di_module.dart',
  'lib/src/di/flow_scope.dart',
  'lib/src/domain/**/*.dart',
  'lib/src/flags/**/*.dart',
  // lib/src/flow/<x>_flow_state.dart goes here (one file, by name).
  'lib/src/navigator/**/*.dart',
  'lib/src/presentation/bloc/**/*.dart',
  'lib/src/presentation/form/**/*.dart',
];

/// What a test target of the bdd/flow-scope family gets without importing it
/// in the step files: the BDD macro adds them itself. Since T-0094 OPT 3 the
/// step library and the test utilities are not among them: the suite depends
/// on the steps and utilities its files import.
const _bddOwn = {'flutter', 'flutter_test'};

bool _matches(String glob, String path) {
  if (glob.endsWith('/**/*.dart')) {
    return path.startsWith(
          glob.substring(0, glob.length - '**/*.dart'.length),
        ) &&
        path.endsWith('.dart');
  }
  return glob == path;
}

/// One test target besides the BDD suite.
class _Test {
  _Test(this.name, this.file, {required this.shared, required this.dart});

  final String name;
  final DartFile file;

  /// Builds over the test env (`test/feature/util/*.dart`) and `_TEST_DEPS`.
  final bool shared;

  /// A pure-Dart test (`package:test`), not a Flutter one.
  final bool dart;
}

/// What buildgen reads from a feature package.
class FeaturePackage {
  FeaturePackage._(this.name, this.dir, this.files, this.l10n);

  /// Reads the package at [dir] (absolute), named [name].
  factory FeaturePackage.read(String name, String dir) {
    final files = [...dartFiles(dir, 'lib'), ...dartFiles(dir, 'test')];
    final l10nFile = File(p.join(dir, 'l10n.gen.yaml'));
    final arbs = Directory(p.join(dir, 'lib/src/l10n'));
    Map<String, String>? l10n;
    if (l10nFile.existsSync() &&
        arbs.existsSync() &&
        arbs.listSync().any((e) => e.path.endsWith('.arb'))) {
      final y = loadYaml(l10nFile.readAsStringSync()) as YamlMap;
      l10n = {for (final e in y.entries) '${e.key}': '${e.value}'};
    }
    return FeaturePackage._(name, dir, files, l10n);
  }

  final String name;
  final String dir;
  final List<DartFile> files;

  /// l10n.gen.yaml's settings, when the package has ARBs.
  final Map<String, String>? l10n;

  Iterable<DartFile> get lib => files.where((f) => f.path.startsWith('lib/'));
  Iterable<DartFile> get test => files.where((f) => f.path.startsWith('test/'));

  /// The committed BDD tests `tool/gen.sh` writes (`test/feature/*_test.dart`,
  /// ADR-0019). Not hand-written, so not in [files]; read for the shared
  /// steps they import, which the suite depends on (T-0094 OPT 3).
  late final List<DartFile> bddTests = () {
    final d = Directory(p.join(dir, 'test/feature'));
    if (!d.existsSync()) return const <DartFile>[];
    return [
      for (final e in d.listSync()..sort((a, b) => a.path.compareTo(b.path)))
        if (e is File && e.path.endsWith('_test.dart'))
          DartFile(
            'test/feature/${p.basename(e.path)}',
            e.readAsStringSync(),
          ),
    ];
  }();

  DartFile? file(String path) {
    for (final f in files) {
      if (f.path == path) return f;
    }
    return null;
  }

  late final String? flowState = () {
    for (final f in lib) {
      if (RegExp(r'^lib/src/flow/[^/]+_flow_state\.dart$').hasMatch(f.path)) {
        return f.path;
      }
    }
    return null;
  }();

  late final List<String> pureGlobs = () {
    final out = <String>[];
    for (final g in _pureCandidates) {
      if (g == 'lib/src/navigator/**/*.dart' && flowState != null) {
        out.add(flowState!);
      }
      if (lib.any((f) => _matches(g, f.path))) out.add(g);
    }
    return out;
  }();

  late final List<DartFile> pure = [
    for (final f in lib)
      if (pureGlobs.any((g) => _matches(g, f.path))) f,
  ];

  late final List<DartFile> freezed = [
    for (final f in lib)
      if (f.hasFreezed) f,
  ];

  /// The json DTO file: a model with a `.g.dart` part.
  late final DartFile? dto = () {
    final dtos = [
      for (final f in lib)
        if (f.hasG && !f.isRetrofit) f,
    ];
    if (dtos.length > 1) {
      throw StateError(
        '$name: buildgen supports one json DTO file per feature, found '
        '${dtos.map((f) => f.path).join(', ')}',
      );
    }
    return dtos.isEmpty ? null : dtos.single;
  }();

  late final DartFile? api = () {
    final apis = [
      for (final f in lib)
        if (f.isRetrofit) f,
    ];
    if (apis.length > 1) {
      throw StateError('$name: buildgen supports one retrofit API per feature');
    }
    return apis.isEmpty ? null : apis.single;
  }();

  late final List<String> injectable = [
    for (final f in lib)
      if (f.isInjectable) f.path,
  ];

  bool get hasDi => file('lib/src/di/di_initializer.dart') != null;

  List<String> get features {
    final d = Directory(p.join(dir, 'test/feature'));
    if (!d.existsSync()) return const [];
    return [
      for (final e in d.listSync())
        if (e is File && e.path.endsWith('.feature')) p.basename(e.path),
    ]..sort();
  }

  late final List<DartFile> util = [
    for (final f in test)
      if (RegExp(r'^test/feature/util/[^/]+\.dart$').hasMatch(f.path)) f,
  ];

  late final List<DartFile> steps = [
    for (final f in test)
      if (f.path.startsWith('test/feature/step/')) f,
  ];

  /// The env BDD runs once (`void`, `Future<void>` or `FutureOr<void>` `bddSetUpAll()`, as tool/gen.sh accepts), if any.
  String? get env {
    for (final f in util) {
      if (f.path == 'test/feature/util/${name}_env.dart' ||
          RegExp(r'\b(void|Future<void>|FutureOr<void>)\s+bddSetUpAll\s*\(')
              .hasMatch(f.text)) {
        return f.path;
      }
    }
    return null;
  }

  DartFile? get contract {
    final c = [
      for (final f in test)
        if (RegExp(r'^test/contract/[^/]+_contract_test\.dart$')
            .hasMatch(f.path))
          f,
    ];
    return c.length == 1 ? c.single : null;
  }

  DartFile? get golden {
    final g = [
      for (final f in test)
        if (RegExp(r'^test/golden/[^/]+_golden_test\.dart$').hasMatch(f.path))
          f,
    ];
    return g.length == 1 ? g.single : null;
  }
}

/// Writes [pkg]'s canonical BUILD file, merged with [existing] (ADR-0018).
/// [label] maps a package name to its Bazel label.
String featureBuild(
  FeaturePackage pkg,
  BuildFile? existing, {
  required String Function(String package) label,
  required String header,
}) {
  final w = BuildWriter(existing);
  final name = pkg.name;
  List<String> labels(Iterable<String> packages) => [
    for (final x in packages.toSet())
      if (x != name) label(x),
  ];
  Set<String> packagesOf(Iterable<DartFile> files) => {
    for (final f in files) ...f.packages,
  };

  // --- loads, package, constants ---------------------------------------------
  w.add(
    'load:@rules_dart//dart:defs.bzl',
    // dart_library: for a hand region's own pure libraries (trivia's engine).
    'load("@rules_dart//dart:defs.bzl", "dart_library", "dart_test")\n',
    lead: header,
  );
  final flutterSyms = ['flutter_library', 'flutter_test'];
  w.add(
    'load:@rules_flutter//flutter:defs.bzl',
    'load("@rules_flutter//flutter:defs.bzl", ${flutterSyms.map((s) => '"$s"').join(', ')})\n',
    lead: '',
  );
  final features = pkg.features;
  w.add(
    'load://tool/bazel:defs.bzl',
    'load("//tool/bazel:defs.bzl", "MC_GENERATED_DART"${features.isEmpty ? '' : ', "mc_bdd_tests"'})\n',
    lead: '',
  );
  w.add(
    'package',
    'package(default_visibility = ["//visibility:private"])\n',
  );
  w.add('var:_PKG', '_PKG = "$name"\n');
  w.add('var:_LANG', '_LANG = "3.13"  # the pubspec floor (F-0011)\n');

  // --- the Flutter-free lane -------------------------------------------------
  final pureDeps = w.kept('var:_PURE_DEPS', '_PURE_DEPS', {
    ...labels(packagesOf(pkg.pure)),
    // injectable's output uses get_it; json_serializable's json_annotation.
    if (pkg.hasDi) label('get_it'),
    if (pkg.dto != null) label('json_annotation'),
  });
  w.add(
    'var:_PURE_DEPS',
    w.listVar('_PURE_DEPS', pureDeps, keptOf: 'var:_PURE_DEPS'),
    lead: '\n# Pure-Dart deps of the Flutter-free files and their generated parts.\n',
  );
  w.add(
    'var:_PURE_SRCS',
    '_PURE_SRCS = glob(\n'
        '    [\n'
        '${[for (final g in pkg.pureGlobs) '        "$g",\n'].join()}'
        '    ],\n'
        '    exclude = MC_GENERATED_DART,\n'
        ')\n',
    lead:
        '\n# The Flutter-free hand-written files: domain, navigator, flow state, blocs and\n'
        '# the root-import list. Pages, widgets, the flow widget and l10n are Flutter.\n',
  );
  final l10n = pkg.l10n;
  if (l10n != null) {
    w.add(
      'rule:arbs',
      'filegroup(\n'
          '    name = "arbs",\n'
          '    srcs = glob(["lib/src/l10n/*.arb"]),\n'
          '    visibility = ["//tool/l10n_check:__pkg__"],\n'
          ')\n',
      lead:
          '\n# lib/src/l10n/*_l10n*.dart is gen-l10n output, committed (tool/gen.sh with\n'
          '# l10n.gen.yaml, ADR-0019).\n',
    );
  }

  // --- the package library ---------------------------------------------------
  final pureSet = pureDeps.toSet();
  final flutterDeps = w.kept('var:_FLUTTER_DEPS', '_FLUTTER_DEPS', {
    ...labels(packagesOf(pkg.lib)).where((l) => !pureSet.contains(l)),
    // gen-l10n's output uses these without the sources naming them.
    if (l10n != null) ...[label('flutter_localizations'), label('intl')],
  });
  w.add(
    'var:_FLUTTER_DEPS',
    w.listVar('_FLUTTER_DEPS', flutterDeps, keptOf: 'var:_FLUTTER_DEPS'),
    lead: '\n# --- the package library ${'-' * 52}\n',
  );
  w.add(
    'rule:$name',
    'flutter_library(\n'
        '    name = "$name",\n'
        '    srcs = glob(["lib/**/*.dart"]),\n'
        // The asset tool walks the pubspec graph through each library's own
        // pubspec (rules_flutter >= 0.31, T-0091, plan 06 delta 23).
        '    data = ["pubspec.yaml"],\n'
        '    language_version = _LANG,\n'
        '    package_name = _PKG,\n'
        '${l10n == null ? '' : '    # The committed gen-l10n output is unformatted (F-0023, F-0086);\n'
                  '    # tool/checks/lib/format_gate.sh checks the hand-written files.\n'
                  '    tags = ["no-dart-format"],\n'}'
        '    visibility = ["//visibility:public"],\n'
        '    deps = _PURE_DEPS + _FLUTTER_DEPS,\n'
        ')\n',
  );

  // --- tests -----------------------------------------------------------------
  // Every test file with a `main` besides the fixed ones is a target of its
  // own. A test keeps the name the BUILD file gave it; one the hand region
  // defines is the hand region's (buildgen then skips it).
  final special = {
    'test/flow_scope_test.dart',
    'test/architecture/architecture_test.dart',
    ?pkg.contract?.path,
    ?pkg.golden?.path,
  };
  final oldTestNames = <String, String>{
    for (final s in [
      ...?existing?.statements,
      ...?existing?.handStatements,
    ])
      if (s.key.startsWith('rule:'))
        if (s.attr('main') case final main?) main: s.key.substring(5),
  };
  final candidates = <DartFile>[
    for (final f in pkg.test)
      if (!special.contains(f.path) &&
          f.path.endsWith('_test.dart') &&
          !f.path.startsWith('test/feature/') &&
          RegExp(r'^void main\(', multiLine: true).hasMatch(f.text))
        f,
  ];
  String shortName(DartFile f) {
    final stem = p.posix.basenameWithoutExtension(f.path);
    return stem.startsWith('${name}_') ? stem.substring(name.length + 1) : stem;
  }

  // Two files with the same name in different directories (or a name the
  // fixed targets use) get their directories in the name:
  // test/unit/foo_test.dart -> unit_foo_test.
  final reserved = {
    name,
    'bdd_test',
    'contract_test',
    'flow_scope_test',
    'golden_test',
    'architecture_test',
    '_pure_srcs_list',
    ...oldTestNames.values,
  };
  final counts = <String, int>{};
  for (final f in candidates) {
    if (oldTestNames[f.path] == null) {
      counts[shortName(f)] = (counts[shortName(f)] ?? 0) + 1;
    }
  }
  final names = <String, String>{};
  for (final f in candidates) {
    final carried = oldTestNames[f.path];
    if (carried != null) {
      names[f.path] = carried;
      continue;
    }
    final short = shortName(f);
    names[f.path] = counts[short]! > 1 || reserved.contains(short)
        ? [
            ...p.posix.split(p.posix.dirname(f.path)).skip(1),
            short,
          ].join('_')
        : short;
  }
  final seen = <String, String>{};
  for (final e in names.entries) {
    final other = seen[e.value];
    if (other != null) {
      throw StateError(
        '${pkg.name}: the test targets of $other and ${e.key} would both be '
        'named "${e.value}"; rename one of the files',
      );
    }
    seen[e.value] = e.key;
  }
  final own = <_Test>[];
  final shared = <_Test>[];
  for (final f in candidates) {
    final t = _Test(
      names[f.path]!,
      f,
      shared: f.importsTestUtil,
      dart: !f.packages.contains('flutter_test') && f.packages.contains('test'),
    );
    (t.shared ? shared : own).add(t);
  }

  final testDeps = w.kept('var:_TEST_DEPS', '_TEST_DEPS', {
    ...labels(
      packagesOf([...pkg.steps, ...pkg.util]).difference(_bddOwn),
    ),
  });
  final testSet = testDeps.toSet();
  final media = testSet.contains(label('mc_fixtures_media'));
  const fonts = '//utility/mc_ds_theme:fonts';
  const assets = '//utility/mc_fixtures_media:asset_files';
  final env = pkg.env;
  // `_TEST_DEPS` is the BDD suite's, and every test over the env starts
  // from it (`_TEST_DEPS + [...]`): it exists whenever one of them does.
  final usesTestDeps =
      features.isNotEmpty ||
      shared.isNotEmpty ||
      pkg.golden != null ||
      pkg.file('test/flow_scope_test.dart') != null;
  if (usesTestDeps) {
    w.add(
      'var:_TEST_DEPS',
      w.listVar('_TEST_DEPS', testDeps, keptOf: 'var:_TEST_DEPS'),
      lead: '\n# --- tests (ADR-0015: BDD + contract + unit tests for pure logic; no goldens) ---\n',
    );
  }
  if (features.isNotEmpty) {
    // T-0094 OPT 3: beyond `_TEST_DEPS`, the suite depends on what its
    // committed tests import: the shared steps they use, each its own target,
    // and the test utilities.
    final suiteDeps = w.kept(
      'rule:bdd_test',
      'deps',
      {...labels(packagesOf(pkg.bddTests).difference(_bddOwn))},
      minus: testSet,
    );
    // T-0094 OPT 2: no image assets on the BDD suite. Removing them from every
    // suite failed none (data_probe, evidence/T-0094/opt2-*); only goldens draw
    // the images. The fonts come from mc_bdd_tests itself.
    w.add(
      'rule:bdd_test',
      'mc_bdd_tests(\n'
          '    name = "bdd_test",\n'
          '    features = glob(["test/feature/*.feature"]),\n'
          '    language_version = _LANG,\n'
          '    lib = ":$name",\n'
          '    package_name = _PKG,\n'
          '${env == null ? '' : '    setup = "$env",\n'}'
          '    steps = glob([\n'
          '        "test/feature/step/**/*.dart",\n'
          '        "test/feature/util/*.dart",\n'
          '    ]),\n'
          '${suiteDeps.isEmpty ? '    deps = _TEST_DEPS,\n' : w.listAttr('deps', suiteDeps, keptOf: 'rule:bdd_test', prefix: '_TEST_DEPS + ')}'
          ')\n',
    );
  }

  String ownTest(
    String key,
    String tname,
    DartFile main, {
    required bool dart,
  }) {
    final deps = w.kept(key, 'deps', {':$name', ...labels(main.packages)});
    return '${dart ? 'dart_test' : 'flutter_test'}(\n'
        '    name = "$tname",\n'
        '    size = "small",\n'
        '    language_version = _LANG,\n'
        '    main = "${main.path}",\n'
        '    package_name = _PKG,\n'
        '${w.listAttr('deps', deps, keptOf: key)}'
        ')\n';
  }

  String sharedTest(
    String key,
    String tname,
    DartFile main, {
    String extra = '',
  }) {
    final deps = w.kept(key, 'deps', {
      ':$name',
      ...labels(packagesOf([main, ...pkg.util])),
    }, minus: testSet);
    return 'flutter_test(\n'
        '    name = "$tname",\n'
        '    size = "small",\n'
        '    srcs = glob(["test/feature/util/*.dart"]),\n'
        // T-0094 OPT 2: the fonts for every shared test (they start a session
        // through mc_test_utils, which loads Inter and fails without it); the
        // image assets for the golden suite only (`extra` is its goldens glob).
        '${w.listAttr('data', [fonts, if (media && extra.isNotEmpty) assets], suffix: extra.isEmpty ? '' : ' + $extra')}'
        '    language_version = _LANG,\n'
        '    main = "${main.path}",\n'
        '    package_name = _PKG,\n'
        '${extra.isEmpty ? '' : '    tags = ["golden"],\n    target_compatible_with = ["@platforms//os:macos"],\n'}'
        '${w.listAttr('deps', deps, keptOf: key, prefix: '_TEST_DEPS + ')}'
        ')\n';
  }

  final contract = pkg.contract;
  if (contract != null) {
    w.add(
      'rule:contract_test',
      ownTest('rule:contract_test', 'contract_test', contract, dart: false),
      lead: '\n# The DTO and the envelope against the fixture JSON (the one src/ importer, R7).\n',
    );
  }
  for (final t in own..sort((a, b) => a.file.path.compareTo(b.file.path))) {
    w.add(
      'rule:${t.name}',
      ownTest('rule:${t.name}', t.name, t.file, dart: t.dart),
    );
  }
  final flowScope = pkg.file('test/flow_scope_test.dart');
  if (flowScope != null) {
    w.add(
      'rule:flow_scope_test',
      sharedTest('rule:flow_scope_test', 'flow_scope_test', flowScope),
      lead:
          '\n# R17: the root imports resolve every registration of the flow.\n',
    );
  }
  for (final t in shared..sort((a, b) => a.file.path.compareTo(b.file.path))) {
    w.add('rule:${t.name}', sharedTest('rule:${t.name}', t.name, t.file));
  }
  final golden = pkg.golden;
  if (golden != null) {
    w.add(
      'rule:golden_test',
      sharedTest(
        'rule:golden_test',
        'golden_test',
        golden,
        extra: 'glob(["test/golden/goldens/**"], allow_empty = True)',
      ),
    );
  }
  if (pkg.file('test/architecture/architecture_test.dart') != null) {
    w.add(
      'rule:_pure_srcs_list',
      'genrule(\n'
          '    name = "_pure_srcs_list",\n'
          '    outs = ["test/architecture/pure_srcs.txt"],\n'
          '    cmd = "cat > \$@ <<\'EOF\'\\n" + "\\n".join(_PURE_SRCS) + "\\nEOF",\n'
          ')\n',
      lead:
          '\n# R4 conformance: the Flutter-free hand-written files, written from the same\n'
          '# glob the test reads, so the list cannot drift.\n',
    );
    w.add(
      'rule:architecture_test',
      'dart_test(\n'
          '    name = "architecture_test",\n'
          '    size = "small",\n'
          '    data = [\n'
          '        "lib/$name.dart",\n'
          '        ":_pure_srcs_list",\n'
          '    ] + _PURE_SRCS,\n'
          '    language_version = _LANG,\n'
          '    main = "test/architecture/architecture_test.dart",\n'
          '    package_name = _PKG,\n'
          '    deps = ["@pub_deps//:test"],\n'
          ')\n',
    );
  }
  return w.finish();
}

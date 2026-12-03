// The pub workspace as the generators see it: members, their first-party
// dependencies, what each one generates, and which committed files are
// generated (ADR-0019, T-0086).

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// A workspace member.
class Package {
  Package({
    required this.name,
    required this.dir,
    required this.deps,
    this.devDeps = const {},
    required this.languageVersion,
  });

  final String name;

  /// Root-relative, `/`-separated (`feature/characters/characters_list`).
  final String dir;

  /// First-party `dependencies`: what the generators of `lib/` read.
  final Set<String> deps;

  /// First-party `dev_dependencies`: what a test's generated code reads.
  final Set<String> devDeps;

  /// `<major>.<minor>` of the `sdk:` lower bound (F-0011: the generators
  /// format at it).
  final String languageVersion;

  @override
  String toString() => dir;
}

/// The committed outputs of the generators, by path inside a package. One
/// list for every tool that has to know (the BUILD globs' `exclude`,
/// `tool/loc`, the format gate, `--check`'s orphan scan).
const generatedGlobs = <String>[
  '**/*.g.dart',
  '**/*.freezed.dart',
  'lib/src/di/*.config.dart',
  'lib/src/l10n/*_l10n*.dart',
  'test/feature/*_test.dart',
  'test/feature/bdd_test_main.dart',
];

final _generatedRes = [
  RegExp(r'(^|/)[^/]*\.g\.dart$'),
  RegExp(r'(^|/)[^/]*\.freezed\.dart$'),
  RegExp(r'^lib/src/di/[^/]*\.config\.dart$'),
  RegExp(r'^lib/src/l10n/[^/]*_l10n[^/]*\.dart$'),
  RegExp(r'^test/feature/[^/]*_test\.dart$'),
  RegExp(r'^test/feature/bdd_test_main\.dart$'),
];

/// Whether [rel] (a path inside a package) is a generator output.
bool isGenerated(String rel) => _generatedRes.any((r) => r.hasMatch(rel));

/// The first line every generator but gen-l10n writes.
const generatedHeader = '// GENERATED CODE - DO NOT MODIFY BY HAND';

/// Whether the file [rel] of the package at [pkgDir], which matches the
/// generated patterns, is provably a generator's: it carries the generated
/// header, or an input of its generator names it (a `part` directive, a
/// sibling `.feature`, the package's gen-l10n options). A hand-written file
/// that merely matches a pattern is not, and is never deleted.
bool provablyGenerated(String pkgDir, String rel) {
  final f = File(p.join(pkgDir, rel));
  if (f.existsSync()) {
    final raf = f.openSync();
    final head = String.fromCharCodes(raf.readSync(generatedHeader.length));
    raf.closeSync();
    if (head == generatedHeader) return true;
  }
  final base = p.posix.basename(rel);
  final dir = p.posix.dirname(rel);
  final part = RegExp(r'^(.*)\.(g|freezed)\.dart$').firstMatch(base);
  if (part != null) {
    final host = File(p.join(pkgDir, dir, '${part[1]}.dart'));
    return host.existsSync() &&
        RegExp(
          '''^part\\s+['"]${RegExp.escape(base)}['"];''',
          multiLine: true,
        ).hasMatch(host.readAsStringSync());
  }
  if (dir == 'test/feature') {
    if (base == 'bdd_test_main.dart') {
      return Directory(p.join(pkgDir, dir))
          .listSync()
          .any((e) => e.path.endsWith('.feature'));
    }
    final stem = base.substring(0, base.length - '_test.dart'.length);
    return File(p.join(pkgDir, dir, '$stem.feature')).existsSync();
  }
  final l10n = l10nOwnership(pkgDir);
  if (l10n != null && dir == l10n.outDir) {
    if (l10n.outputs.contains(rel)) return true;
    // A locale file whose ARB was removed is still gen-l10n's: the language
    // file name, and the exact shape gen-l10n writes (the import of the
    // main file, its doc line, `class <Class><Lang> extends <Class>`). A
    // hand-written `<stem>_ext.dart` has neither.
    final m = RegExp(
      '^${RegExp.escape(l10n.stem)}_([a-z]{2,3})\\.dart\$',
    ).firstMatch(base);
    if (m == null || !f.existsSync()) return false;
    final lang = m[1]!;
    final cls =
        '${l10n.outputClass}${lang[0].toUpperCase()}${lang.substring(1)}';
    final text = f.readAsStringSync();
    return text.contains("\nimport '${l10n.stem}.dart';\n") &&
        text.contains('\n/// The translations for ') &&
        RegExp(
          '^class ${RegExp.escape(cls)} extends ${RegExp.escape(l10n.outputClass)} \\{',
          multiLine: true,
        ).hasMatch(text);
  }
  return false;
}

/// What gen-l10n writes for a package, from its `l10n.gen.yaml` and its ARB
/// files: `<stem>.dart` and one `<stem>_<language>.dart` per language of the
/// ARBs (gen-l10n files a locale with a region under its language, F-0023).
/// Null without options.
({String outDir, String stem, String outputClass, Set<String> outputs})?
l10nOwnership(String pkgDir) {
  final opts = File(p.join(pkgDir, 'l10n.gen.yaml'));
  if (!opts.existsSync()) return null;
  final y = loadYaml(opts.readAsStringSync());
  if (y is! YamlMap) return null;
  final arbDir = '${y['arb-dir'] ?? 'lib/l10n'}';
  final outDir = '${y['output-dir'] ?? arbDir}';
  final file = '${y['output-localization-file'] ?? 'app_localizations.dart'}';
  if (!file.endsWith('.dart')) return null;
  final stem = file.substring(0, file.length - '.dart'.length);
  final template = '${y['template-arb-file'] ?? 'app_en.arb'}';
  final prefix = template.contains('_')
      ? template.substring(0, template.lastIndexOf('_') + 1)
      : '';
  final langs = <String>{};
  final arbs = Directory(p.join(pkgDir, arbDir));
  if (arbs.existsSync()) {
    for (final a in arbs.listSync().whereType<File>()) {
      final name = p.basename(a.path);
      if (!name.endsWith('.arb')) continue;
      String? locale;
      try {
        final j = jsonDecode(a.readAsStringSync());
        if (j is Map && j['@@locale'] is String)
          locale = j['@@locale'] as String;
      } on FormatException {
        // gen-l10n would fail on it; the file name decides here.
      }
      locale ??= name.startsWith(prefix)
          ? name.substring(prefix.length, name.length - '.arb'.length)
          : null;
      if (locale != null && locale.isNotEmpty) {
        langs.add(locale.split(RegExp('[_-]')).first.toLowerCase());
      }
    }
  }
  return (
    outDir: outDir,
    stem: stem,
    outputClass: '${y['output-class'] ?? 'AppLocalizations'}',
    outputs: {
      '$outDir/$file',
      for (final l in langs) '$outDir/${stem}_$l.dart',
    },
  );
}

/// `/`-separated path of [path] relative to [from].
String rel(String path, String from) =>
    p.posix.joinAll(p.split(p.relative(path, from: from)));

/// The workspace members under [root], from the root `pubspec.yaml`, plus
/// the package directories in [extra] that are not members yet (a module
/// `mcgen gen` has just written, before `mcgen wire` lists it).
List<Package> loadWorkspace(String root, {Iterable<String> extra = const []}) {
  final rootSpec = loadYaml(
    File(p.join(root, 'pubspec.yaml')).readAsStringSync(),
  ) as YamlMap;
  final listed = ((rootSpec['workspace'] as YamlList?) ?? YamlList())
      .cast<String>();
  final members = [
    ...listed,
    for (final d in extra)
      if (!listed.contains(d)) d,
  ];
  final specs = <String, YamlMap>{};
  final names = <String, String>{};
  for (final dir in members) {
    final f = File(p.join(root, dir, 'pubspec.yaml'));
    if (!f.existsSync()) continue;
    final y = loadYaml(f.readAsStringSync()) as YamlMap;
    specs[dir] = y;
    names[y['name'] as String] = dir;
  }
  return [
    for (final MapEntry(key: dir, value: y) in specs.entries)
      Package(
        name: y['name'] as String,
        dir: dir,
        deps: {
          for (final d in ((y['dependencies'] as YamlMap?)?.keys ?? const []))
            if (names.containsKey(d)) d as String,
        },
        devDeps: {
          for (final d
              in ((y['dev_dependencies'] as YamlMap?)?.keys ?? const []))
            if (names.containsKey(d)) d as String,
        },
        languageVersion: languageVersionOf(y),
      ),
  ];
}

/// `3.13` for `sdk: ^3.13.0`.
String languageVersionOf(YamlMap pubspec) {
  final sdk = '${(pubspec['environment'] as YamlMap?)?['sdk'] ?? ''}';
  final m = RegExp(r'(\d+)\.(\d+)').firstMatch(sdk);
  return m == null ? '3.0' : '${m[1]}.${m[2]}';
}

/// [work] (packages of [all]) in dependency order, grouped in levels that can
/// run in parallel: a package comes after every first-party package it
/// depends on, through any chain in [all], including packages that generate
/// nothing (a chain x -> y -> z with nothing to do in y still orders z before
/// x).
///
/// `dependencies` are hard edges (pub forbids cycles there). A
/// `dev_dependencies` edge (a test's generated code reads that package) is
/// added when it closes no cycle, in a fixed order (by package, then by
/// dependency name), so the result never depends on iteration order; dev
/// cycles are common (a test kit dev-depends on what depends on it).
List<List<Package>> levels(List<Package> all, [Iterable<Package>? work]) {
  final byName = {for (final x in all) x.name: x};
  final edges = <String, Set<String>>{
    for (final x in all)
      x.name: {
        for (final d in x.deps)
          if (byName.containsKey(d) && d != x.name) d,
      },
  };
  bool reaches(String from, String to) {
    final seen = <String>{};
    final stack = [from];
    while (stack.isNotEmpty) {
      final n = stack.removeLast();
      if (n == to) return true;
      if (!seen.add(n)) continue;
      stack.addAll(edges[n] ?? const {});
    }
    return false;
  }

  for (final x in [...all]..sort((a, b) => a.name.compareTo(b.name))) {
    for (final d in x.devDeps.toList()..sort()) {
      if (!byName.containsKey(d) || d == x.name) continue;
      if (edges[x.name]!.contains(d)) continue;
      if (!reaches(d, x.name)) edges[x.name]!.add(d);
    }
  }
  final depth = <String, int>{};
  int depthOf(String n, Set<String> stack) {
    final known = depth[n];
    if (known != null) return known;
    if (!stack.add(n)) throw StateError('dependency cycle through $n');
    var d = 0;
    for (final dep in edges[n]!) {
      final k = depthOf(dep, stack) + 1;
      if (k > d) d = k;
    }
    stack.remove(n);
    return depth[n] = d;
  }

  for (final x in all) {
    depthOf(x.name, {});
  }
  final selected = (work ?? all).toList();
  final byDepth = <int, List<Package>>{};
  for (final x in selected) {
    final d = depth[x.name] ?? 0;
    byDepth.putIfAbsent(d, () => []).add(x);
  }
  return [
    for (final d in byDepth.keys.toList()..sort())
      byDepth[d]!..sort((a, b) => a.dir.compareTo(b.dir)),
  ];
}

/// The files under [dir] (recursively), `/`-separated and relative to it,
/// skipping tool and build directories.
List<String> listFiles(String dir) {
  final d = Directory(dir);
  if (!d.existsSync()) return const [];
  final out = <String>[];
  void walk(Directory x) {
    for (final e in x.listSync(followLinks: false)) {
      final name = p.basename(e.path);
      if (e is Directory) {
        if (name == '.dart_tool' || name == 'build' || name == '.mcgen') {
          continue;
        }
        walk(e);
      } else if (e is File) {
        out.add(rel(e.path, dir));
      }
    }
  }

  walk(d);
  out.sort();
  return out;
}

/// What a package generates.
class Needs {
  Needs({
    required this.buildRunner,
    required this.injectable,
    required this.l10n,
    required this.bdd,
  });

  /// freezed, json_serializable, retrofit, go_router_builder: a `part` of a
  /// `.freezed.dart` or `.g.dart` in `lib/` or `test/`.
  final bool buildRunner;

  /// An `@InjectableInit` in `lib/`.
  final bool injectable;

  /// An `l10n.gen.yaml`.
  final bool l10n;

  /// `.feature` files in `test/feature/`.
  final bool bdd;

  bool get any => buildRunner || injectable || l10n || bdd;
}

final _partRe = RegExp(
  r'''^part\s+['"][^'"]*\.(freezed|g)\.dart['"];''',
  multiLine: true,
);
final _initRe = RegExp(r'@InjectableInit\b');

Needs needsOf(String pkgDir) {
  var br = false;
  var inj = false;
  for (final sub in const ['lib', 'test']) {
    for (final f in listFiles(p.join(pkgDir, sub))) {
      if (!f.endsWith('.dart') || isGenerated('$sub/$f')) continue;
      final text = File(p.join(pkgDir, sub, f)).readAsStringSync();
      br = br || _partRe.hasMatch(text);
      inj = inj || (sub == 'lib' && _initRe.hasMatch(text));
    }
  }
  final features = Directory(p.join(pkgDir, 'test', 'feature'));
  return Needs(
    buildRunner: br,
    injectable: inj,
    l10n: File(p.join(pkgDir, 'l10n.gen.yaml')).existsSync(),
    bdd:
        features.existsSync() &&
        features.listSync().any(
          (e) => e is File && e.path.endsWith('.feature'),
        ),
  );
}

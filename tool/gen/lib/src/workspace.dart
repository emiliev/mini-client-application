// The pub workspace as the generators see it: members, their first-party
// dependencies, what each one generates, and which committed files are
// generated (ADR-0019, T-0086).

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// A workspace member.
class Package {
  Package({
    required this.name,
    required this.dir,
    required this.deps,
    required this.languageVersion,
  });

  final String name;

  /// Root-relative, `/`-separated (`feature/characters/characters_list`).
  final String dir;

  /// First-party `dependencies` (not dev): what the generators read.
  final Set<String> deps;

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
  if (dir == 'lib/src/l10n') {
    final opts = File(p.join(pkgDir, 'l10n.gen.yaml'));
    if (!opts.existsSync()) return false;
    final y = loadYaml(opts.readAsStringSync());
    if (y is! YamlMap) return false;
    final out = '${y['output-dir'] ?? y['arb-dir'] ?? ''}';
    final file = '${y['output-localization-file'] ?? ''}';
    if (out != dir || !file.endsWith('.dart')) return false;
    final stem = file.substring(0, file.length - '.dart'.length);
    return base == file ||
        (base.startsWith('${stem}_') && base.endsWith('.dart'));
  }
  return false;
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

/// [packages] in dependency order (a package after every first-party
/// package it depends on), grouped in levels that can run in parallel.
List<List<Package>> levels(List<Package> packages) {
  final byName = {for (final x in packages) x.name: x};
  final depth = <String, int>{};
  int depthOf(Package x, Set<String> stack) {
    final known = depth[x.name];
    if (known != null) return known;
    if (!stack.add(x.name)) {
      throw StateError('dependency cycle through ${x.name}');
    }
    var d = 0;
    for (final dep in x.deps) {
      final y = byName[dep];
      if (y != null) d = d > depthOf(y, stack) + 1 ? d : depthOf(y, stack) + 1;
    }
    stack.remove(x.name);
    return depth[x.name] = d;
  }

  for (final x in packages) {
    depthOf(x, {});
  }
  final out = <List<Package>>[];
  for (final x in packages) {
    final d = depth[x.name]!;
    while (out.length <= d) {
      out.add([]);
    }
    out[d].add(x);
  }
  for (final l in out) {
    l.sort((a, b) => a.dir.compareTo(b.dir));
  }
  return out.where((l) => l.isNotEmpty).toList();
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

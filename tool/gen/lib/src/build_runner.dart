// The stock build_runner generators, run in an overlay per package (the
// technique of mcgen's T-0080 analyze overlay): the package's `lib/` is
// copied into `<work>/<package>/<toolchain>/`, next to a
// `package_config.json` that maps the package to the copy, every other
// package to the root workspace's resolution, and the generators to their
// toolchain's resolution (`tool/build_runner_overlay`, R10/R28: the only
// place stock generators appear). No `pub get` runs; nothing is resolved
// against the network.
//
// Two toolchains, because stock injectable_generator 3.1.3 cannot share an
// analyzer with the others (F-0028 §3):
//   main        freezed, json_serializable, retrofit_generator, go_router_builder
//   injectable  injectable_generator

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import 'workspace.dart';

typedef PackageConfig = Map<String, Map<String, Object?>>;

/// `package_config.json` as name -> entry, every `rootUri` absolute.
PackageConfig loadPackageConfig(String path) {
  final base = p.dirname(path);
  final json =
      jsonDecode(File(path).readAsStringSync()) as Map<String, Object?>;
  return {
    for (final e in (json['packages']! as List).cast<Map<String, Object?>>())
      e['name']! as String: {
        ...e,
        'rootUri': _absolute(e['rootUri']! as String, base),
      },
  };
}

String _absolute(String uri, String base) => uri.startsWith('file:')
    ? uri
    : Uri.directory(p.normalize(p.join(base, Uri.decodeFull(uri))))
          .toString()
          .replaceFirst(RegExp(r'/$'), '');

/// `package_graph.json` as name -> entry.
Map<String, Map<String, Object?>> loadPackageGraph(String path) {
  final json =
      jsonDecode(File(path).readAsStringSync()) as Map<String, Object?>;
  return {
    for (final e in (json['packages']! as List).cast<Map<String, Object?>>())
      e['name']! as String: e,
  };
}

/// A generator toolchain: a resolved, non-workspace pub package whose
/// dev dependencies are the generators.
class Toolchain {
  Toolchain({
    required this.name,
    required this.ownPackage,
    required this.config,
    required this.graph,
    required this.runner,
    required this.generators,
  });

  /// `main` or `injectable`.
  final String name;

  /// The toolchain package itself (left out of the overlays).
  final String ownPackage;
  final PackageConfig config;
  final Map<String, Map<String, Object?>> graph;

  /// `bin/build_runner.dart` of its build_runner.
  final String runner;

  /// The builder packages an overlay depends on.
  final List<String> generators;

  /// [dir] must have been resolved (`dart pub get --offline`; tool/gen.sh
  /// does it).
  static Toolchain load(
    String name,
    String dir,
    String ownPackage,
    List<String> generators,
  ) {
    final cfg = p.join(dir, '.dart_tool', 'package_config.json');
    if (!File(cfg).existsSync()) {
      throw GenError(
        '$dir is not resolved: run `fvm dart pub get --offline` there (tool/gen.sh does)',
      );
    }
    final config = loadPackageConfig(cfg);
    final runner = config['build_runner'];
    if (runner == null) throw GenError('$dir has no build_runner');
    for (final g in generators) {
      if (!config.containsKey(g)) throw GenError('$dir has no $g');
    }
    return Toolchain(
      name: name,
      ownPackage: ownPackage,
      config: config,
      graph: loadPackageGraph(p.join(dir, '.dart_tool', 'package_graph.json')),
      runner: p.join(
        Uri.parse(runner['rootUri']! as String).toFilePath(),
        'bin',
        'build_runner.dart',
      ),
      generators: generators,
    );
  }
}

/// A failure meant for the user.
class GenError implements Exception {
  GenError(this.message);
  final String message;
  @override
  String toString() => message;
}

/// Writes the overlay for [pkg] under [dir]: [sources] (path inside the
/// package -> bytes, `lib/...`, `test/...`), the pubspec, the package configuration
/// and package graph. Everything but build_runner's compiled build script is
/// replaced, so a run never sees what a previous run left.
void writeOverlay({
  required String dir,
  required Package pkg,
  required String pubspec,
  required Map<String, List<int>> sources,
  required PackageConfig rootConfig,
  required Map<String, Map<String, Object?>> rootGraph,
  required Toolchain tool,
}) {
  final d = Directory(dir);
  if (d.existsSync()) {
    for (final e in d.listSync()) {
      if (p.basename(e.path) == '.dart_tool') {
        for (final x in Directory(e.path).listSync()) {
          if (p.basename(x.path) == 'build') {
            for (final y in Directory(x.path).listSync()) {
              if (p.basename(y.path) != 'entrypoint')
                y.deleteSync(recursive: true);
            }
          } else {
            x.deleteSync(recursive: true);
          }
        }
      } else {
        e.deleteSync(recursive: true);
      }
    }
  }
  for (final MapEntry(key: path, value: bytes) in sources.entries) {
    File(p.join(dir, path))
      ..parent.createSync(recursive: true)
      ..writeAsBytesSync(bytes);
  }
  final spec = pubspec.replaceFirst(
    RegExp(r'^resolution: workspace\n', multiLine: true),
    '',
  );
  final devDeps = ['build_runner', ...tool.generators];
  File(p.join(dir, 'pubspec.yaml')).writeAsStringSync(
    (spec.contains('\ndev_dependencies:\n')
            ? spec
            : '$spec\ndev_dependencies:\n')
        .replaceFirst(
          '\ndev_dependencies:\n',
          '\ndev_dependencies:\n${devDeps.map((g) => '  $g: any\n').join()}',
        ),
  );
  final packages = <String, Map<String, Object?>>{
    ...rootConfig,
    ...tool.config,
  }..remove(tool.ownPackage);
  packages[pkg.name] = {
    'name': pkg.name,
    'rootUri': Uri.directory(dir).toString().replaceFirst(RegExp(r'/$'), ''),
    'packageUri': 'lib/',
    'languageVersion': pkg.languageVersion,
  };
  File(p.join(dir, '.dart_tool', 'package_config.json'))
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(
      const JsonEncoder.withIndent(' ').convert({
        'configVersion': 2,
        'packages': packages.values.toList(),
      }),
    );
  final graph = <String, Map<String, Object?>>{...rootGraph, ...tool.graph}
    ..remove(tool.ownPackage);
  graph[pkg.name] = {
    'name': pkg.name,
    'version': '0.1.0',
    // A member's from the root graph; a package that is not a member yet
    // (mcgen gen's new module) from its pubspec.
    'dependencies':
        (rootGraph[pkg.name]?['dependencies'] as List?) ??
        [
          ...?((loadYaml(pubspec) as YamlMap)['dependencies'] as YamlMap?)
              ?.keys,
        ],
    'devDependencies': devDeps,
  };
  File(p.join(dir, '.dart_tool', 'package_graph.json')).writeAsStringSync(
    const JsonEncoder.withIndent(' ').convert({
      'roots': [pkg.name],
      'packages': graph.values.toList(),
    }),
  );
  File(p.join(dir, 'pubspec.lock')).writeAsStringSync(
    'packages:\n${[for (final n in packages.keys)
      if (n != pkg.name) '  $n:\n    dependency: transitive\n    source: hosted\n'].join()}',
  );
}

/// Runs build_runner in the overlay [dir] with [dart]; throws [GenError]
/// with the tail of its output when it fails. [entrypointCache] keeps the
/// compiled build script of [tool] between overlays and runs (it is the same
/// for every package: the same builders).
Future<void> runBuildRunner({
  required String dir,
  required Toolchain tool,
  required String dart,
  required String entrypointCache,
  required String label,
}) async {
  final own = Directory(p.join(dir, '.dart_tool', 'build', 'entrypoint'));
  final shared = Directory(p.join(entrypointCache, tool.name));
  if (!own.existsSync() && shared.existsSync()) copyDir(shared, own);
  final r = await Process.run(dart, [
    '--packages=.dart_tool/package_config.json',
    tool.runner,
    'build',
    '--delete-conflicting-outputs',
  ], workingDirectory: dir);
  final out = '${r.stdout}${r.stderr}';
  File(p.join(dir, '.dart_tool', 'gen.log')).writeAsStringSync(out);
  if (r.exitCode != 0 || out.contains('\nE ') || out.startsWith('E ')) {
    final lines = const LineSplitter().convert(out);
    throw GenError(
      '$label: build_runner (${tool.name}) failed (exit ${r.exitCode}):\n'
      '${lines.skip(lines.length > 40 ? lines.length - 40 : 0).join('\n')}',
    );
  }
  if (!shared.existsSync() && own.existsSync()) {
    // Atomic: another overlay may be doing the same.
    final tmp = Directory('${shared.path}.$pid.${dir.hashCode}');
    try {
      copyDir(own, tmp);
      tmp.renameSync(shared.path);
    } on FileSystemException {
      if (tmp.existsSync()) tmp.deleteSync(recursive: true);
    }
  }
}

void copyDir(Directory from, Directory to) {
  for (final f in from.listSync(recursive: true).whereType<File>()) {
    final dst = File(p.join(to.path, p.relative(f.path, from: from.path)));
    dst.parent.createSync(recursive: true);
    f.copySync(dst.path);
  }
}

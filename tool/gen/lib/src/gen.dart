// `tool/gen.sh`: generate, or check, the committed generated code
// (ADR-0019, T-0086).
//
// Per package, in dependency order (a package's generators read the
// generated code of the packages it depends on, as the Bazel actions did):
//   1. gen-l10n            (l10n.gen.yaml)
//   2. build_runner, main  freezed, json_serializable, retrofit, go_router_builder
//   3. build_runner, injectable
//   4. BDD                 test/feature/*.feature
// A level of packages that do not depend on each other runs in parallel.
//
// Write mode writes the outputs next to their inputs and deletes generated
// files nothing produces any more. `--check` does the same in a copy of the
// tree under the system temp directory and compares: it names every stale,
// missing and orphaned generated file and exits 1.

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'bdd/bdd_generator.dart' show BddGenerationError;
import 'bdd/suite.dart';
import 'bdd/suite_deps.dart';
import 'build_runner.dart';
import 'l10n.dart';
import 'since.dart';
import 'workspace.dart';

class GenOptions {
  GenOptions({
    required this.root,
    required this.dart,
    required this.flutter,
    this.packages = const [],
    this.all = false,
    this.check = false,
    this.jobs = 4,
    this.verbose = false,
    this.keepWork = false,
    this.since,
  });

  /// The checkout (repo root).
  final String root;
  final String dart;
  final String flutter;

  /// Root-relative package directories; empty with [all].
  final List<String> packages;
  final bool all;
  final bool check;
  final int jobs;
  final bool verbose;

  /// Keep `--check`'s temporary tree (for debugging).
  final bool keepWork;

  /// `--since <ref>` (with [check]): only the packages whose generated code
  /// can have gone stale since the git ref (since.dart, T-0087).
  final String? since;
}

/// One difference between the committed tree and a fresh generation.
class Finding {
  Finding(this.kind, this.path);

  /// `STALE`, `MISSING` or `ORPHAN`.
  final String kind;

  /// Root-relative.
  final String path;

  @override
  String toString() => '$kind $path';
}

/// Compares the generated files of a package: [fresh] (what the generators
/// write) against [committed] (what the tree holds), both path -> bytes.
List<Finding> compare(
  String pkgDir,
  Map<String, List<int>> fresh,
  Map<String, List<int>> committed,
) {
  final out = <Finding>[];
  for (final path in {...fresh.keys, ...committed.keys}.toList()..sort()) {
    final a = fresh[path];
    final b = committed[path];
    if (a == null) {
      out.add(Finding('ORPHAN', '$pkgDir/$path'));
    } else if (b == null) {
      out.add(Finding('MISSING', '$pkgDir/$path'));
    } else if (!_same(a, b)) {
      out.add(Finding('STALE', '$pkgDir/$path'));
    }
  }
  return out;
}

bool _same(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// The generated files [pkgDir] (absolute) holds: path inside the package
/// -> bytes.
Map<String, List<int>> committedOutputs(String pkgDir) => {
  for (final f in listFiles(pkgDir))
    if (isGenerated(f)) f: File(p.join(pkgDir, f)).readAsBytesSync(),
};

/// Takes [lock] for this process: waits while a live process holds it (a
/// note on [err] once), takes it over from a dead one.
bool _acquire(File lock, IOSink err) {
  lock.parent.createSync(recursive: true);
  var told = false;
  while (true) {
    try {
      lock.createSync(exclusive: true);
      lock.writeAsStringSync('$pid');
      return true;
    } on FileSystemException catch (e) {
      if (e.osError?.errorCode != 17) {
        err.writeln('gen: cannot take ${lock.path}: $e');
        return false;
      }
      final owner = int.tryParse(
        (() {
          try {
            return lock.readAsStringSync().trim();
          } on FileSystemException {
            return '';
          }
        })(),
      );
      final alive =
          owner != null &&
          Process.runSync('kill', ['-0', '$owner']).exitCode == 0;
      if (!alive) {
        try {
          lock.deleteSync();
        } on FileSystemException {
          // Someone else took it over.
        }
        continue;
      }
      if (!told) {
        told = true;
        err.writeln(
          'gen: waiting for another tool/gen.sh (pid $owner) writing this '
          'checkout; if none runs, delete ${lock.path}',
        );
      }
      sleep(const Duration(milliseconds: 200));
    }
  }
}

/// Whether the root resolution at [root] is missing or older than the root
/// `pubspec.yaml`, `pubspec.lock` or the `pubspec.yaml` of a member in
/// [memberDirs] (root-relative).
bool rootConfigStale(String root, Iterable<String> memberDirs) {
  final cfg = File(p.join(root, '.dart_tool', 'package_config.json'));
  if (!cfg.existsSync()) return true;
  final resolved = cfg.lastModifiedSync();
  for (final rel in [
    'pubspec.yaml',
    'pubspec.lock',
    for (final d in memberDirs) '$d/pubspec.yaml',
  ]) {
    final f = File(p.join(root, rel));
    if (f.existsSync() && f.lastModifiedSync().isAfter(resolved)) return true;
  }
  return false;
}

/// Runs `tool/gen.sh`; returns the exit code.
Future<int> runGen(GenOptions o, {IOSink? log, IOSink? errors}) async {
  final out = log ?? stdout;
  final err = errors ?? stderr;
  final dirs = [
    for (final d in o.packages)
      d.replaceFirst(RegExp(r'^//'), '').replaceFirst(RegExp(r'/+$'), ''),
  ];
  for (final d in dirs) {
    if (!File(p.join(o.root, d, 'pubspec.yaml')).existsSync()) {
      err.writeln('gen: $d has no pubspec.yaml');
      return 2;
    }
  }
  // A package directory that is not a member yet (a module mcgen gen has
  // just written) is generated too; its dependencies must be members.
  final all = loadWorkspace(o.root, extra: dirs);
  final List<Package> selected;
  if (o.since case final ref?) {
    final List<String> changed;
    try {
      changed = changedSince(o.root, ref);
    } on StateError catch (x) {
      err.writeln('gen: --since $ref: ${x.message}');
      return 2;
    }
    final s = selectSince(all, changed);
    selected = s.packages;
    out.writeln(
      s.fullBecause != null
          ? 'GEN_SINCE $ref: ${s.fullBecause} changed, checking all ${all.length} packages'
          : 'GEN_SINCE $ref: ${s.changed.length} changed package(s), '
                '${selected.length} with their dependents, of ${all.length}',
    );
    if (selected.isEmpty) {
      out.writeln('GEN_CHECK ok packages=0');
      return 0;
    }
  } else {
    selected = o.all
        ? all
        : [
            for (final d in dirs) all.firstWhere((x) => x.dir == d),
          ];
  }
  // ADR-0019 (T-0091): an `l10n.yaml` makes rules_flutter run gen-l10n inside
  // Bazel; the options live in `l10n.gen.yaml`. Refused in both modes.
  final l10nYaml = [
    for (final x in selected)
      if (File(p.join(o.root, x.dir, 'l10n.yaml')).existsSync())
        '${x.dir}/l10n.yaml',
  ];
  if (l10nYaml.isNotEmpty) {
    err.writeln(
      'gen: remove ${l10nYaml.join(', ')}: gen-l10n options live in '
      'l10n.gen.yaml, and an l10n.yaml brings gen-l10n back into Bazel (ADR-0019)',
    );
    return 1;
  }
  // `mcgen wire` adds members and first-party deps by editing pubspec.yaml
  // files, not the lock: the root resolution is refreshed whenever any of
  // them is newer than it (P-131 (a)).
  if (rootConfigStale(o.root, [for (final x in all) x.dir])) {
    final r = await Process.run(o.dart, [
      'pub',
      'get',
      '--offline',
    ], workingDirectory: o.root);
    if (r.exitCode != 0) {
      err.writeln(
        'gen: `dart pub get --offline` at the root failed (exit ${r.exitCode}):\n${r.stdout}${r.stderr}',
      );
      return 1;
    }
    // pub leaves an unchanged resolution's file as it was: mark it fresh,
    // or every run would resolve again.
    File(
      p.join(o.root, '.dart_tool', 'package_config.json'),
    ).setLastModifiedSync(DateTime.now());
  }
  if (!o.check) {
    // One write run per checkout: two would share .dart_tool/mc_gen/.
    final lock = File(p.join(o.root, '.dart_tool', 'mc_gen.lock'));
    if (!_acquire(lock, err)) return 1;
    try {
      return await _generate(o.root, selected, o, out, err) ? 0 : 1;
    } finally {
      if (lock.existsSync()) lock.deleteSync();
    }
  }
  final tmp = Directory.systemTemp.createTempSync('mc-gen-check-');
  try {
    _copyTree(o.root, tmp.path, all);
    if (!await _generate(tmp.path, selected, o, out, err, quiet: true))
      return 1;
    final findings = <Finding>[];
    for (final pkg in selected) {
      findings.addAll(
        compare(
          pkg.dir,
          committedOutputs(p.join(tmp.path, pkg.dir)),
          committedOutputs(p.join(o.root, pkg.dir)),
        ),
      );
    }
    for (final f in findings) {
      out.writeln(f);
      if (f.kind == 'STALE' && o.verbose) {
        final r = Process.runSync('diff', [
          '-u',
          p.join(o.root, f.path),
          p.join(tmp.path, f.path),
        ]);
        out.writeln(
          const LineSplitter().convert('${r.stdout}').take(40).join('\n'),
        );
      }
    }
    final n = selected.length;
    if (findings.isEmpty) {
      out.writeln('GEN_CHECK ok packages=$n');
      return 0;
    }
    out
      ..writeln(
        'GEN_CHECK FAILED packages=$n stale=${findings.where((f) => f.kind == 'STALE').length} '
        'missing=${findings.where((f) => f.kind == 'MISSING').length} '
        'orphaned=${findings.where((f) => f.kind == 'ORPHAN').length}',
      )
      ..writeln(
        'Run tool/gen.sh ${o.all ? '--all' : o.packages.join(' ')} and commit the result.',
      );
    // Name what that run deletes, so nobody is surprised (a file with the
    // generated header counts as the tool's, whoever wrote it).
    final doomed = [
      for (final f in findings)
        if (f.kind == 'ORPHAN') f.path,
    ];
    if (doomed.isNotEmpty) {
      out.writeln('That run deletes ${doomed.length} file(s):');
      for (final d in doomed) {
        out.writeln('  $d');
      }
    }
    return 1;
  } finally {
    if (o.keepWork) {
      out.writeln('gen: kept ${tmp.path}');
    } else {
      tmp.deleteSync(recursive: true);
    }
  }
}

/// What `--check` copies: the root's pubspec and resolution, and each
/// member's pubspec, l10n.gen.yaml, BUILD.bazel, lib/ and test/ (every generator input
/// and output; nothing else is read).
void _copyTree(String from, String to, List<Package> all) {
  void copy(String rel) {
    final src = File(p.join(from, rel));
    if (!src.existsSync()) return;
    File(p.join(to, rel)).parent.createSync(recursive: true);
    src.copySync(p.join(to, rel));
  }

  copy('pubspec.yaml');
  copy('.dart_tool/package_config.json');
  copy('.dart_tool/package_graph.json');
  for (final pkg in all) {
    copy('${pkg.dir}/pubspec.yaml');
    copy('${pkg.dir}/l10n.gen.yaml');
    // The BDD suite's setup is the BUILD file's (bdd/suite.dart).
    copy('${pkg.dir}/BUILD.bazel');
    for (final sub in ['lib', 'test']) {
      for (final f in listFiles(p.join(from, pkg.dir, sub))) {
        // Goldens and fixtures are no generator's input.
        if (sub == 'test' && !f.endsWith('.dart') && !f.endsWith('.feature')) {
          continue;
        }
        copy('${pkg.dir}/$sub/$f');
      }
    }
  }
}

Future<bool> _generate(
  String root,
  List<Package> selected,
  GenOptions o,
  IOSink out,
  IOSink err, {
  bool quiet = false,
}) async {
  final cfg = p.join(root, '.dart_tool', 'package_config.json');
  if (!File(cfg).existsSync()) {
    err.writeln(
      'gen: $root has no .dart_tool/package_config.json (run `fvm dart pub get --offline` at the root; tool/gen.sh does)',
    );
    return false;
  }
  final ctx = _Context(
    root: root,
    options: o,
    rootConfig: loadPackageConfig(cfg),
    rootGraph: loadPackageGraph(
      p.join(root, '.dart_tool', 'package_graph.json'),
    ),
    work: p.join(root, '.dart_tool', 'mc_gen'),
    cache: p.join(o.root, '.dart_tool', 'mc_gen_cache'),
  );
  final all = loadWorkspace(root, extra: [for (final x in selected) x.dir]);
  final stepLib = all.where((x) => x.name == stepLibrary).firstOrNull;
  ctx.shared = stepLib == null ? const {} : sharedSteps(root, stepLib.dir);
  final work = [
    for (final pkg in selected)
      if (needsOf(p.join(root, pkg.dir)).any ||
          committedOutputs(p.join(root, pkg.dir)).isNotEmpty)
        pkg,
  ];
  var ok = true;
  // Ordered over the whole workspace (a chain through a package with
  // nothing to generate still orders its ends), then filtered to [work].
  for (final level in levels(all, work)) {
    final results = await _runPool(
      level,
      o.jobs,
      (pkg) => _generatePackage(ctx, pkg),
    );
    for (final (pkg, res) in results) {
      if (res.error != null) {
        err.writeln('gen: ${res.error}');
        ok = false;
        continue;
      }
      final pkgDir = p.join(root, pkg.dir);
      final unowned = [
        for (final path in committedOutputs(pkgDir).keys)
          if (!res.outputs!.containsKey(path) &&
              !provablyGenerated(pkgDir, path))
            path,
      ];
      if (unowned.isNotEmpty) {
        // Never deleted: a hand-written file that merely matches a pattern.
        for (final path in unowned) {
          err.writeln(
            'UNOWNED ${pkg.dir}/$path: looks generated (MC_GENERATED_DART) '
            'but no generator owns it; rename it or move it',
          );
        }
        ok = false;
        continue;
      }
      // T-0094 OPT 3: a hand-written BUILD file must list the split test
      // libraries the generated suite imports (buildgen's own files are
      // brought up to date by tool/gen.sh).
      final missing = suiteDepProblems(root, pkg.dir, res.outputs!);
      if (missing.isNotEmpty) {
        missing.forEach(err.writeln);
        ok = false;
      }
      final line = _apply(pkgDir, res.outputs!);
      if (!quiet) out.writeln('GEN ${pkg.dir}: $line');
    }
    if (!ok) return false;
  }
  return ok;
}

class _Context {
  _Context({
    required this.root,
    required this.options,
    required this.rootConfig,
    required this.rootGraph,
    required this.work,
    required this.cache,
  });

  final String root;
  final GenOptions options;
  final PackageConfig rootConfig;
  final Map<String, Map<String, Object?>> rootGraph;
  final String work;
  final String cache;
  Map<String, String> shared = const {};
  Toolchain? _main;
  Toolchain? _injectable;

  String get _repo => options.root;

  Toolchain get main => _main ??= Toolchain.load(
    'main',
    p.join(_repo, 'tool', 'build_runner_overlay'),
    'mc_build_runner_overlay',
    const [
      'freezed',
      'go_router_builder',
      'json_serializable',
      'retrofit_generator',
    ],
  );

  Toolchain get injectable => _injectable ??= Toolchain.load(
    'injectable',
    p.join(_repo, 'tool', 'build_runner_overlay', 'injectable'),
    'mc_build_runner_overlay_injectable',
    const ['injectable_generator'],
  );
}

class _Result {
  _Result.ok(this.outputs) : error = null;
  _Result.failed(this.error) : outputs = null;
  final Map<String, List<int>>? outputs;
  final String? error;
}

/// Runs [f] over [items], at most [jobs] at a time; results in [items]
/// order.
Future<List<(T, R)>> _runPool<T, R>(
  List<T> items,
  int jobs,
  Future<R> Function(T) f,
) async {
  final slots = List<R?>.filled(items.length, null);
  var next = 0;
  Future<void> worker() async {
    while (next < items.length) {
      final i = next++;
      slots[i] = await f(items[i]);
    }
  }

  await Future.wait([for (var w = 0; w < jobs; w++) worker()]);
  return [for (var i = 0; i < items.length; i++) (items[i], slots[i] as R)];
}

Future<_Result> _generatePackage(_Context ctx, Package pkg) async {
  final dir = p.join(ctx.root, pkg.dir);
  final needs = needsOf(dir);
  final work = p.join(ctx.work, pkg.name);
  final outputs = <String, List<int>>{};
  try {
    if (needs.l10n) {
      outputs.addAll(
        await generateL10n(
          root: ctx.root,
          pkg: pkg,
          dir: p.join(work, 'l10n'),
          flutter: ctx.options.flutter,
        ),
      );
    }
    // The Dart sources as the generators see them: the hand-written files
    // of lib/ and test/ (a test may have a freezed part) and what this run
    // generated so far.
    Map<String, List<int>> sourceView() => {
      for (final sub in const ['lib', 'test'])
        for (final f in listFiles(p.join(dir, sub)))
          if (f.endsWith('.dart') && !isGenerated('$sub/$f'))
            '$sub/$f': File(p.join(dir, sub, f)).readAsBytesSync(),
      for (final e in outputs.entries)
        if (e.key.startsWith('lib/')) e.key: e.value,
    };
    final pubspec = File(p.join(dir, 'pubspec.yaml')).readAsStringSync();
    for (final (wanted, toolchain, keep) in [
      (
        needs.buildRunner,
        () => ctx.main,
        (String f) => !f.endsWith('.config.dart'),
      ),
      (
        needs.injectable,
        () => ctx.injectable,
        (String f) => f.endsWith('.config.dart'),
      ),
    ]) {
      if (!wanted) continue;
      final tool = toolchain();
      final o = p.join(work, tool.name);
      // injectable sees lib/ only: a registration in a test must never reach
      // the package's config.
      final view = {
        for (final e in sourceView().entries)
          if (tool != ctx.injectable || e.key.startsWith('lib/'))
            e.key: e.value,
      };
      writeOverlay(
        dir: o,
        pkg: pkg,
        pubspec: pubspec,
        sources: view,
        rootConfig: ctx.rootConfig,
        rootGraph: ctx.rootGraph,
        tool: tool,
      );
      await runBuildRunner(
        dir: o,
        tool: tool,
        dart: ctx.options.dart,
        entrypointCache: ctx.cache,
        label: pkg.dir,
      );
      final rejected = <String>[];
      for (final sub in const ['lib', 'test']) {
        for (final f in listFiles(p.join(o, sub))) {
          final rel = '$sub/$f';
          if (view.containsKey(rel)) continue;
          if (isGenerated(rel) && keep(rel)) {
            outputs[rel] = File(p.join(o, rel)).readAsBytesSync();
          } else if (rel.endsWith('.dart')) {
            // A generator wrote it, but no pattern places it (an
            // @InjectableInit outside lib/src/di/): never dropped silently.
            rejected.add(rel);
          }
        }
      }
      if (rejected.isNotEmpty) {
        throw GenError(
          '${pkg.dir}: ${tool.name} generated ${rejected.join(', ')}, outside '
          'the generated-file patterns (MC_GENERATED_DART); move its input '
          '(for injectable, the @InjectableInit file belongs in lib/src/di/)',
        );
      }
    }
    if (needs.bdd) {
      outputs.addAll(generateBdd(root: ctx.root, pkg: pkg, shared: ctx.shared));
    }
    return _Result.ok(outputs);
  } on GenError catch (e) {
    return _Result.failed(e.message);
  } on BddGenerationError catch (e) {
    return _Result.failed('BDD generation failed:\n${e.message}');
  }
}

/// Writes [outputs] into [pkgDir] and deletes generated files no generator
/// produced; returns the summary line.
String _apply(String pkgDir, Map<String, List<int>> outputs) {
  var wrote = 0;
  var same = 0;
  var removed = 0;
  final committed = committedOutputs(pkgDir);
  for (final MapEntry(key: path, value: bytes) in outputs.entries) {
    final old = committed[path];
    if (old != null && _same(old, bytes)) {
      same++;
      continue;
    }
    File(p.join(pkgDir, path))
      ..parent.createSync(recursive: true)
      ..writeAsBytesSync(bytes);
    wrote++;
  }
  for (final path in committed.keys) {
    if (!outputs.containsKey(path)) {
      File(p.join(pkgDir, path)).deleteSync();
      removed++;
    }
  }
  return 'wrote $wrote, unchanged $same, removed $removed';
}

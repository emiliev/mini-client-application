// `tool/gen.sh --check --since <ref>` (T-0087, P-139 a): the packages whose
// generated code can have gone stale since <ref>, so a wave checks those
// rather than the whole tree. A package is selected when any file in it
// changed (an input or a generated file: both are under the package) since
// <ref> (committed, staged, unstaged or untracked), and so is every package
// that depends on a selected one, through dependencies and
// dev_dependencies, transitively: the generators of a dependent read its
// dependencies' types. A change to the generation itself (tool/gen,
// tool/gen.sh, tool/build_runner_overlay, the SDK pin, pubspec.lock) can
// change every output, so it selects everything.

import 'dart:io';

import 'workspace.dart';

/// What `--since` checks, and why.
class SinceSelection {
  SinceSelection(this.packages, {this.fullBecause, this.changed = const []});

  /// In workspace order.
  final List<Package> packages;

  /// The changed path that made it check everything, or null.
  final String? fullBecause;

  /// The packages with a changed file (before adding their dependents).
  final List<Package> changed;
}

/// Paths whose change can change every generated file.
bool changesTheGeneration(String path) =>
    path == 'tool/gen.sh' ||
    path == 'pubspec.lock' ||
    path == '.fvmrc' ||
    path.startsWith('tool/gen/') ||
    path.startsWith('tool/build_runner_overlay/');

/// The files of [root] that differ from [ref]: committed since it, staged,
/// unstaged and untracked (not ignored). Throws [StateError] when git fails
/// (an unknown ref, not a checkout).
List<String> changedSince(String root, String ref) {
  List<String> git(List<String> args) {
    final r = Process.runSync('git', ['-C', root, ...args]);
    if (r.exitCode != 0) {
      throw StateError('git ${args.join(' ')} failed: ${r.stderr}'.trim());
    }
    return [
      for (final l in (r.stdout as String).split('\n'))
        if (l.trim().isNotEmpty) l.trim(),
    ];
  }

  return {
    // --no-renames: a file moved between packages is listed under both
    // paths, so the package it left (which may now hold stale or orphaned
    // generated files) is checked too.
    ...git(['diff', '--no-renames', '--name-only', ref, '--']),
    ...git(['ls-files', '--others', '--exclude-standard']),
  }.toList()..sort();
}

/// The selection for the files [changed] of a workspace [all].
SinceSelection selectSince(List<Package> all, List<String> changed) {
  for (final f in changed) {
    if (changesTheGeneration(f)) {
      return SinceSelection(all, fullBecause: f);
    }
  }
  final byDir = [...all]..sort((a, b) => b.dir.length.compareTo(a.dir.length));
  final touched = <String>{};
  for (final f in changed) {
    for (final pkg in byDir) {
      if (f.startsWith('${pkg.dir}/')) {
        touched.add(pkg.name);
        break;
      }
    }
  }
  // Every package that depends on a touched one, transitively.
  final dependents = <String, Set<String>>{};
  for (final x in all) {
    for (final d in {...x.deps, ...x.devDeps}) {
      dependents.putIfAbsent(d, () => {}).add(x.name);
    }
  }
  final selected = <String>{};
  final stack = [...touched];
  while (stack.isNotEmpty) {
    final n = stack.removeLast();
    if (!selected.add(n)) continue;
    stack.addAll(dependents[n] ?? const {});
  }
  return SinceSelection(
    [
      for (final x in all)
        if (selected.contains(x.name)) x,
    ],
    changed: [
      for (final x in all)
        if (touched.contains(x.name)) x,
    ],
  );
}

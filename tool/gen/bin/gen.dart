// Run through tool/gen.sh (it pins the SDK and resolves the toolchains).
import 'dart:io';

import 'package:mc_gen/src/bdd/bdd_generator.dart';
import 'package:mc_gen/src/bdd/scaffold.dart';
import 'package:mc_gen/src/bdd/suite.dart';
import 'package:mc_gen/src/gen.dart';
import 'package:mc_gen/src/workspace.dart';
import 'package:path/path.dart' as p;

const _usage = '''
usage: tool/gen.sh [--check] [-v] [--jobs N] (--all | <package dir>...)
       tool/gen.sh --check --since <git ref>
       tool/gen.sh --scaffold <package dir>...

  <package dir>  a workspace member (feature/characters/characters_list)
  --all          every workspace member
  --check        regenerate in a temporary copy and fail naming every stale,
                 missing or orphaned generated file; writes nothing
  --since REF    with --check: only the packages with a file changed since
                 REF and every package that depends on them; a change to the
                 generation itself (tool/gen, tool/build_runner_overlay,
                 pubspec.lock, .fvmrc) checks all
  -v             with --check: show the first lines of each stale file's diff
  --jobs N       packages generated at once (default: cores / 2)
  --scaffold     write a stub for every step of the package's .feature
                 files that no step file defines (never overwrites)
''';

Future<void> main(List<String> args) async {
  final root = Platform.environment['MC_GEN_ROOT'] ?? Directory.current.path;
  var all = false;
  var check = false;
  var verbose = false;
  var keep = false;
  var scaffold = false;
  String? since;
  var jobs = (Platform.numberOfProcessors / 2).ceil();
  final packages = <String>[];
  for (var i = 0; i < args.length; i++) {
    final a = args[i];
    switch (a) {
      case '--all':
        all = true;
      case '--check':
        check = true;
      case '-v':
        verbose = true;
      case '--keep-work':
        keep = true;
      case '--scaffold':
        scaffold = true;
      case '--since':
        since = i + 1 < args.length ? args[++i] : null;
        if (since == null) {
          stderr.write(_usage);
          exitCode = 2;
          return;
        }
      case '--jobs':
        jobs = int.tryParse(i + 1 < args.length ? args[++i] : '') ?? 0;
        if (jobs < 1) {
          stderr.write(_usage);
          exitCode = 2;
          return;
        }
      case '-h' || '--help':
        stdout.write(_usage);
        return;
      default:
        if (a.startsWith('-')) {
          stderr.write('gen: unknown option $a\n$_usage');
          exitCode = 2;
          return;
        }
        packages.add(a);
    }
  }
  if (scaffold) {
    exitCode = _scaffold(root, packages);
    return;
  }
  if (since != null && (!check || all || packages.isNotEmpty)) {
    stderr.write('gen: --since goes with --check alone\n$_usage');
    exitCode = 2;
    return;
  }
  if (since == null && all == packages.isNotEmpty) {
    stderr.write(_usage);
    exitCode = 2;
    return;
  }
  // The pinned SDK: this Dart is `<flutter>/bin/cache/dart-sdk/bin/dart`.
  final dart = Platform.resolvedExecutable;
  final flutter =
      Platform.environment['MC_GEN_FLUTTER'] ??
      p.join(
        p.dirname(p.dirname(p.dirname(p.dirname(p.dirname(dart))))),
        'bin',
        'flutter',
      );
  exitCode = await runGen(
    GenOptions(
      root: root,
      dart: dart,
      flutter: flutter,
      packages: packages,
      all: all,
      check: check,
      jobs: jobs,
      verbose: verbose,
      keepWork: keep,
      since: since,
    ),
  );
}

int _scaffold(String root, List<String> dirs) {
  if (dirs.isEmpty) {
    stderr.write(_usage);
    return 2;
  }
  final ws = loadWorkspace(root);
  final steps = ws.where((x) => x.name == stepLibrary).firstOrNull;
  final shared = steps == null
      ? <String, String>{}
      : sharedSteps(root, steps.dir);
  for (final d in dirs) {
    final dir = d
        .replaceFirst(RegExp(r'^//'), '')
        .replaceFirst(RegExp(r'/+$'), '');
    final pkg = ws.where((x) => x.dir == dir).firstOrNull;
    if (pkg == null) {
      stderr.writeln('gen: $d is not a workspace member');
      return 2;
    }
    try {
      final written = scaffoldPackage(
        workspace: root,
        packageDir: pkg.dir,
        package: pkg.name,
        sharedSteps: shared,
        // The generator's options minus the test file's headers (stubs
        // import only flutter_test).
        config: {'dataTableImport': bddConfig['dataTableImport']},
        languageVersion: pkg.languageVersion,
      );
      stdout.writeln(
        written.isEmpty
            ? 'scaffold: ${pkg.dir}: every step is defined'
            : written.map((w) => 'scaffold: wrote $w').join('\n'),
      );
    } on BddGenerationError catch (e) {
      stderr.writeln('scaffold: $e');
      return 1;
    }
  }
  return 0;
}

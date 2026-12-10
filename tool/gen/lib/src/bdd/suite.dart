// A package's BDD tests: one `<stem>_test.dart` per `test/feature/*.feature`
// and one `test/feature/bdd_test_main.dart` that runs them all (one test
// target per package, plan 05 KD6). This is what the retired Bazel macro
// `mc_bdd_tests` (tool/bazel/defs.bzl) and rules_dart's `bdd_feature_test` /
// `bdd_suite_main` did (patch 0003), with the same inputs and options, so the
// bytes are the same.

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import '../workspace.dart';
import 'bdd_generator.dart';

/// The shared step library: its `lib/<group>/<step>.dart` files are steps
/// (`lib/src/` and the files directly in `lib/` are not), each imported by
/// its own URI, so a suite depends on the steps it uses only (T-0094 OPT 3:
/// each step is its own Bazel target).
const stepLibrary = 'mc_test_steps';

/// Every scenario runs as `mcTestWidgets`, which moves `T-XXXX-ACn` /
/// `MC-...` tags into the test name (plan 05 KD4).
const bddConfig = <String, Object?>{
  'testMethodName': 'mcTestWidgets',
  'customHeaders': [
    "import 'package:flutter_test/flutter_test.dart';",
    "import 'package:mc_test_utils/session.dart';",
  ],
  'dataTableImport': 'package:mc_test_steps/data_table.dart',
};

/// The step index of [stepLibraryDir] (root-relative): file name -> URI.
Map<String, String> sharedSteps(String root, String stepLibraryDir) {
  final lib = p.join(root, stepLibraryDir, 'lib');
  final uris = <String, String>{};
  for (final f in listFiles(lib)) {
    final parts = p.posix.split(f);
    if (parts.first == 'src' || !f.endsWith('.dart')) continue;
    if (parts.length > 2) {
      throw BddGenerationError(
        '$stepLibraryDir/lib/$f: a step is lib/<group>/<step>.dart; '
        'move it up to its group (one Bazel target per step file)',
      );
    }
    if (parts.length != 2) continue;
    final name = parts.last;
    final other = uris[name];
    if (other != null) {
      throw BddGenerationError(
        '$stepLibraryDir: two steps named $name ($other and '
        'package:$stepLibrary/$f); a step name names one file',
      );
    }
    uris[name] = 'package:$stepLibrary/$f';
  }
  return {for (final n in uris.keys.toList()..sort()) n: uris[n]!};
}

/// Generates [pkg]'s BDD tests; returns path inside the package -> bytes.
Map<String, List<int>> generateBdd({
  required String root,
  required Package pkg,
  required Map<String, String> shared,
}) {
  final dir = p.join(root, pkg.dir);
  final features = [
    for (final f in listFiles(p.join(dir, 'test', 'feature')))
      if (!f.contains('/') && f.endsWith('.feature')) 'test/feature/$f',
  ];
  // The step files the macro staged: test/feature/step/**, test/feature/util/*.
  final steps = [
    for (final f in listFiles(p.join(dir, 'test', 'feature')))
      if (f.endsWith('.dart') &&
          (f.startsWith('step/') ||
              (f.startsWith('util/') && !f.substring(5).contains('/'))))
        'test/feature/$f',
  ];
  final out = <String, List<int>>{};
  final tests = <String>[];
  final errors = <String>[];
  for (final feature in features) {
    final test =
        '${feature.substring(0, feature.length - '.feature'.length)}_test.dart';
    try {
      out[test] = utf8.encode(
        generateFeatureTest(
          input: File(p.join(dir, feature)).readAsStringSync(),
          inputAsset: feature,
          package: pkg.name,
          localSteps: steps,
          sharedSteps: shared,
          config: bddConfig,
          languageVersion: pkg.languageVersion,
        ),
      );
      tests.add(test);
    } on BddGenerationError catch (e) {
      errors.add('${pkg.dir}/${e.message}');
    }
  }
  if (errors.isNotEmpty) {
    throw BddGenerationError(errors.join('\n'));
  }
  out['test/feature/bdd_test_main.dart'] = utf8.encode(
    suiteMain(
      label: '@@//${pkg.dir}:bdd_test_main',
      outDir: 'test/feature',
      tests: tests,
      setup: setupFile(dir),
    ),
  );
  return out;
}

/// `bddSetUpAll` as the suite main may call it: `void`, `Future<void>` or
/// `FutureOr<void>` (`setUpAll` takes any of them).
final setupFunctionRe = RegExp(
  r'(^|[\s;}])(void|Future<void>|FutureOr<void>)\s+bddSetUpAll\s*\(',
  multiLine: true,
);

/// The setup file the suite main calls `bddSetUpAll` of, as a path inside
/// the package, or null.
///
/// The package's BUILD file decides, so the main and the Bazel target agree
/// by construction: the `setup` of its `mc_bdd_tests(...)` (none: no
/// setup). Without a BUILD file that calls `mc_bdd_tests` (a module `mcgen
/// gen` has just written, before `mcgen buildgen`), the one file under
/// `test/feature/` that defines `bddSetUpAll`.
String? setupFile(String pkgDir) {
  final build = File(p.join(pkgDir, 'BUILD.bazel'));
  final text = build.existsSync() ? build.readAsStringSync() : '';
  final call = RegExp(
    r'^mc_bdd_tests\((.*?)^\)',
    multiLine: true,
    dotAll: true,
  ).firstMatch(text);
  if (call != null) {
    final declared = RegExp(
      r'''^\s*setup\s*=\s*"([^"]+)"''',
      multiLine: true,
    ).firstMatch(call[1]!)?[1];
    if (declared == null) return null;
    final f = File(p.join(pkgDir, declared));
    if (!declared.startsWith('test/feature/') || !f.existsSync()) {
      throw BddGenerationError(
        '$pkgDir/BUILD.bazel: mc_bdd_tests(setup = "$declared") is not a file '
        'under test/feature/',
      );
    }
    if (!setupFunctionRe.hasMatch(f.readAsStringSync())) {
      throw BddGenerationError(
        '$pkgDir/$declared: mc_bdd_tests names it as setup, but it defines no '
        '`void`, `Future<void>` or `FutureOr<void>` bddSetUpAll()',
      );
    }
    return declared;
  }
  final found = <String>[
    for (final f in listFiles(p.join(pkgDir, 'test', 'feature')))
      if (f.endsWith('.dart') &&
          !isGenerated('test/feature/$f') &&
          setupFunctionRe.hasMatch(
            File(p.join(pkgDir, 'test', 'feature', f)).readAsStringSync(),
          ))
        'test/feature/$f',
  ];
  if (found.length > 1) {
    throw BddGenerationError(
      '$pkgDir: ${found.join(' and ')} both define bddSetUpAll; keep one',
    );
  }
  return found.firstOrNull;
}

/// The suite entry file, as `bdd_suite_main` wrote it. [tests] and [setup]
/// are paths inside the package; imports are relative to [outDir].
String suiteMain({
  required String label,
  required String outDir,
  required List<String> tests,
  String? setup,
  String setupFunction = 'bddSetUpAll',
}) {
  String relTo(String path) => p.posix.relative(path, from: outDir);
  String stem(String path) {
    var s = p.posix.basenameWithoutExtension(path);
    if (s.endsWith('_test')) s = s.substring(0, s.length - '_test'.length);
    return s;
  }

  final sorted = [...tests]..sort();
  final lines = <String>[
    '// GENERATED CODE - DO NOT MODIFY BY HAND (bdd_suite_main $label)',
    '// ignore_for_file: type=lint',
    "import 'package:flutter_test/flutter_test.dart';",
    if (setup != null) "import '${relTo(setup)}' as bdd_setup;",
    for (var i = 0; i < sorted.length; i++)
      "import '${relTo(sorted[i])}' as t$i;",
    '',
    'void main() {',
    if (setup != null) '  setUpAll(bdd_setup.$setupFunction);',
    for (var i = 0; i < sorted.length; i++)
      "  group('${stem(sorted[i])}', t$i.main);",
    '}',
  ];
  return '${lines.join('\n')}\n';
}

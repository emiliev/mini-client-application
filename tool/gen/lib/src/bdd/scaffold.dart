/// The non-hermetic half of the BDD support: writes stubs for steps that no
/// file defines, the way stock bdd_widget_test does on `build_runner build`.
/// Never part of generation: run it with `tool/gen.sh --scaffold <package>`.
library;

import 'dart:io';

import 'package:mc_gen/src/bdd/bdd_generator.dart';
import 'package:path/path.dart' as p;

/// Reads `bdd_step_index` files (the same ones `bdd_feature_test` gets), so
/// the scaffold and the build agree on which steps are shared.
Map<String, String> readStepIndexes(Iterable<String> paths) =>
    mergeStepIndexes({for (final f in paths) f: File(f).readAsStringSync()});

/// The `<major>.<minor>` of the `sdk:` lower bound in [pubspec], or null.
String? languageVersionOf(String pubspec) => RegExp(
  r'''^\s+sdk:\s*['"]?(?:\^|>=)?\s*(\d+\.\d+)''',
  multiLine: true,
).firstMatch(pubspec)?.group(1);

/// Writes a stub for every missing step of every `.feature` directly in
/// `<packageDir>/<featureDir>` (the files `glob(["<featureDir>/*.feature"])`
/// gives a BDD test target) and returns the workspace-relative paths
/// written. Existing files are never touched.
List<String> scaffoldPackage({
  required String workspace,
  required String packageDir,
  required String package,
  required Map<String, String> sharedSteps,
  String featureDir = 'test/feature',
  Map<String, Object?> config = const {},
  String languageVersion = '3.0',
}) {
  final String root = p.join(workspace, packageDir);
  final features = Directory(p.join(root, featureDir));
  if (!features.existsSync()) {
    throw BddGenerationError('no $featureDir in $packageDir');
  }
  String asset(FileSystemEntity f) =>
      p.posix.joinAll(p.split(p.relative(f.path, from: root)));
  final List<String> featureFiles = [
    for (final f in features.listSync())
      if (f is File && f.path.endsWith('.feature')) asset(f),
  ]..sort();
  final List<String> dartFiles = [
    for (final f in features.listSync(recursive: true))
      if (f is File && f.path.endsWith('.dart')) asset(f),
  ];
  final written = <String>[];
  for (final feature in featureFiles) {
    final List<({String asset, String content})> stubs = missingStepStubs(
      input: File(p.join(root, feature)).readAsStringSync(),
      inputAsset: feature,
      package: package,
      localSteps: [
        ...dartFiles,
        ...written.map((w) => p.posix.relative(w, from: packageDir)),
      ],
      sharedSteps: sharedSteps,
      config: config,
      languageVersion: languageVersion,
    );
    for (final stub in stubs) {
      final file = File(p.join(root, stub.asset));
      if (file.existsSync()) {
        continue;
      }
      file
        ..createSync(recursive: true)
        ..writeAsStringSync(stub.content);
      written.add(p.posix.join(packageDir, stub.asset));
    }
  }
  return written;
}

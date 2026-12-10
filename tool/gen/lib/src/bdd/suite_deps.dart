// The BDD suite's deps on the split test libraries (T-0094 OPT 3).
//
// Each shared step and each test utility is its own Bazel target
// (`//utility/mc_test_steps:<step>`, `//utility/mc_test_utils:<library>`),
// and `mc_bdd_tests` adds neither. So the suite must list the ones its
// generated tests import. For a BUILD file `mcgen buildgen` owns (every
// feature package, every generated wiring group) tool/gen.sh runs buildgen
// after generating; for a hand-written one this check names what is missing.

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

/// The split packages and their directories (buildgen's `splitPackages`).
const splitPackageDirs = {
  'mc_test_steps': 'utility/mc_test_steps',
  'mc_test_utils': 'utility/mc_test_utils',
};

final RegExp _import = RegExp(
  r"""^import '(package:([a-z_]+)/([^']+))'""",
  multiLine: true,
);

/// Whether `mcgen buildgen` writes [pkgDir]'s BUILD file (absolute path):
/// a feature package, or a wiring group `mcgen wire` generates.
bool buildgenOwned(String root, String pkgDir) {
  final rel = p.posix.joinAll(p.split(p.relative(pkgDir, from: root)));
  return rel.startsWith('feature/') ||
      File(p.join(pkgDir, '.mcgen', 'wire.json')).existsSync();
}

/// The target of a `package:` URI of a split package, or null.
String? splitLabel(String package, String path) {
  final dir = splitPackageDirs[package];
  if (dir == null || !path.endsWith('.dart')) return null;
  final stem = p.posix.basenameWithoutExtension(path);
  return stem == package ? '//$dir' : '//$dir:$stem';
}

/// The text that can name the suite's deps: the `mc_bdd_tests(...)` call and
/// the list variables it names (`_TEST_DEPS = [...]`), transitively.
String suiteDepsText(String buildText) {
  final call = RegExp(
    r'^mc_bdd_tests\((.*?)^\)',
    multiLine: true,
    dotAll: true,
  ).firstMatch(buildText)?[0];
  if (call == null) return '';
  final b = StringBuffer(call);
  final seen = <String>{};
  final todo = [call];
  while (todo.isNotEmpty) {
    for (final m in RegExp(
      r'\b(_[A-Z][A-Z0-9_]*)\b',
    ).allMatches(todo.removeLast())) {
      final name = m[1]!;
      if (!seen.add(name)) continue;
      final def = RegExp(
        '^${RegExp.escape(name)} = (.*?)^\\]',
        multiLine: true,
        dotAll: true,
      ).firstMatch(buildText)?[0];
      if (def != null) {
        b.write('\n$def');
        todo.add(def);
      }
    }
  }
  return '$b';
}

/// For each split-library label the generated BDD tests in [outputs] (path
/// inside the package -> bytes) import and the suite's deps in [buildText]
/// do not name, the test files that import it, sorted.
Map<String, List<String>> missingSuiteDeps(
  String buildText,
  Map<String, List<int>> outputs,
) {
  final deps = suiteDepsText(buildText);
  final out = <String, Set<String>>{};
  for (final MapEntry(key: path, value: bytes) in outputs.entries) {
    if (!RegExp(r'^test/feature/[^/]+_test\.dart$').hasMatch(path)) continue;
    for (final m in _import.allMatches(utf8.decode(bytes))) {
      final label = splitLabel(m[2]!, m[3]!);
      if (label == null || deps.contains('"$label"')) continue;
      out.putIfAbsent(label, () => {}).add(path);
    }
  }
  return {
    for (final l in out.keys.toList()..sort()) l: out[l]!.toList()..sort(),
  };
}

/// The error lines for [pkgDirRel]'s hand-written BUILD file, or none.
List<String> suiteDepProblems(
  String root,
  String pkgDirRel,
  Map<String, List<int>> outputs,
) {
  final pkgDir = p.join(root, pkgDirRel);
  if (buildgenOwned(root, pkgDir)) return const [];
  final build = File(p.join(pkgDir, 'BUILD.bazel'));
  if (!build.existsSync()) return const [];
  final text = build.readAsStringSync();
  if (!text.contains('mc_bdd_tests(')) return const [];
  return [
    for (final MapEntry(key: label, value: files) in missingSuiteDeps(
      text,
      outputs,
    ).entries)
      'MISSING_DEP $pkgDirRel/BUILD.bazel: add "$label" to the deps of '
          'mc_bdd_tests(name = "bdd_test") (imported by ${files.join(', ')}; '
          'the BUILD file is hand-written, so mcgen buildgen does not add it)',
  ];
}

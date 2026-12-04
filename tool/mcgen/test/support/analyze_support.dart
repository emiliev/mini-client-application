// Shared by the tests that run `mcgen gen` with its analysis on (T-0080,
// P-129): a throwaway module is written in a temp root that borrows the
// repo's resolved workspace, and removed again with its overlay.

import 'dart:convert';
import 'dart:io';

import 'package:mcgen/mcgen.dart';
import 'package:path/path.dart' as p;

import 'package:test/test.dart';

import 'support.dart';

/// An archetype with its lint switched off: the stand-in for a lint gap. What
/// it generates is whatever the emitter writes for a spec lint would have
/// refused, and only the analyzer can catch it.
class UnlintedArchetype extends Archetype {
  const UnlintedArchetype(this.inner);

  final Archetype inner;

  @override
  String get name => inner.name;

  @override
  Set<Tier> get tiers => inner.tiers;

  @override
  List<Diagnostic> lint(ModuleSpec spec) => const [];

  @override
  void emit(EmitContext ctx) => inner.emit(ctx);
}

Map<String, Archetype> get unlintedArchetypes => {
  for (final e in archetypes.entries) e.key: UnlintedArchetype(e.value),
};

/// The fixture [fixture]'s spec with the module renamed to [module] (every
/// occurrence), then [edit] applied.
String specOf(
  String fixture,
  String module, {
  String Function(String)? edit,
}) {
  final text = readFixture('$fixture/mcgen.yaml').replaceAll(fixture, module);
  return edit == null ? text : edit(text);
}

class GenInRepo {
  GenInRepo(this.code, this.out, this.err);

  final int code;
  final String out;
  final String err;

  @override
  String toString() => 'exit $code\n--- out\n$out--- err\n$err';
}

/// Writes [spec] as `feature/zz_probe/<module>/mcgen.yaml` in a temp root and
/// runs `mcgen gen <module> [extra]` there, with the registry's archetypes or
/// [unlinted] ones. The temp root borrows what the analysis needs from the
/// repo (its resolved workspace, with absolute paths; `utility/`; the
/// generator toolchain; the shared overlay cache), so that nothing is written
/// where the tests that scan the repo can see it. The module's overlay is
/// removed after the test.
GenInRepo genInRepo(
  String module,
  String spec, {
  bool unlinted = false,
  List<String> extra = const [],
}) {
  final root = tempRoot('an-$module');
  final cache = Directory(p.join(repoRoot, '.dart_tool', 'mcgen_analyze'))
    ..createSync(recursive: true);
  addTearDown(() {
    root.deleteSync(recursive: true);
    final overlay = Directory(p.join(cache.path, module));
    if (overlay.existsSync()) overlay.deleteSync(recursive: true);
  });
  final repoTool = p.join(repoRoot, '.dart_tool');
  final tool = Directory(p.join(root.path, '.dart_tool'))..createSync();
  final config = jsonDecode(
    File(p.join(repoTool, 'package_config.json')).readAsStringSync(),
  ) as Map<String, Object?>;
  // `utility/` is linked into the temp root, so its packages stay relative
  // (first-party to the analysis); the rest points at the repo.
  for (final pkg
      in (config['packages']! as List).cast<Map<String, Object?>>()) {
    final abs = p.normalize(
      p.join(repoTool, Uri.parse(pkg['rootUri']! as String).toFilePath()),
    );
    if (!p.isWithin(p.join(repoRoot, 'utility'), abs)) {
      pkg['rootUri'] = p.toUri(abs).toString();
    }
  }
  File(p.join(tool.path, 'package_config.json'))
      .writeAsStringSync(jsonEncode(config));
  File(p.join(repoTool, 'package_graph.json'))
      .copySync(p.join(tool.path, 'package_graph.json'));
  Link(p.join(tool.path, 'mcgen_analyze')).createSync(cache.path);
  Link(p.join(root.path, 'utility')).createSync(p.join(repoRoot, 'utility'));
  Directory(p.join(root.path, 'tool')).createSync();
  Link(p.join(root.path, 'tool', 'build_runner_overlay')).createSync(
    p.join(repoRoot, 'tool', 'build_runner_overlay'),
  );
  File(p.join(root.path, 'analysis_options.yaml')).writeAsStringSync(
    File(p.join(repoRoot, 'analysis_options.yaml')).readAsStringSync(),
  );
  final dir = Directory(p.join(root.path, 'feature', 'zz_probe', module))
    ..createSync(recursive: true);
  File(p.join(dir.path, 'mcgen.yaml')).writeAsStringSync(spec);
  final out = StringBuffer();
  final err = StringBuffer();
  final code = runMcgen(
    ['gen', '--root', root.path, ...extra, module],
    out: out,
    err: err,
    cwd: root.path,
    archetypes: unlinted ? unlintedArchetypes : null,
  );
  return GenInRepo(code, '$out', '$err');
}

/// The `dart test` tag of the tests that run the stock code generators through
/// tool/build_runner_overlay. CI excludes it (ADR-0019, T-0092); the local gate
/// runs it and refuses a skip. Declared in dart_test.yaml.
const generatorsTag = 'generators';

/// Whether the repo has what the analysis needs (a resolved workspace).
final bool canAnalyzeRepo = File(
  p.join(repoRoot, '.dart_tool', 'package_config.json'),
).existsSync();

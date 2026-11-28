// Shared by the tests that run `mcgen gen` with its analysis on (T-0080,
// P-129): a throwaway module is written under the repo's `feature/zz_probe/`
// (the analysis needs the resolved workspace, which only the repo has) and
// removed again with its overlay.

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

/// Writes [spec] as `feature/zz_probe/<module>/mcgen.yaml` in the repo and
/// runs `mcgen gen <module> [extra]` there, with the registry's archetypes or
/// [unlinted] ones. The module and its analysis overlay are removed after the
/// test.
GenInRepo genInRepo(
  String module,
  String spec, {
  bool unlinted = false,
  List<String> extra = const [],
}) {
  final dir = Directory(p.join(repoRoot, 'feature', 'zz_probe', module));
  final overlay = Directory(
    p.join(repoRoot, '.dart_tool', 'mcgen_analyze', module),
  );
  // `mcgen gen` scans the tree, and the test files run in parallel: one
  // throwaway module at a time, across processes.
  final lock = File(p.join(repoRoot, '.dart_tool', 'mcgen_test.lock'));
  while (true) {
    try {
      lock.createSync(exclusive: true);
      break;
    } on FileSystemException {
      sleep(const Duration(milliseconds: 100));
    }
  }
  try {
    dir.createSync(recursive: true);
    File(p.join(dir.path, 'mcgen.yaml')).writeAsStringSync(spec);
    final out = StringBuffer();
    final err = StringBuffer();
    final code = runMcgen(
      ['gen', '--root', repoRoot, ...extra, module],
      out: out,
      err: err,
      cwd: repoRoot,
      archetypes: unlinted ? unlintedArchetypes : null,
    );
    return GenInRepo(code, '$out', '$err');
  } finally {
    if (dir.existsSync()) dir.deleteSync(recursive: true);
    if (overlay.existsSync()) overlay.deleteSync(recursive: true);
    final parent = dir.parent;
    if (parent.existsSync() && parent.listSync().isEmpty) parent.deleteSync();
    if (lock.existsSync()) lock.deleteSync();
  }
}

/// Whether the repo has what the analysis needs (a resolved workspace).
final bool canAnalyzeRepo = File(
  p.join(repoRoot, '.dart_tool', 'package_config.json'),
).existsSync();

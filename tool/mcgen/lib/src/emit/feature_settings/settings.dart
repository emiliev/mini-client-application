// settings: the ST archetype (P2-05, T-0077). Its exemplars are
// feature/settings/settings_appearance and feature/settings/settings_home;
// `mcgen gen <module> --check` is the round-trip golden for each (plan 02
// KD1, ADR-0017). A module with `options.skeleton` also gets a first write of
// its own files (a page of choices, or an index): the probes carry the
// generalisation proof (tool/mcgen/tool/T-0077-AC3_st_probe.sh).

import 'package:mcgen/src/core/archetype.dart';
import 'package:mcgen/src/core/diagnostics.dart';
import 'package:mcgen/src/core/emit.dart';
import 'package:mcgen/src/core/spec/spec.dart';
import 'package:mcgen/src/emit/feature_settings/flow.dart';
import 'package:mcgen/src/emit/feature_settings/model.dart';
import 'package:mcgen/src/emit/feature_settings/package.dart';
import 'package:mcgen/src/emit/feature_settings/skeleton.dart';
import 'package:mcgen/src/emit/feature_settings/tests.dart';
import 'package:mcgen/src/emit/feature_settings/text.dart';

class SettingsArchetype extends Archetype {
  const SettingsArchetype();

  @override
  String get name => 'settings';

  @override
  Set<Tier> get tiers => const {Tier.feature};

  @override
  List<Diagnostic> lint(ModuleSpec spec) => StModel.lint(spec);

  @override
  void emit(EmitContext context) {
    final m = StModel.parse(context.spec);
    final ctx = Out(context);
    emitFlow(ctx, m);
    if (m.kind != null) emitSkeleton(ctx, m);
    emitTests(ctx, m);
    // The packages the generated files import, read back from what was
    // emitted (`lib/` and `test/` apart), so pubspec.yaml needs no list of
    // its own beyond what the owned files use (`deps`, `dev_deps`).
    emitPackage(
      ctx,
      m,
      libSources: ctx.texts((p) => p.startsWith('lib/')),
      testSources: ctx.texts((p) => p.startsWith('test/')),
    );
    final unused = m.unusedProse;
    if (unused.isNotEmpty) {
      throw StateError(
        'options.prose has slot(s) no template uses: ${unused.join(', ')}',
      );
    }
  }
}

// interactive: the IX archetype (P2-07, T-0078). Its only exemplar is
// feature/trivia/trivia_quiz; `mcgen gen trivia_quiz --check` is the
// round-trip golden (plan 02 KD1, ADR-0017). Two throwaway probes with other
// engines (tool/mcgen/tool/T-0078-AC3_ix_probe.sh) carry the generalisation
// proof.

import 'package:mcgen/src/core/archetype.dart';
import 'package:mcgen/src/core/diagnostics.dart';
import 'package:mcgen/src/core/emit.dart';
import 'package:mcgen/src/core/spec/spec.dart';
import 'package:mcgen/src/emit/feature_interactive/flow.dart';
import 'package:mcgen/src/emit/feature_interactive/model.dart';
import 'package:mcgen/src/emit/feature_interactive/package.dart';
import 'package:mcgen/src/emit/feature_interactive/play.dart';
import 'package:mcgen/src/emit/feature_interactive/results.dart';
import 'package:mcgen/src/emit/feature_interactive/tests.dart';
import 'package:mcgen/src/emit/feature_interactive/text.dart';

class InteractiveArchetype extends Archetype {
  const InteractiveArchetype();

  @override
  String get name => 'interactive';

  @override
  Set<Tier> get tiers => const {Tier.feature};

  @override
  List<Diagnostic> lint(ModuleSpec spec) => IxModel.lint(spec);

  @override
  void emit(EmitContext context) {
    final m = IxModel.parse(context.spec);
    final ctx = Out(context);
    emitFlow(ctx, m);
    emitPlay(ctx, m);
    emitResults(ctx, m);
    emitTests(ctx, m);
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

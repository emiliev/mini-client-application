# U-0001 evidence

## 1. The minimal repro (`repro/run.sh`, upstream tags, Bazel 9.3.0, macOS arm64)

Untimed run on a shared machine; only the counts and digests matter here.

```
== core body edit 1: spawns executed (count, mnemonic, target)
  1 DartAnalyzerSummary //core:core
  1 DartCodegen //model_pure:item_json
  1 DartCodegen //model_ui:item_json
== core body edit 2: (same three)
== core body edit 3: (same three)
```

Inputs of the re-run spawns that differ between edit 1 and edit 2 (from the JSON exec logs):

| Spawn | Inputs | Changed inputs | Output digest before → after |
|---|---|---|---|
| `DartAnalyzerSummary //core:core` | 504 | `core/lib/core.dart`, `…/core.dart_analyzer_summary.summary_root/lib/core.dart` | `core.dart_analyzer_summary.sum` `9842d14245d2` → `9842d14245d2` |
| `DartCodegen //model_pure:item_json` (gets `--summary core…sum`) | 563 | `core/lib/core.dart`, `…/item_json.pkg_roots.<h>/core/lib/core.dart` | `item.json_serializable.g.part` `b4240153b83e` → `b4240153b83e` |
| `DartCodegen //model_ui:item_json` (Flutter in closure, no summaries) | 2,329 | `core/lib/core.dart`, `…/item_json.pkg_roots.<h>/core/lib/core.dart` | `b4240153b83e` → `b4240153b83e` |

So the summary is body-stable (its digest does not move), but it does not protect the codegen action:
the dependency's source is an input of the action next to its summary.

## 2. The same pattern in a 69-package app (mini-client, S0-sized)

Static, from `aquery` of the simulator debug app (`--config=sim`, `deps(//app:…_ios)`):

- 90,217 `Symlink` actions in the graph; **51,698** of them belong to the **21** first-party codegen
  targets whose closure holds `sky_engine` (about 2,400 per target: the staged Flutter framework and
  every pub package). The other 136 codegen targets stage almost nothing.

Measured: see `documents/findings/F-0082-profiling-baseline.md` (cells B1 E01 and B1 E03): the
re-run sets, the codegen share of the critical path, and the precision against the expected sets.

## 3. The repro with the proposed change (`RULES_DART=<patched checkout> repro/run.sh`)

```
== core body edit 1: spawns executed (count, mnemonic, target)
  1 DartAnalyzerSummary //core:core
== core body edit 2: (same)
== core body edit 3: (same)
```

Neither codegen action re-runs. Their `*.codegen_unused_inputs` lists show what each really read:

| Action | Prunable inputs | Unused | Read |
|---|---|---|---|
| `//model_pure:item_json` (summaries) | 32 | 30 | `model_pure/lib/item.dart` and its staged link |
| `//model_ui:item_json` (Flutter closure, no summaries) | 1,792 | 1,790 | the same |

`//model_ui:item_json` reads no Flutter source and not `core.dart`. json_serializable needs only the
annotated class's element model, and the analyzer does not open an import until something resolves a
name from it. When the generated code does depend on another package's declaration (an enum field,
for example), that source is read and recorded, and an edit to it re-runs the action. The
downstream adversarial suite checks exactly this case (json in a Flutter closure, an enum from
another package).

## 4. Downstream correctness checks (mini-client, T-0083)

- **Byte identity:** every first-party build output with and without the change is identical for the
  simulator debug app (2,582 files), the device AOT framework (1,074) and
  `build --config=lint //...` (17,355). The codegen params files differ only by the two new flags (and
  their values); `*.codegen_unused_inputs` and `*.codegen_prunable_inputs` are new by design.
- **Adversarial edits:** each edit must change a dependent's generated output. All pass: the expected
  generator re-ran, the named outputs changed, and the incremental outputs equal a clean build of the
  same tree.

  | Edit | Re-ran |
  |---|---|
  | body-only edit in a dependency package (control) | only the two no-summary actions |
  | enum value added in a dependency package | json (summaries), json (Flutter closure), go_router |
  | go_router route path | go_router |
  | same-package enum wire value | json |
  | constructor field in a part file | json |
  | `@freezed` removed from an embedded class | both freezed actions |
  | injectable constructor signature | the shard, the aggregate |

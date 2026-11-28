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

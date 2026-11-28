<!-- U-0001 · repo: Mivr/ai_rules_dart · kind: perf · severity: S3 -->
# `dart_codegen` re-runs on every body edit anywhere in its closure, even under analyzer summaries

## Summary
A `dart_codegen` action declares every transitive library source of its `deps` as an action input
(`dart/private/dart_codegen.bzl:349-352`, `_transitive(cg.library_dep_srcs)`), also when the shim is
given analyzer summaries for those packages (`:310-315`). A body-only edit in any library of the
closure therefore changes the action key and re-runs the generator, although its summary and its
output are byte-identical. When the closure reaches Flutter (`sky_engine`), summaries are switched off
altogether (`_covered_summary_keys`, `:124-135`, through `embedder_in_closure`), so the shim also
re-analyzes the Flutter framework from source, and the action stages about 2,400 per-file symlinks.

In a 69-package Flutter app (21 of 157 codegen targets have Flutter in their closure), one body edit in
a core pure-Dart utility re-runs 115 spawns in the simulator debug build, most of them codegen
actions whose output does not change, and the codegen actions form the critical path (numbers:
evidence.md).

## Versions
ai_rules_dart v0.28.3 (`e7163aab8f9171f54693cd1b99feb7d3cee9602d`), ai_rules_flutter v0.30.2
(`876e263d65ca3eb33e4b05f9b0dc55affc5b3887`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13,
Xcode 26.2, macOS 26.x, Apple M4 Pro (14 cores, 48 GB)

## Reproduction
`repro/run.sh` writes a self-contained workspace pinned to the tags above: a pure-Dart `core`, a
`flutter_library` `ui`, and two identical `json_serializable` codegen targets over a model that calls
`core`. `//model_pure:item_json`'s deps are pure Dart; `//model_ui:item_json`'s also reach `ui`. The
script edits only the body of a function in `core` three times and prints the spawns each rebuild ran.

```
BAZEL=bazelisk FLUTTER=flutter repro/run.sh /tmp/u0001
```

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| core body edit, `//model_pure:item_json` (summaries passed) | DartCodegen spawns per edit | 0 | 1 |
| core body edit, `//model_ui:item_json` (Flutter in closure) | DartCodegen spawns per edit | 0 | 1 |
| either | generated `.g.part` bytes | unchanged | unchanged (`b4240153…` before and after) |
| `//model_ui:item_json` | action inputs | own sources + summaries | 2,329 (`//model_pure`: 563) |

## Evidence
See `evidence.md`: the changed inputs of each re-run spawn (only `core/lib/core.dart` and its staged
copy `item_json.pkg_roots.*/core/lib/core.dart`), the unchanged `core.dart_analyzer_summary.sum`
digest, and the main-repo cells.

## Analysis
- `dart_codegen.bzl:349-352`: `inputs = depset(direct = direct_inputs, transitive =
  _transitive(cg.library_dep_srcs) + …)`. `library_dep_srcs` comes from `synth_package_config`
  (`:441`) and holds every transitive library source, so it is an input whether or not the shim reads
  it. There is no `unused_inputs_list`, so Bazel cannot prune it after the fact.
- `dart_codegen.bzl:124-135` returns `None` (no summaries) as soon as one dep's closure holds an
  embedder (`dart_analyzer_summary.bzl:120-137`, which also flattens `transitive_packages` per
  target during analysis). Every Flutter-package codegen action then resolves the framework from
  source.

## Proposed change
Changelog: `dart_codegen` no longer re-runs when only a function body changes in a dependency

When summaries cover a dependency package, pass that package's summary and leave its sources out of
the action inputs (or have the shim write an `unused_inputs_list` naming the sources it did not open).
For Flutter closures, an embedder-aware SDK summary (one that includes `dart:ui`) would let the same
rule apply. A patch does not exist yet.

## Validation
Not yet run: needs a fork patch, then a same-machine ABBA A/B (≥ 4 pairs) on E03 (core body) and
E01 (leaf body) in B1, with the generated files byte-identical before and after (O4), and O1 cache hits
unchanged.

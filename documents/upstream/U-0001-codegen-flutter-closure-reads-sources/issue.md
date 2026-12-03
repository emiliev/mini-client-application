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

The builder shim records the files it really opens and reports the dependency sources it never opened as the action's `unused_inputs_list`. A patch exists (`patch/`, our fork's queue patch; `pr.md` has the commit message and the PR body):
- **`dart/ext/lib/input_recorder.dart`:** an `IOOverrides` zone wraps every `File` and `Directory` constructed while the analyzer and the Builders run, including directory listings. Reads are content, length, timestamp and stat access, and `open`. Existence checks and listings are not reads: a change in which files exist always changes the command line or a file that is read.
- **`builder_shim.dart`:** new `--prunable-inputs <file>` and `--unused-inputs-list <file>`. Staging copies stay outside the recording zone. A staged copy counts as its input, and a link and its target (realpath) count as one input.
- **`dart_codegen.bzl`:** under `//dart:codegen_prune_unused_inputs` (default on), for builder-shim generators only, the rule writes the prunable set (the `--dep` files, `asset_deps` and `library_dep_srcs`) and declares `unused_inputs_list`. The input, parts, package config, summaries, data and tools are never offered.

Why this design rather than "drop summarised sources from the inputs": that alternative leaves same-package files staged, so any sibling edit still re-runs every codegen action of the package. It also relies on the analyzer never opening a summarised source, which nothing checks.

What it does not fix: Flutter-closure codegen still has no summaries (`:124-135`), so it keeps every source it resolves. An embedder-aware SDK summary (one that includes `dart:ui`) would extend the cut-off to those actions.

## Validation
On a downstream consumer (69 packages, Bazel 9.3.0, macOS arm64), with the patch:
- **Repro:** `RULES_DART=<patched checkout> repro/run.sh` runs no codegen spawn on the three core body edits; only `DartAnalyzerSummary //core:core` runs (evidence.md §3).
- **Byte identity:** every first-party build output of the simulator debug app, the device AOT framework and `build --config=lint //...` (2,582, 1,074 and 17,355 files) is identical with and without the patch. The only differences are the codegen actions' params files, which differ by exactly the two new flags.
- **Adversarial edits:** 7 dependency edits that must change a dependent's generated output re-run it, and the incremental outputs equal a clean build's. They cover a cross-package enum (summary), a same-package enum, a part file, `@freezed` removed from an embedded class, an injectable constructor, a go_router route, and json in a Flutter closure.
- **Tests:** 247/247 tests pass uncached. The fork's `//dart/ext:unused_inputs_test`, `//dart/ext:builder_shim_test` and the `analyzer_summary_fixture/codegen` analysis tests pass.
- **Timing:** a same-machine ABBA A/B is pending (it needs an exclusive window on AC power).

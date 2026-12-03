# F-0083: Codegen re-runs only when its real inputs change (F-0082 H1 and H5, U-0001)

- **Date:** 2026-11-28
- **Author:** crew: Engineer (T-0083)
- **Type:** Bug root cause
- **Related:** T-0083, F-0082 (H1, H4, H5), U-0001 (the patch is stored there), F-0028 §5, plan 04 KD-1, ADR-0019

## Summary
**Superseded by ADR-0019 before the timing A/B:** the PO decided to commit generated code and remove every code generator from our Bazel build, so this patch would change nothing for us. It is not in the rules queue; it is kept as U-0001's proposed fix.

A `dart_codegen` action declared every transitive source of its deps as an input, also where an analyzer summary covered it, and the same-package files it stages. So a body-only edit anywhere in the closure re-ran the generator, with a byte-identical output.

The patch makes the builder shim record every file the analyzer and the Builders open, and report the dependency sources it never opened as the action's `unused_inputs_list`. Bazel then drops those inputs from the action's cache key. This is correct by construction:
- only dependency sources can be pruned;
- every read is recorded, through any path into `dart:io`;
- a pruned input can only become needed through an edit to a file that was read, which re-runs the action and recomputes the list.

Results:
- **Byte identity:** first-party outputs are identical to `origin/main` for B1, B2 and B4.
- **Adversarial edits:** 7 of 7 re-run the right action and match a clean build (O3).
- **Tests:** 247/247 uncached.
- **Rebuilt sets:** see §Rebuilt sets.
- **A/B timing:** not run (superseded by ADR-0019).

## Root cause per builder (AC1)
How the action is assembled (`dart/private/dart_codegen.bzl` at the pin):
- `inputs = depset(direct = [src, data, shim-contract inputs (the --dep files, parts, package config), summaries, SDK summary, kernel bin], transitive = [library_dep_srcs, SDK files, generator runfiles, data runfiles])` (`:349-352`).
- `library_dep_srcs` comes from `synth_package_config` (`common.bzl:1360-1405`). It holds every transitive source and resource of `deps`, plus one `pkg_roots` symlink per file.
- Summaries (`:310-315`) were added later as an analysis-speed feature. They never changed the cache key: the summarised sources stayed inputs.
- Same-package files reach the shim as `--dep exec|asset` (`same_package_library_dep_files`, `add_shim_contract_args`, `common.bzl:1851-1925`). The shim copies them into a staging directory (`_stageExecAssets`), so every same-package file is an input of every codegen action of the package.

What each generator really reads (checked on `trivia_quiz` with the patch: the play-bloc freezed action reads 16 of its 578 prunable inputs, and all 16 are the bloc's import closure in its own package; no other package's source is read):

| Generator (shim) | Built on the builder shim | Reads | Listed before the patch | Why it re-ran |
|---|---|---|---|---|
| freezed (`dart/ext/freezed`) | yes | the input library, its parts, its same-package import closure; other packages through their summaries | every transitive source of `deps` and every same-package file | any body edit in the closure (H1), any same-package edit (H5) |
| json_serializable | yes | as freezed, plus the field types' libraries (same-package: source; other packages: summary) | same | same |
| retrofit (patch 0001) | yes | as json | same | same |
| injectable shards (`shim_json`, patch 0002) | yes | the input's library and imports | same | same: all 5 shards of a package re-ran on one bloc edit (F-0028 §5) |
| go_router | yes | everything it resolves from source: the closure holds Flutter, so no summaries (`:124-135`) | every transitive source | H1, plus H4: a source edit in anything it resolves still re-runs it |
| injectable aggregate (`dart_aggregate_codegen`) | separate rule, not changed | the shards and the init file | the shards | only when a shard output changes (it is cut off by identical shards) |
| combine (`_shared/combining_shim`) | no (no analyzer) | its parts | its parts | only when a part changes |
| BDD (`DartSqlCodegen`, patch 0003) | no | the feature file and the step index | its own inputs | only on a feature or steps edit |

**H5, ours or the rules':**
- The rules always stage and list every same-package file.
- Ours: every codegen target in a feature depends on one `_stage` library holding all pure sources (the `buildgen` lanes). Narrower lanes per file would shrink H5, but they would be a maintenance burden for every generated module.

With the patch, the rules prune by actual reads, so a narrower lane brings nothing more. **No repo-side change is needed**, and none was made.

## The fix (one fork commit, one upstream PR draft: U-0001)
- **`dart/ext/lib/input_recorder.dart` (new):**
  - an `IOOverrides` zone wraps every `File` and `Directory` constructed while the analyzer and the Builders run;
  - listings are wrapped too, because the VM creates listed entities without going through `File(path)`, and the analyzer's `PhysicalFolder` wraps them directly.
  - Reads are content, length, timestamp and stat access, and `open`. Existence checks, path operations and listings are not reads: a change in which files exist always changes the command line (`--dep`) or a file that is read (the `package_config.json`, whose staged roots are digest-named).
  - `unusedInputs` maps a staged copy back to its input, and treats a link and its target (realpath) as one input.
- **`builder_shim.dart`:**
  - `--prunable-inputs` and `--unused-inputs-list` (they go together);
  - the exec root is captured before the shim moves into its staging directory;
  - staging happens outside the recording zone, because it copies every `--dep`, which is not a use;
  - analysis and the Builder pipeline run inside it.
- **`dart_codegen.bzl`:**
  - under `//dart:codegen_prune_unused_inputs` (default on), for builder-shim generators only, the rule writes the prunable set (`--dep` files, `asset_deps` and `library_dep_srcs`) to a file;
  - it declares `<name>.codegen_unused_inputs` as an output and as `unused_inputs_list`.
  - The input, parts, package config, summaries, data and tools are never offered for pruning.
- **Fork tests:**
  - `//dart/ext:unused_inputs_test` (the recorder, the pure function, and four end-to-end shim runs: analyzer resolution, AssetReader, plain `dart:io`, nothing read);
  - four analysis tests in `//dart/tests/analyzer_summary_fixture/codegen` (shim on, flag off, a plain generator, a Flutter closure);
  - `//dart/ext:builder_shim_test` still passes.

**Not taken:** dropping summarised sources from the inputs. It would leave H5 in place, because same-package files are always staged. It would also rely on the analyzer never opening a summarised source, which nothing checks. The recorded-reads approach needs neither assumption.

## Correctness (AC3)
- **Byte identity against `origin/main`** (`tool/perf/t0083_checks.py o4`; `documents/evidence/T-0083/T_0083_AC3_byte_identity.{log,json}`). The base is `39a43963`. Each side is a clean build in its own output base with no disk cache, and every file under `bazel-out/*/bin/{app,feature,utility}` is compared.

  | Build | Build outputs compared (no params files) | Differ | Codegen params files that differ raw | after removing the two new flags | Only on one side |
  |---|---|---|---|---|---|
  | B1 sim app | 2,582 | **0** | 130 | **0** (349 flag lines) | 0 |
  | B2 device AOT | 1,074 | **0** | 130 | **0** (286) | 0 |
  | B3 `test ... //...` (its own command line) | 16,450 | **0** | 134 | **0** (623) | 0 |
  | B4 `build --config=lint //...` | 17,355 | **0** | 135 | **0** (625) | 0 |

  - The `*-0.params` files are the codegen actions' worker flag files, that is, their command lines. They differ by exactly `--prunable-inputs <file>` and `--unused-inputs-list <file>`.
  - `*.codegen_prunable_inputs` and `*.codegen_unused_inputs` are new by design (260 to 270 files).
  - B3 ran as a real `test` command, so its outputs are in the test configuration. Test logs are not build outputs and are not compared.
- **Adversarial edits:** `tool/perf/t0083_checks.py adversarial`, log `documents/evidence/T-0083/T_0083_AC3_adversarial.log`.
  - The fixture is written into a private clone, built and deleted. It has:
    - a pure-Dart dependency package;
    - an app package with json_serializable, freezed ×2 and an injectable shard plus aggregate;
    - a Flutter package with go_router.
  - Each case edits a dependency in a way that must change a dependent's generated output, and passes only if three things hold:
    1. the expected codegen action re-ran;
    2. a generated output really changed;
    3. every fixture output of the incremental build equals a clean build of the same tree (O3).

  | Case | Re-ran | Generated output that changed |
  |---|---|---|
  | control: body-only edit in the dependency package | `routes_go_router` only (H4: no summaries); no summarised action | none |
  | enum value added in the dependency package (summary) | `model_json`, `routes_go_router` (+ `box_freezed`, `content_freezed`, the repo shard: they take that package's summary, which changed) | `model.json_serializable.g.part`, `routes.go_router.g.part` |
  | route path change | `routes_go_router` | `routes.go_router.g.part` |
  | enum wire value in the same package (staged) | `model_json` | `model.json_serializable.g.part` |
  | constructor field in a part file | `model_json` | `model.json_serializable.g.part` |
  | `@freezed` removed from an embedded class | `box_freezed`, `content_freezed` | `box.freezed.dart`, `content.freezed.dart` |
  | injectable constructor signature | the repo shard, the aggregate | `repo.injectable.json` |

  All 7 pass.
- `test --lockfile_mode=error --disk_cache= //...`: 247/247, every test executed (`documents/evidence/T-0083/test-all-uncached.log`). The lockfile is unchanged. `tool/rules_fork.sh check`: 4 patches apply strictly.

## Rebuilt sets (AC4)
- **Before:** T-0082 run `20261128T1642-S0-N-d510bc9` (`d510bc95`, without the patch).
- **After:** `t0083-counts-c692714` (`c6927143`, with the patch); counts-only on a shared machine, one measured variant after one warm-up per edit, no timings.
- Same edits and the same pre-written bounds (T-0082 `829ccbc4`), re-resolved on each tree.
- Evidence: `documents/evidence/T-0083/T_0083_AC4_rebuilt_sets.md`.

| Build | Edit | Spawns before -> after | Codegen spawns before -> after | Precision before -> after | Recall (as bounded) before -> after | Over-rebuilt after |
|---|---|---|---|---|---|---|
| B1 | E01 | 18 -> 10 | 12 -> 4 | 0.4118 -> 0.7778 | 0.875 -> 0.875 | DartCodegen _di_config_src_navigators_trivia_quiz_navigator_impl_inj; DartCodegen _trivia_routes_go_router_part |
| B1 | E03 | 115 -> 28 | 108 -> 21 | 0.0526 -> 0.2222 | 0.8571 -> 0.8571 | DartCodegen app_routes_go_router_part; DartCodegen _auth_routes_go_router_part; DartCodegen _di_config_src_navigators_auth_signin_navigator_impl_inj; DartCodegen _di_config_src_navigators_settings_appearance_navigator_impl_inj; DartCodegen _di_config_src_navigators_settings_home_navigator_impl_inj;  |
| B1 | E07 | 23 -> 21 | 16 -> 14 | 1.0 -> 1.0 | 0.8182 -> 0.8182 |  |
| B1 | E09 | 9 -> 9 | 2 -> 2 | 0.75 -> 0.75 | 0.8571 -> 0.8571 | DartCodegen _di_config_src_navigators_trivia_quiz_navigator_impl_inj; DartCodegen _trivia_routes_go_router_part |
| B3 | E01 | 57 -> 48 | 12 -> 4 | 0.8182 -> 0.9574 | 0.6522 -> 0.6522 | DartCodegen _di_config_src_navigators_trivia_quiz_navigator_impl_inj; DartCodegen _trivia_routes_go_router_part |
| B3 | E03 | 414 -> 325 | 109 -> 21 | 0.7341 -> 0.9348 | 0.6904 -> 0.6904 | DartCodegen app_routes_go_router_part; DartCodegen _auth_routes_go_router_part; DartCodegen _di_config_src_navigators_auth_signin_navigator_impl_inj; DartCodegen _di_config_src_navigators_settings_appearance_navigator_impl_inj; DartCodegen _di_config_src_navigators_settings_home_navigator_impl_inj;  |
| B3 | E07 | 90 -> 87 | 16 -> 14 | 0.9886 -> 0.9884 | 0.6517 -> 0.6517 | TestRunner architecture_test |
| B3 | E09 | 47 -> 47 | 2 -> 2 | 0.9348 -> 0.9348 | 0.6719 -> 0.6719 | DartCodegen _di_config_src_navigators_trivia_quiz_navigator_impl_inj; DartCodegen _trivia_routes_go_router_part; TestRunner workspace_gate_test |
Reading the table:
- **Every remaining codegen re-run is either H4 or a real dependency.**
  - H4 is one of the 21 codegen targets whose closure holds Flutter (they get no summaries, so they keep every source they resolve).
  - A real dependency is a same-package action that imports the edited file:
    - E01: the play bloc's own freezed and injectable actions;
    - E07, an API edit: the actions whose libraries import the changed DTO.
  - B1 E03 runs exactly the 21 Flutter-closure actions and nothing else. Without them, E01 and E03 precision is **1.00** in B1 and B3.
- **Recall is unchanged.** Every action still missing is in F-0082's bound-error categories (dependents' import check, format and fix; library tags; debug assets; cut-off links and tests). No codegen action is missing.
- **E09 is unchanged** (2 → 2). Both re-runs are the Flutter-closure wiring actions, which read the generated l10n sources.


## How this composes with T-0084 (the `pkg_roots` links)
The patch does not change what `synth_package_config` stages:
- the `pkg_roots` links are still declared, created and listed as inputs;
- Bazel only drops the unread ones from the cache key after the action has run;
- a link and the source it points to count as one input (realpath), so a read through either keeps both.

If T-0084 shares the links, the form matters:
- **Per-file links in a shared directory (still `File` artifacts):** composes unchanged.
- **One shared tree artifact:** a read of any file through the tree marks the whole tree used (a directory input is used when anything under it was read), and the tree's digest changes on every edit inside it. That would bring the body-edit re-runs back.

So a shared tree needs one of two changes:
- the shim reports the tree as unused when every file it read through the tree is also listed as its own input (the originals are in `library_dep_srcs`, so it is); or
- the per-file sources stay the cache key and the tree goes in as a `tools`-like input that is not part of it.

`unusedInputs()` takes the directory rule from `isDirectory`, so the first change is local to `input_recorder.dart`.

## Remaining precision (follow-ups)
- **H4:** Flutter-closure codegen has no summaries, so it reads, and keeps, every source it resolves. A core body edit still re-runs those 21 actions. That is the next task (X-10, an embedder-aware SDK summary).
- **Summaries are never pruned.** An API change in a package re-runs every codegen action that takes its summary, also ones that never import it (the fixture's `box_freezed`). The analyzer reads every summary it is given at context creation, so the recorder cannot tell. Passing only the summaries of packages in the input's import closure would fix it; it is a separate change.

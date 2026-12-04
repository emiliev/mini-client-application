# T-0091: Move the rules pins to the latest releases (plan 06, steps M2 and M3)

| Field | Value |
|---|---|
| Status | Done (merged 2026-12-04 `f35ec4eb`; Verifier PASS; CI run 47386089665 green, 13 gates) |
| Owner | crew: Engineer (Opus, the T-0088 and T-0090 engineer) |
| Verification | ADR-0015 **exception (rules)**: `/code-review`, one fix round, a narrow Verifier (Opus), then the TL merge gates and a green CI run on the pushed branch |
| Branch | `fleet/T-0091-rules-migration` |
| Created | 2026-12-04 |
| Depends on | T-0090 (M1), T-0087 wave 5, T-0086 |
| Related | [plan 06](../plan/06-rules-migration.md) (delta, patch fate, spike, gates), [ADR-0020](../adr/0020-rules-monorepo-release-pins.md), ADR-0019 with Amendment 1, [Q-015](../open-questions.md#q-015), F-0082, F-0084, F-0089, P-134, P-136 |

## PO decision (2026-12-04)
"Complete wave 5, then bump rules to latest available version. Then stop and start working on the profiling."

## Target
**The latest releases when the task starts.** On 2026-12-04 they are `rules_dart-v0.38.0` and `rules_flutter-v0.42.0` (plan 06 was written against 0.36.0 and 0.41.0; its §1 says how to re-point). Upstream releases several times a day: fix the target at the start of the task, record the two tags and the commit in the task Log, and do not chase newer tags mid-task. Read the breaking commits between plan 06's target (`e82c860a`) and the new one first, and add them to the delta table.

## Scope
- **In (one branch, one revertable merge; plan 06 §5 M2):**
  1. `MODULE.bazel`: the two overrides in the form ADR-0020 chooses; `pub.project(lock = "//:pubspec.lock")`; no `cycle_breaks`; `use_repo` for the material fonts; queue patch `0004` out (upstream fixed the staging it fixed; store the patch in U-0003's folder with a neutral author line). Regenerate the lockfile.
  2. `.bazelrc`: the new consumer preset; the dead codegen worker caps out of `budget16`.
  3. Fonts and assets through pubspecs and `data` / `pubspec_srcs`: `mc_ds_theme`, `mc_fixtures_media`, both apps and `spike/hello`; the `:fonts` filegroup on the new MaterialIcons label; the Bazel-selected `app_config.json` (plan 06 delta row 5 and risk R3: prove it, or use a documented fallback).
  4. The `mc_config` runfiles path; any other test the package-directory change breaks.
  5. `tool/bazel/defs.bzl`, `mcgen buildgen` templates and the bricks to the new shape; regenerate, and `--check` **every** module (exemplars and the generated ones from T-0087's waves).
  6. No code generator may come back into the build: no `l10n.yaml`, no `dart_build_runner` target (ADR-0019). Prove it with `aquery`.
  7. Docs in the same branch (plan 06 §5.2 and M3): ADR-0020 → Accepted with the final target; ADR-0008 and plan 03's pin and queue parts marked superseded; `third_party/rules_patches/README.md`; U-0001 to U-0003 and the U-D drafts marked against the new version (re-test U-0001's repro; say fixed or still open); a finding with the migration gotchas.
- **Gates (plan 06 §5 M2, a to g), all required:**
  - the TL merge gates (`tool/checks/tl_merge_gates.sh`);
  - (a) the test-target set and every JUnit case name equal `origin/main`'s: no test lost, skipped or weakened;
  - (b) every golden passes with **no golden file changed**;
  - (c) the app's `AssetManifest` and `FontManifest` decode to the same entries as on `origin/main`, and `assets/app_config.json` per environment matches;
  - (d) `tool/gen.sh --check --all` passes and `aquery` shows no generator action;
  - (e) `mcgen` `gen --check`, `wire --check`, `buildgen --check`, `check --all`, `fixtures --check`;
  - (f) the iOS e2e suite on a task-owned simulator (`mc-T-0091-engineer`, created and deleted by the task), and the app boots from a `--config=sim` build;
  - (g) a green CI run on the pushed branch (the TL pushes it; ask when ready).
  - Byte identity of kernels and apps is **not** an oracle across this move: the kernel compiler changes.
- **Counts for campaign 2, no timings:** actions per mnemonic for B1 to B4 before and after, and the lockfile size.
- **Out:** timings and memory (campaign 2, T-0089, measures them after the merge, with F-0089's growth points as the "before"); new modules; the next upstream release after the target (plan 06 M5).

## Acceptance criteria
- **T-0091-AC1:** the target tags and commit are recorded; the delta table covers every breaking commit up to the target.
- **T-0091-AC2:** the build needs no `.bazelrc.user`; `rules_fork.sh check` and `status` pass on the new pins with an empty queue.
- **T-0091-AC3:** gates (a) to (e), with the evidence for each in `documents/evidence/T-0091/`; checks named `T-0091-AC3_*`.
- **T-0091-AC4:** gate (f): the e2e log and screenshots, `simctl list` before and after.
- **T-0091-AC5:** gate (g): the CI run id and result.
- **T-0091-AC6:** the docs of scope item 7, the finding, and the before/after action counts.

## Log
- 2026-12-04: Created (TL) on the PO's decision. It starts after wave 5 and T-0090.
- 2026-12-04 (Engineer): **target fixed** (TL: start now, before wave 5; do not chase newer tags).

  | Module | Release tag | Commit | Archive (`archive_override`) |
  |---|---|---|---|
  | `ai_rules_dart` | `rules_dart-v0.38.0` | `54e90085534562902d88a02af0ce07f019740198` | `rules_dart-v0.38.0.tar.gz`, `sha256-iIKjXYV51ZRqojJjNp2s8zlZZiXtVo/e2j0OAkpccig=`, `strip_prefix = "rules_dart-0.38.0"` |
  | `ai_rules_flutter` | `rules_flutter-v0.42.0` | `9330ed6eb02f9671da6d0de656fd20d92e2eb858` | `rules_flutter-v0.42.0.tar.gz`, `sha256-ccKLAvcuIqIkRV2CZHkNFS+HRTg7Czw/3RP3DEnXoiE=`, `strip_prefix = "rules_flutter-0.42.0"` |

  - Both are in `Mivr/ai_rules_dart` (subdirectories `rules_dart/` and `rules_flutter/`).
  - `rules_flutter-v0.42.0` is an ancestor of `rules_dart-v0.38.0`. The only `rules_flutter/` change between the two is `5a078233`, which is Android-only.
  - `rules_flutter-v0.42.0` declares an `ai_rules_dart` floor of 0.37.0. Upstream `main` (`ec6bcf42`) raises it to 0.38.0, so this pair is what upstream CI builds.
  - From plan 06's target `e82c860a` to this one: 13 commits, **0 breaking**. They are the kernel library-digest work, which folds plan 06 M5 in, and a worker that keeps a big module (`8212b12d`).
  - Branched from `origin/main` `cb301529`, which is the "before" for gates (a) and (c) and for the action counts.
- 2026-12-04 (Engineer):
  - **Before** collected on a clone of `cb301529`: test targets, JUnit cases, bundle manifests for dev, e2e and perf, action counts for B1 to B4, and the lock.
  - **Migration:**
    - pins on `archive_override`, with an empty queue (`0004` moved to U-0003's folder);
    - the lock regenerated;
    - consumer preset and `budget16`;
    - fonts and assets through pubspecs;
    - `pubspec.yaml` in `data` of all 98 `flutter_library` targets (`buildgen` templates, bricks, a script for the hand-written files);
    - 66 path-dependent tests: the emitters plus a regeneration of all 64 modules; the 8 exemplars, 8 skeleton outputs and `trivia_quiz` edited by hand.
  - **Gates:**
    - a full `test //...` passes;
    - the TL merge gates pass (on a clone of `571ee470`);
    - the local `ci.sh` passes, 11/11;
    - e2e 24/24 on a private simulator, and the Bazel-built app boots on `mc-T-0091-engineer`, created and deleted by the task.
  - **Gate (c) deviates by design:** the app's `AssetManifest` now equals stock `flutter build bundle`'s; `origin/main`'s did not.
  - **U-0001 re-tested:** still open, in a wider form (`dart_build_runner`).

## Outcome
- **Status:** READY for TL review (`/code-review`), a narrow Opus Verifier and the CI run (gate g). Wave 5 had not merged at hand-off.
  - When it merges: merge `origin/main`, then regenerate (`mcgen gen` for every `mcgen.yaml` module, `mcgen wire`, `mcgen buildgen`), then `tool/checks/T-0091-AC3_library_pubspec_data.sh`, then the gates.
  - The templates and emitters cover new modules. A wave-5 module from the ST or developer skeleton gets the new helper, because the skeleton emitter is fixed.
- **Target:** `rules_dart-v0.38.0` (`54e90085`) and `rules_flutter-v0.42.0` (`9330ed6e`), with `archive_override`. The `git_override` fallback was not needed.

| AC | Evidence (`documents/evidence/T-0091/`) |
|---|---|
| T-0091-AC1 | Log above. Plan 06 header note, and §2 rows 23 to 25 (13 commits after `e82c860a`, 0 breaking) |
| T-0091-AC2 | `T-0091-AC2_rules_fork.txt`: `check` and `status` pass on the new pins with an empty queue. With a clone of the monorepo, it shows that the commit and subdir exist and that the URL tag is the commit. No `.bazelrc.user` exists |
| T-0091-AC3 (a) | `T-0091-AC3_gates_a_c_compare.txt`: **500** test targets and **5,593** JUnit cases (target, name, status) are IDENTICAL to `f6a8cf2a`'s (wave 5 merged), and all pass (read from every `bazel-out/*/testlogs` directory: 343 Flutter tests under `darwin_arm64-fastbuild`, 157 pure-Dart tests under `darwin_arm64-fastbuild-ST-*`; the earlier figure, 4,568, came from the first directory only, D2 of the Verifier) (`before/`, `after/`, split `junit-cases.part-*` with SHA-256). Round 1 (429 targets against `cb301529`) is in `round1-cb301529/`; its case count, 4,289, read the first testlogs directory only and is superseded |
| T-0091-AC3 (b) | `T-0091-AC3_gate_b_goldens.txt`: 0 golden or PNG files changed against `f6a8cf2a` outside `documents/`; 18 golden targets pass |
| T-0091-AC3 (c) | `T-0091-AC3_gates_a_c_compare.txt` and `T-0091-AC3_gate_c_vs_stock.txt`. `app_config.json` is identical for dev, e2e and perf. `FontManifest` holds the same families, now in stock order. `AssetManifest` **differs from `origin/main`** but **equals stock Flutter 3.47.7 `flutter build bundle`** (77 keys). The old rules' own copy differed from stock in two ways: it left out the `2.0x/` and `3.0x/` files as their own keys, and it listed MaterialIcons and the two framework shaders. The bundled files are the same set, except that `AssetManifest.bin.json` is gone and `NativeAssetsManifest.json` is new, as in stock. See F-0091 §3 |
| T-0091-AC3 (d) | `gates/gen_check_all.log` (`tool/gen.sh --check --all` passes). `after/generator-actions.txt`: 0 generator mnemonics. `query kind(dart_build_runner\|l10n\|codegen\|build_runner)` and `attr(name, _gen_l10n)` are empty; there is no `l10n.yaml` |
| T-0091-AC3 (e) | `gates/`: `wire`, `buildgen`, `checkall`, `lintall`, `fixtures` and `gencheck` (`gen --check` for all 84 modules) all exit 0. `pubspec-check/`: `tool/checks/T-0091-AC3_library_pubspec_data.sh` passes 118 of 118; the real-tree negative control (another package's pubspec) fails, naming the target; a failing query prints its stderr; `tool/test/library_pubspec_data_test.sh` passes 5/5 |
| T-0091-AC4 | `e2e/e2e-summary.md` (24/24 PASS, private simulator `mc-T-0091-engineer-<pid>`, deleted); `e2e/simctl-diff.txt` (before and after IDENTICAL); `boot/boot.txt` and `boot/boot-dev.png` (the Bazel `--config=sim` app is installed on `mc-T-0091-engineer`, runs after 12 s and shows home with Inter and `env=dev`; the simulator is deleted) |
| T-0091-AC5 | Pending: the TL pushes the branch. The local run of the same script is `ci-local/summary.md` (11/11 PASS, warm caches) |
| T-0091-AC6 | ADR-0020 Accepted; ADR-0008 and plan 03 KD1, KD2 and KD7 marked; `third_party/rules_patches/README.md`; U-0001 (re-tested: **still open**, `repro/run_v038.sh` and `evidence-v038.txt`), U-0002 (obsolete), U-0003 (fixed upstream, patch kept); U-D-* (obsolete); F-0091; `T-0091-AC6_action_counts.md` (B1 9,853 → 1,617, B2 4,239 → 482, B3 124,427 → 8,466, B4 157,359 → 9,913 actions; the lock 23,840 → 1,600 lines) |

- **Test targets:** none added, removed or renamed (500 = 500 after wave 5; 429 = 429 in round 1). These test sources changed, each without weakening the test:
  - 84 `*/architecture_test` (64 in round 1): the `_path` helper is package-relative. Tests now run in their package's directory (row 24).
  - `trivia_quiz:architecture_test` also: its R7 check matches `/test/unit/` against `'/'+path`, because paths are now package-relative.
  - `trivia_quiz:outline_matches_contract_test`: reads from `$TEST_SRCDIR/_main`.
  - `l10n_check:workspace_gate_test`: `setUpAll` returns to the runfiles root.
  - `mc_config:bundled_config_test`: resolves `$(rootpath)` from `$TEST_SRCDIR/_main`.
  - The hand-changed tests pass 20 of 20 uncached runs (`T-0091-flake-20x.txt`).
- **New check:** `tool/checks/T-0091-AC3_library_pubspec_data.sh`.
- **Pending items for the TL:**
  - (1) Done in the fix round: wire the T-0091 pubspec check into `tl_merge_gates.sh` or CI, so a new hand-written Flutter package cannot drop its assets silently.
  - (2) Plan 04 §7.2 still lists the removed codegen worker caps (owned by P4). Campaign 2 should calibrate caps for `DartModuleCompiler*` and `FlutterAssetsTool*`.
  - (3) For a future rules bump, gate (c) should compare against stock `fvm flutter build bundle` (F-0091).
  - (4) The `--config=profile` `%workspace%` errors (T-0088) are unchanged.

### Fix round (TL `/code-review` medium, `origin/main...cb55832a`, 2026-12-04)
| # | Finding | What changed | Evidence |
|---|---|---|---|
| 1 | Wave 5's 20 modules were not on the new shape | Merged `origin/main` (`f6a8cf2a`, then `af2b5188`; the `catalogue_test` size change is a single copy, cherry-picked as `735e2554`). Regenerated all 84 modules (`gen`, `wire`, `buildgen`); the `--check`s and `tool/gen.sh --check --all` (153 packages) pass. All 84 `architecture_test`s are package-relative, and 118 of 118 `flutter_library` targets list their own pubspec | `gates/`, `pubspec-check/T-0091-AC3_pubspec_real.md` |
| 2 | Nothing ran the pubspec check; it matched any `:pubspec.yaml` and hid query errors | The verdict logic moved to `tool/checks/lib/library_pubspec_data.py`, which requires the library's **own** `//<pkg>:pubspec.yaml` (WRONG for another package's, MISSING for none) and fails when nothing is checked. The query's stderr is printed on failure. Wired into `tool/ci/ci.sh` as gate 12 and into `tool/checks/tl_merge_gates.sh`; `tool/README.md` updated | `pubspec-check/` (real tree: PASS; another package's pubspec: FAIL naming `//utility/mc_ds_lists:mc_ds_lists`; failed query: stderr shown); `tool/test/library_pubspec_data_test.sh` 5/5 |
| 3a | The runfiles lookups hard-coded `_main` | `${TEST_WORKSPACE ?? '_main'}` in `mc_config`, `l10n_check` and the `trivia_quiz` contract test | gates |
| 3b | The `_path` doc comment claimed the test also runs under `dart test` | **Chosen: Bazel-only.** The comment says the test is Bazel-only (`pure_srcs.txt` is a genrule output), in all six emitters, then regenerated. The 17 exemplar, skeleton and `trivia_quiz` copies were edited to match | `grep "under \`dart test\`"` finds none |

- **Gates on the merged tree:**
  - (a) and (b): as in the AC table.
  - (c): for dev, e2e and perf, the decoded `AssetManifest` (77 keys) and the `FontManifest` are IDENTICAL to stock `fvm flutter build bundle`'s for the same app (`T-0091-AC3_gate_c_vs_stock.txt`, `stock/`), and `app_config.json` is identical to `f6a8cf2a`'s. The TL accepted "equals stock" as the oracle.
  - (d): 0 generator mnemonics, no generator rule kind or l10n target, no `l10n.yaml`.
  - (e) and (f): see the e2e and gate logs.
  - Action counts against `f6a8cf2a`: B1 11,241 → 1,657; B2 4,953 → 522; B3 153,405 → 9,857; B4 193,751 → 11,506 (`T-0091-AC6_action_counts.md`).

### Verifier defects (narrow Verifier on `1a84bdad`: PASS with two defects; report `f99a21f4`, merged)
| # | Defect | Fix | Evidence |
|---|---|---|---|
| D1 | Nothing deliberate stopped gen-l10n from returning: an `l10n.yaml` added a `FlutterGenL10n` action, and only gate 12 failed, by accident | New guard `tool/checks/T-0091-AC3_no_generator_in_build.sh` (verdicts in `tool/checks/lib/no_generator_in_build.py`), CI gate 13 and a TL merge gate. It fails, naming the file or target and citing ADR-0019, on any `l10n.yaml` (no exceptions); on any target of `flutter_gen_l10n`, `dart_build_runner_rule`, `build_runner_entry`, `build_runner_tool`, `build_runner_facts`, `build_runner_sdk_summary` or `build_runner_unavailable` (the generator rules in the pinned rules' source); and on any `FlutterGenL10n` or `DartBuildRunner*` action in `aquery --config=sim deps(//app/mini_client:mini_client_ios)`. That aquery reuses the analysis of the sim app build (gate 10) and runs no actions. `tool/gen.sh` also refuses a package with an `l10n.yaml`, in both modes (`T-0091-AC3_gen_refuses_l10n_yaml` in `tool/gen/test/gen_test.dart`) | `generator-guard/`: the clean tree PASS. The Verifier's reproduction (`creators_search/l10n.yaml`) FAILS on all three probes: the file, `//feature/creators/creators_search:_gen_l10n`, `FlutterGenL10n: 2`. A declared `dart_build_runner` FAILS naming `//spike/t0091_gen_probe:gen`. `tool/gen.sh --check` refuses. `tool/test/no_generator_in_build_test.sh` 9/9 |
| D2 | Gate (a) compared 343 of 500 targets (one testlogs directory) | The collection reads every `bazel-out/*/testlogs` directory and checks that all 500 targets have exactly one `test.xml` | `T-0091-AC3_gates_a_c_compare.txt`: 500 targets and **5,593** cases identical, all ok; the per-directory counts are in `before/` and `after/junit-testlogs-dirs.txt` |

- **Not fixed, for the TL** (Verifier notes):
  - `/characters-powers/360008` shows "Power not found" in the catalogue on the baseline too.
  - `workspace_gate_test` reads 12 of the 85 ARB sets, while `ci.sh` gate 7 checks all of them.
  - `rules_dart-v0.39.0` and `rules_flutter-v0.43.0` exist upstream; T-0091 stays on its fixed target.

## Merge (TL)
- 2026-12-04: `/code-review` (medium) on `origin/main...cb55832a` found 2 important issues (wave 5 was not merged in yet, as planned; the `pubspec.yaml`-in-`data` check was run by no gate) and 5 nits. One fix round (`1a84bdad`) merged wave 5, regenerated all 84 modules, wired the check into CI (gate 12) and the TL gates, and fixed two small items.
- **Gate (c) is accepted as "equals stock Flutter's `flutter build bundle` for the same app"** (TL decision). The manifest differs from the old rules', which had their own asset logic.
- **Narrow Verifier: PASS with two defects** (`f99a21f4`, `documents/evidence/T-0091/verifier/verification-report.md`). With its own builds:
  - both pins equal the tagged upstream source;
  - no generator in B1, B3 or B4;
  - 500/500 uncached on a fresh output base;
  - seeded violations fail in four changed tests;
  - goldens unchanged;
  - all 72 fixture images, Inter and MaterialIcons in the app, byte-identical;
  - manifests equal its own stock bundle;
  - the app boots on its own simulator;
  - `git revert -m 1` restores the old tree.
- The two defects, fixed in `d9fb3a69`:
  - **D1:** nothing deliberate stopped gen-l10n returning when a package gains an `l10n.yaml`. Now `tool/checks/T-0091-AC3_no_generator_in_build.sh` (CI gate 13 and a TL gate) fails on any `l10n.yaml`, any generator rule target and any generator action in the app's graph; `tool/gen.sh` refuses a package with both config files.
  - **D2:** gate (a) had compared 343 of 500 targets. It now reads every testlogs directory: 500 targets, **5,593** JUnit cases, identical to `f6a8cf2a`'s.
- **TL reproduction of D1** on the merge candidate: with `l10n.yaml` copied into `creators_search`, the guard fails naming `FlutterGenL10n` and `tool/gen.sh --check` refuses; the clean tree passes.
- **TL merge gates** (`tool/checks/tl_merge_gates.sh`) on the merge candidate `f35ec4eb`: every gate passes, including `tool/gen.sh --check --all` (828 s), 500/500, the pubspec gate and the no-generator gate; the tree is clean and HEAD did not move during the run. On the earlier candidate one `tool/perf` test failed for an unrelated reason (a marginal memory bound; T-0089 rewrote it).
- **CI (gate g): run 47386089665 on `d9fb3a69`, success, 13 gates, 1,811 s** (test 1,279 s, sim build 184 s, gate 6 228 s). Four earlier attempts on the previous head never started: GitHub could not allocate a macOS arm64 runner.
- The TL merged `--no-ff` (`f35ec4eb`). The pins are `rules_dart-v0.38.0` (`54e90085`) and `rules_flutter-v0.42.0` (`9330ed6e`) through `archive_override`; the patch queue is empty; `MODULE.bazel.lock` is 1,600 lines (was 23,840).
- Action counts against `f6a8cf2a` (engineer): B1 11,241 → 1,657; B2 4,953 → 522; B3 153,405 → 9,857; B4 193,751 → 11,506.
- Follow-ups: P-144.

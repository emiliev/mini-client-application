# T-0093: Update the rules to the latest releases (plan 06, step M5)

| Field | Value |
|---|---|
| Status | FIXED: review fix round done, handed back to the TL (2026-12-09); the narrow Verifier and the CI run on the new head are pending |
| Owner | crew: Engineer (Opus, the T-0091 engineer) |
| Verification | ADR-0015 **exception (rules)**: `/code-review`, one fix round, a narrow Verifier, the TL merge gates and a green CI run on the pushed branch |
| Branch | `fleet/T-0093-rules-bump-latest` |
| Created | 2026-12-09 |
| Depends on | T-0091 (merged) |
| Related | plan 06 (§1 re-pointing, §5 M5), ADR-0020, F-0091, T-0091's gates and check scripts, P-144 |

## PO request (2026-12-09)
"Pick up bazel rules update and then focus entirely on bazel test profiling." And, on 2026-12-05: "Update rules to latest. Then continue with profiling."

## Target
The newest releases when the task starts. On 2026-12-09 they are **`rules_dart-v0.44.0`** and **`rules_flutter-v0.49.0`**; we are on `rules_dart-v0.38.0` and `rules_flutter-v0.42.0`. Fix the target in the first commit (tags, commits, archive hashes) and do not chase newer tags mid-task.

## Scope
- **In:**
  1. Read every commit between our pins and the target; extend plan 06's delta table with the breaking and the relevant ones. **Pay special attention to anything about tests:** kernel compilation for tests, module sharing between targets and configurations, test linking, test runners, `flutter_test` and `dart_test` attributes, outline or summary invalidation, test sharding, and anything that changes which tests re-run after an edit. T-0094 (test speed) starts from that list.
  2. Move the pins (`archive_override` with the `# rules_fork:` comment), regenerate the lock, apply whatever the delta needs (BUILD macros, `buildgen` templates and bricks, `.bazelrc` preset), regenerate every module, keep the patch queue empty unless something forces a patch (say why).
  3. ADR-0019 holds: no generator in the build (gate 13 must stay meaningful: update its list of generator rule kinds and mnemonics from the new rules' source).
  4. Docs: ADR-0020's target line, plan 06, F-0091 additions or a new finding for new gotchas, the upstream index (re-test U-0001's repro against the target; check whether the asset-loss and l10n opt-out candidates still hold).
- **Gates, as T-0091's (a) to (g):**
  - the TL merge gates (`tool/checks/tl_merge_gates.sh`) and the whole `tool/ci/ci.sh` locally (13 gates);
  - (a) the test-target set and every JUnit case equal `origin/main`'s (read every testlogs directory);
  - (b) every golden passes with no golden file changed;
  - (c) the app's asset and font manifests equal stock `fvm flutter build bundle`'s, and `app_config.json` per environment matches;
  - (d) `tool/gen.sh --check --all` passes; no generator in `aquery`;
  - (e) every `mcgen` check;
  - (f) e2e on a task-owned simulator `mc-T-0093-engineer` (created and deleted by the task), and the app boots;
  - (g) a green CI run on the pushed branch (the TL pushes).
- **Counts for T-0094, no timings:** actions per mnemonic for `test //...` and for the app build, before and after; the number of `DartKernel`-family actions per test target and per configuration.
- **Out:** timings and memory; optimisation of the tests (T-0094).

## Acceptance criteria
- **T-0093-AC1:** the target is recorded; the delta table covers every breaking commit up to it, with the test-related changes listed separately.
- **T-0093-AC2:** the build needs no `.bazelrc.user`; `rules_fork.sh check` and `status` pass on the new pins.
- **T-0093-AC3:** gates (a) to (e), evidence in `documents/evidence/T-0093/`.
- **T-0093-AC4:** gate (f): the e2e log, `simctl list` before and after.
- **T-0093-AC5:** gate (g): the CI run id and result.
- **T-0093-AC6:** the docs of scope item 4 and the before/after action counts.

## Log
- 2026-12-09: Created and dispatched (TL).
- 2026-12-09 (Engineer): branched from `origin/main` `8da1b00d`, which is the "before". **Target fixed:**

  | Module | Release tag | Commit | Archive (`archive_override`) |
  |---|---|---|---|
  | `ai_rules_dart` | `rules_dart-v0.44.0` | `5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f` | `rules_dart-v0.44.0.tar.gz`, `sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=`, `strip_prefix = "rules_dart-0.44.0"` |
  | `ai_rules_flutter` | `rules_flutter-v0.49.0` | `234c191a826d3967808f4d3dad2a745d0ca479a6` | `rules_flutter-v0.49.0.tar.gz`, `sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30=`, `strip_prefix = "rules_flutter-0.49.0"` |

  - **Pairing:** `rules_dart/` at `rules_flutter-v0.49.0` is identical to `rules_dart-v0.44.0` (0 diff lines), and rules_flutter's floor is `ai_rules_dart` 0.44.0. Upstream `main` is the flutter tag. This is the pair upstream tests.
  - **Delta from our pins** (`54e90085` / `9330ed6e`): 126 commits under `rules_dart/` and 67 under `rules_flutter/` (no merges); 2 marked breaking, both in rules_dart.
  - **New in the release notes:** the rules_flutter release ships prebuilt tools for `macos-arm64` at Flutter 3.47.7, our SDK; T-0091's pins had none for macOS.
- 2026-12-09 (Engineer):
  - **Before:** collected on a clone of `8da1b00d`: 500 targets, 5,593 JUnit cases from every testlogs directory, the bundles for dev, e2e and perf, action counts, the kernel anatomy.
  - **Pins moved;** the lock didn't change (archive overrides are not recorded in it).
  - **First failure: every pub fetch failed** in the pub archive scanner, with exit 137. The cause: Dart 3.14.2's `dartaotruntime` on macOS arm64 is SIGKILLed by the rules' ELF AOT snapshots, and 3.14.2 is rules_dart's new default SDK. The prebuilt macOS scanner is used whatever the SDK.
  - **Fix: two settings**, `dart.toolchain(dart_version = "3.13.5")` and `--repo_env=RULES_DART_TOOLS=source` (F-0093, U-0006). After that, `test //...` passed 500 of 500 with no change to any BUILD file, template or test. (That first log came from the shared disk cache, "Executed 0 out of 500"; the executed runs are the Verifier's uncached run, the fix round's clean runs and the CI run: see the Outcome.)
  - Gate 13's lists re-derived from the target's source: unchanged.
  - **Upstream re-tests:** U-0001 is still open at v0.44.0, and both candidates still hold at v0.49.0.
  - **Gates:** all TL merge gates pass, and the local `ci.sh` passes 13/13. e2e passes 24/24; the Bazel-built app boots on `mc-T-0093-engineer` (created and deleted by the task).
- 2026-12-09 (Engineer, fix round after the TL's `/code-review`; one commit per item):
  1. **Merged `origin/main` `f2eaacdb`** (T-0094 OPT 1, `28236c62`): `.bazelrc` merged without a conflict, keeping both changes. Plan 06 rows T2 and T10 reworded (T10's split is done). The `test //...` counts were re-collected without the two output groups, as executed spawns of a clean run, because an `aquery` lists aspect actions whatever output groups are asked for (11,804 on `f2eaacdb` with and without them). Gate (a) was re-run on the merged tree.
  2. **"For T-0094 after the merge"** (Outcome): every new or moved mnemonic and output suffix at the target, with its commit, and where `tool/perf` doesn't know it yet. `tool/perf` itself is not touched.
  3. **CI repository cache key** now hashes `MODULE.bazel` too (`actionlint` clean).
  4. **No multiplex twin for `DartKernelBig`:** the rules' module compile is singleplex at 0.44.0, and no rules action sets `supports-multiplex-workers`. So `budget16`'s `DartKernel` multiplex cap is inert too; left to P4. Said in `.bazelrc`.
  5. **New check `tool/checks/T-0093-AC3_dart_matches_flutter.sh`** (CI gate 14, a TL merge gate). It verifies that rules_dart's Dart SDK equals the pinned Flutter's `dart-sdk/version` and the `dart_version` pin. 9 unit tests are in `tool/test/dart_matches_flutter_test.sh`, plus a negative control on the real SDK files. `MODULE.bazel` comments at both pins.
  6. **Plan 06:**
     - row 28 corrected: the two links in the test graph are the rules' test runners, not our tools; ours link too, outside the test graph;
     - new row 34: `DartLinkCheck`, `DartCompile`, `DartImportCheck` and the rest, with `b3f9bdb3`;
     - T1 and T7 carry the executed counts.
  7. **Evidence scripts** re-exported runnable: `${MC_WORKTREE:?}` and `${MC_SCRATCH:?}`, no sanitiser (`scripts/export_scripts.py`).
  8. The counts file now points at `kernel-actions.part-*`, and the upstream index date is 2026-12-09.

## Outcome
- **Changes:**
  - `MODULE.bazel`: the pins, plus the 3.13.5 SDK request.
  - `.bazelrc`: `RULES_DART_TOOLS=source`, the preset comment, a `DartKernelBig` cap in `budget16`.
  - `tool/checks/lib/no_generator_in_build.py`: comment only.
  - The patch-queue README.
  - The U-0001 repro ported (`repro/run_v044.sh`).
  - Docs: plan 06 §2.1 (rows 26 to 33) and §2.2 (T1 to T12); F-0093; draft U-0006; the upstream index; ADR-0020.
  - Fix round:
    - the CI repository-cache key (`.github/workflows/ci.yml`);
    - the `DartKernelBig` note in `.bazelrc`;
    - the Dart-matches-Flutter check, with its lib, tests, CI gate 14, the TL merge gate and the `tool/README.md` rows;
    - the `MODULE.bazel` pin comments;
    - plan 06 rows 28 and 34, and T1, T2, T7, T10.
  - **No BUILD file, macro, `buildgen` template, brick, test or generated file changed.** The queue stays empty.

| AC | Evidence (`documents/evidence/T-0093/`) |
|---|---|
| T-0093-AC1 | Log above (`target.txt`, `releases.txt`); plan 06 §2.1 (every commit read: `delta.txt`, `bodies.txt`, `test-paths.txt`; both breaking commits are row 28) and the separate test list §2.2 |
| T-0093-AC2 | `T-0093-AC2_rules_fork.txt`: `check` and `status` pass on the new pins with an empty queue. With a clone of the monorepo, the commit and subdir are present and each URL's tag is its commit. No `.bazelrc.user` |
| T-0093-AC3 (a) | `T-0093-AC3_gates_a_c_compare.txt`: 500 test targets and 5,593 JUnit cases (every testlogs directory: 343 + 157) IDENTICAL to `8da1b00d`'s; 0 not ok. **Fix round:** `fix1/T-0093-AC3_gate_a_rerun.txt`, a clean run of the merged tree (500 of 500 **executed**, no disk cache) against a clean run of `f2eaacdb`: targets and cases IDENTICAL, and identical to the first round's set. (The first round's and the merge gates' `test` logs say "Executed 0 out of 500": the shared disk cache answered them, Verifier D3. The executed runs are this one, the Verifier's uncached run `verifier/item4-branch-test-uncached.log`, and CI) |
| T-0093-AC3 (b) | `T-0093-AC3_gate_b_goldens.txt`: 0 golden or PNG files changed outside `documents/`; 18 golden targets pass. Fix round: still 0 golden files changed against `origin/main`, and the golden targets are among the 500 executed in the clean run |
| T-0093-AC3 (c) | `T-0093-AC3_gates_a_c_compare.txt`, `stock/`: for dev, e2e and perf, the decoded `AssetManifest` (77 keys) and the `FontManifest` are IDENTICAL to stock `fvm flutter build bundle`'s and to `8da1b00d`'s; `app_config.json` and the 87 bundled files are identical. Fix round: `fix1/gate-c/T-0093-AC3_gate_c_rerun.txt`, all IDENTICAL again on the merged tree |
| T-0093-AC3 (d) | `gates/gen_check_all.log` (`tool/gen.sh --check --all` passes); `T-0093-AC3_gate_d_no_generator.md` (gate 13: no `l10n.yaml`, no generator target or action); `T-0093-AC3_gate13_derivation.txt` (the lists re-derived at the target). Fix round: `fix1/gates/gen_check_all.log`, `fix1/gates/no_generator.log` |
| T-0093-AC3 (e) | `gates/`: `mcgen_gates`, `wire`, `buildgen`, `checkall`, `lintall`, `fixtures`, `gencheck`, `pubspec_data` and `no_generator` exit 0; `ci-local/` 13/13. **Fix round, on the merged tree:** `fix1/gates/summary.txt` (all 21 TL merge gates exit 0, the new `dart_matches_flutter` included; 0 dirty files) and `fix1/ci-local/summary.txt` (**14/14**). Gate 14: `fix1/dart_matches_flutter.md` |
| T-0093-AC4 | `e2e/e2e-summary.md` (24/24 PASS on a private `mc-T-0093-engineer-<pid>`, deleted); `boot/boot.txt` and `boot/boot-dev.png` (the `--config=sim` app on `mc-T-0093-engineer` runs after 12 s and shows home with Inter and `env=dev`; deleted); `e2e/simctl-diff.txt` (IDENTICAL). **Fix round:** `fix1/e2e/e2e-summary.md` (24/24 PASS on `mc-T-0093-engineer-36529`, deleted; `fix1/e2e/simctl-diff.txt` IDENTICAL) and `fix1/boot/` (runs after 12 s, `env=dev`; deleted, list IDENTICAL). A first fix-round e2e attempt was stopped by a time limit at target 23 and left its simulator; it was deleted by hand: `fix1/sims/e2e-interrupted.md` |
| T-0093-AC5 | CI run 48276833934 on `49533ac1` (the first-round head): **green, 13 gates, 1,826 s**, on a clean GitHub macOS runner, so the two macOS settings also work without warm caches (TL). The fix-round head is pending the TL's push |
| T-0093-AC6 | ADR-0020's target line; plan 06 §2.1 and §2.2; F-0093; U-0006; the upstream index (U-0001 still open at v0.44.0, `upstream/u0001_run_v044.txt`; both candidates still hold, `upstream/candidates_at_target.txt`); `T-0093-AC6_action_counts.md` (before and after; fix round: executed spawns after OPT 1) |
| Verifier | `verifier/verification-report.md` (on `49533ac1`): PASS, defects D1 to D3 all low, and all corrected in the fix round (D1: 56 labels in both test configurations, 23 first-party, not 71; D2: the Dart pin is the repository-phase tools' SDK, every build action runs on Flutter's Dart; D3: the executed test runs are cited above) |

- **Action counts** (`T-0093-AC6_action_counts.md`):
  - **`test //...`, executed spawns of a clean run** (fix round; after T-0094 OPT 1, so no analysis or format; before `f2eaacdb`, after `b81d4725`): **3,662 → 4,049**.
    - +328 `DartOutlineStable`.
    - +52 `DartKernel`, +4 `DartKernelLink`, +2 `DartLinkCheck` and +1 `DartCompile`, all for `exe` binaries now linking from modules. These are our two tools' pub closures and the rules' test runners and `link_check`.
    - Everything per test is unchanged.
  - `test //...`, configured graph (`aquery`, the same with or without output groups): 11,804 → 12,238. That is +421 `DartOutlineStable`; `DartKernel` 934 → 937, `DartKernelLink` 504 → 506, `DartLinkCheck` +2, `DartCompile` +1, `DartImportCheck` +1.
  - The app build (`aquery --config=sim`): 1,657 → 1,971. That is +302 `DartOutlineStable`; `DartKernel` 315 → 317, `DartLinkCheck` +1, `DartKernelLink` +1, `DartCompile` +1, `DartImportCheck` +1.
  - **56 labels compile in both test configurations, 23 of them first-party** (`darwin_arm64-fastbuild` and the pure-Dart tests' `-ST-5d9b44f4dbf9`), before and after. 71 labels compile in more than one configuration if the exec configurations are counted too; the other 15 are external packages compiled in a target and an exec configuration (T-0093 Verifier D1, `verifier/aq/*-kernel-multi-config.txt`).
- **For T-0094:** plan 06 §2.2 is the list of test-related changes, with their knobs. The per-action kernel list is `after/kernel-actions.part-*` (mnemonic, configuration, label).

### For T-0094 after the merge
`tool/perf` was not changed (T-0094 owns it). Sources: `fix1/mnemonics-and-suffixes-by-source.txt` (Starlark of both pins), `fix1/aquery-diff-test.txt` and `fix1/aquery-diff-app.txt` (our graphs), `fix1/spawns-by-label.txt` (executed).

**New or moved mnemonics:**

| Mnemonic | Commit | What it is | Ours? | Where `tool/perf` misses it |
|---|---|---|---|---|
| `DartOutlineStable` (new) | rules_dart `1862e576`, rules_flutter `498d29dc` | Copies a module's `<name>[.flutter].koutline.raw` to `<name>[.flutter].koutline`. One per library module, in every configuration. Not a worker; not in `--worker_*` caps | test graph +421, app +302; 328 executed in a clean `test //...` | `test_anatomy.py` `KERNEL`, `edit_baselines.py` `KERNEL` and every `bounds/*.json` `groups` lack it. An edit's spawn count rises by one per recompiled module, in no group |
| `DartLinkCheck` (existing, now on by default) | `b3f9bdb3` (breaking; the rule exists at 0.38.0 as an opt-in) | The `dart:mirrors` check of a `dart_binary` that links modules; writes `<name>.link_check` | test graph +2, app +1; executed +2 (`//tool/mc_arch_check:bin`, `//tool/l10n_check:bin`) | Not in any `KERNEL` tuple or `bounds` group |
| `DartKernelBig` (new) | `17114056` (pool), `b3fa705e` | The module compile of a library of 2,048+ sources: same action, own worker pool | none (no package that large) | Not in `KERNEL`; it would be missed if a package grows |
| `DartKernel` for binaries' module closures (more spawns) | `b3f9bdb3`, `770f68cc` | `dart_binary` `exe` / `aot-snapshot` compiles its closure as modules plus an `<name>.entry.kmod` | executed +52 (18 pub modules and 4 own in the target configuration for our tools; 30 in exec for the rules' tools) | `test_anatomy.kernel_kind` calls any `.entry.kmod` an "entry" before it looks at `-opt-exec/`. So the rules' runners' entry modules count as test entry points, and our tools' fastbuild modules count as test libraries |
| `DartKernelLink` for binaries (more spawns) | `b3f9bdb3` | Links a binary's modules; writes `<name>.linked.dill` | executed +4 (our two tools, the two rules runners) | `kernel_kind` calls every non-base link a test "link" |
| `DartCompile` / `DartImportCheck` for `@rules_dart//dart/private/tools:link_check` | `b3f9bdb3` | The check's own tool, AOT in exec. Not in `PREBUILT_TOOLS`, so always built | +1 / +1 in each graph; executed +1 `DartCompile` | A one-off tool build |
| rules_flutter's `DartKernel` literal (gone) | `68af96b8` | Flutter module compiles now take their mnemonic from rules_dart's `kernel_mnemonic` (so `DartKernel` or `DartKernelBig`) | same mnemonic today | none |

**New or renamed output suffixes:**

| Suffix | Mnemonic | Commit | Notes |
|---|---|---|---|
| `<name>.koutline.raw`, `<name>.flutter.koutline.raw`, `<name>.flutter_registrant.koutline.raw`, `<name>.app_debug.tracked.flutter.koutline.raw` | `DartKernel` | `1862e576`, `498d29dc` | The module compile's outline. It was `.koutline`; `.koutline` now comes from `DartOutlineStable`. `test_anatomy.input_class` matches `.koutline`, not `.koutline.raw`. Dependents read `.koutline`, so the classification holds, but a `DartKernel` output digest of the outline is now `.raw` |
| `<name>.koutline` (all variants) | `DartOutlineStable` (was `DartKernel`) | same | The file the dependents read; an equal copy is an action-cache hit |
| `<name>.app_debug.tracked.flutter.env`, `<name>.app_debug.tracked.flutter_registrant.env` | `DartKernel` (app debug modules) | `68af96b8` | The environment keys a module read (flavour sharing). `.fixup` is declared by the same commit but absent from our graphs (no flavours) |
| `<name>.dart_analyzer_summary.summary.unused_inputs` | `DartAnalyzerSummary` | `4f7e8428` | The summary's unused-inputs list (row T2) |
| `<name>.dart_analyzer_summary.summary.digest` | `DartAnalyzerSummary` | `af4da720` | Per-library API digests, not read by anything yet |
| `<name>.linked.dill` | `DartKernelLink` (binaries) | `b3f9bdb3` | A binary's linked kernel; tests still write `.dill` and `.dart.vm_test.vm.app.dill` |
| `<name>.link_check` | `DartLinkCheck` | `b3f9bdb3` | A stamp |
| `<name>.entry.kmod.package_config.json` | `FileWrite` (app graph) | `b3f9bdb3` | `merge_plists`'s entry module |

**A body-only edit** (the Verifier's measurement, `verifier/verification-report.md` item 6: `utility/mc_prelude` `Result.fromAction`). The baseline and the branch behave the same: 2 `DartKernel` (one per test configuration), 0 `DartOutlineStable` executed (cache hit), 331 `DartKernelLink`, and 323 of 500 tests re-run, the same labels. The outline copy does not reduce re-runs for this edit. The baseline already stopped recompiling at the edited library; the re-runs come from relinking and from every test depending on its linked kernel.

**Bounds:** every `tool/perf/bounds/*.json` records `pins` 0.38.0 / 0.42.0. A new-pins bounds file needs `DartOutlineStable` in a group (with `K` or its own), and `DartLinkCheck` with `L` if a bounded edit reaches a `dart_binary`. The `Az` and `Fmt` groups no longer occur under `test` after OPT 1.
- **Pending items for the TL:**
  - (1) Drop the two macOS settings when a release ships Mach-O snapshots (F-0093 says how to check).
  - (2) U-0006 to file with the others once Q-013 allows.
  - (3) `rules_dart-v0.44.0`'s `dart/dev.bazelrc` and closed outlines are T-0094's to try (plan 06 §2.2 T5 and T10).

# T-0084 narrow Verifier report: queue patch `ai_rules_dart/0004` (shared external-package staging for `dart_analyze`)

**Verdict: PASS.** No correctness defect found. Two low-severity documentation inaccuracies are listed under Defects. Neither blocks the merge.

- **Code under test:** `a975c3c1` (`fleet/T-0084-symlink-staging`), checked out detached.
- **Baseline:** `origin/main` `acc80346`, in a separate `git worktree` under `/tmp`.
- **Verifier:** an independent agent (ADR-0015 exception: rules patch). I fixed nothing. I did not edit the patch, product code, tests or anyone else's documents.
- **Conditions:** on battery, with other work building. Only counts, bytes and diagnostics are reported, never times.
- **Output bases:** all mine, `/tmp/mc-ob-T-0084-verifier-*`. Every Bazel run went through `tool/bazelw`.

**Evidence layout:**
- `logs/`: raw logs, with personal paths replaced by `<worktree>`, `<scratch>` and `~`.
- `scripts/`: my own scripts, which produced the logs.
- `item1-queue.log`.

## 1. The queue is sound: PASS
- **Command:** `scripts/item1.sh`, which runs `tool/rules_fork.sh check`, the list of patch files, the `MODULE.bazel` patch list, a look for `.bazelrc.user`, and a blob comparison of each of 0001 to 0003 against `origin/main`.
- **Evidence:** `item1-queue.log`.
- **Results:**
  - `check ai_rules_dart: 4 patch(es) apply strictly on pin e7163aab8f91`, and the flutter queue is empty. Exit 0.
  - `MODULE.bazel` lists exactly the 4 files on disk, 0001 to 0004.
  - There is no `.bazelrc.user`, and none is tracked.
  - 0001, 0002 and 0003 have the same blob SHA on HEAD and on `origin/main` (`cmp` agrees: byte-identical).
  - The flutter queue is unchanged. The only `MODULE.bazel` change is the added 0004 line.

## 2. Visibility is not widened: PASS
Probes are throwaway and were never committed (`scripts/probe_write.sh`, `scripts/probe_rel.sh`; run by `scripts/probe_run.sh`):
- **A local external repo `@zzv_ext`.** Package `vfoo` is owned by three libraries: `vfoo_a` = {a}, `vfoo_ab` = {a, b} and `vfoo_b` = {b}. Package `vbar` = {bar, secret}.
- **Consumers in `//zz_verify/...`.**
- **The same tree on both sides.** Each side is built uncached (`--disk_cache=`) in summary mode and in source mode (`--@rules_dart//dart:analyzer_summaries=false`), with the `dart_analyze`, `dart_format`, `dart_fix_fixes` and `dart_fix_manifest` groups.
- **Unsandboxed.** Workers run with the local default, with no `--worker_sandboxing`.

### 2a. A target cannot reach a package outside its closure, even when that package's shared copy is on disk
**`package:` imports** (`logs/p1-*-{summary,source}.log`):
- `zzv_pure` (deps: `path`) reports `uri_does_not_exist` for `package:collection/…` and `package:vbar/bar.dart`, in both modes and on both sides.
  - The shared copies `…/pub_deps__collection/collection.dart_analyze_pkg/collection` and `…/zzv_ext/vbar.dart_analyze_pkg/vbar` exist in the same output base, made by `zzv_ui` and `zzv_c_bar`.
- `zzv_ui` (Flutter) reports `uri_does_not_exist` for `dio` and for `package:vbar/secret.dart`.
- `zzv_c_sub` sees only {a}, while the {a, b} copy of `vfoo` exists for `c_super`. It reports `uri_does_not_exist` for `package:vfoo/b.dart`, plus `undefined_function fooB`.

**Relative imports that climb out of the staged file into another target's staging** (`logs/p2-*.log`; on disk the copies already existed from the p1 run):

| Probe | Patch side target | Base side target (old layout) | Result, both sides |
|---|---|---|---|
| r1: `vfoo` in the closure through `vfoo_a`; import `b.dart` from the **other** copy | `…/vfoo_ab.dart_analyze_pkg/vfoo/lib/b.dart` | `c_super`'s `.extpkgs/vfoo/lib/b.dart` | guard: `… is not a declared input`, in the summary build (`DartAnalyzerSummary`, `DartAnalyze`), the source build (`DartAnalyze`) and `DartFix` |
| r2: `collection`, outside the closure | `…/collection.dart_analyze_pkg/collection/lib/collection.dart` | `ui`'s `.extpkgs/collection/…` | guard refusal in every action, as in r1 |
| r3: the target's **own** listed copy (control) | `…/vfoo_a.dart_analyze_pkg/vfoo/lib/a.dart` | own `.extpkgs/vfoo/lib/a.dart` | refused in summary mode (not a staged root there); accepted by the guard in source mode and `DartFix`, then `uri_does_not_exist` from the analyzer. The same on both sides |

The guard also scans the shared copies in a real action. A package whose `lib/q.dart` exports an undeclared `hidden.dart` (`scripts/qux.sh`, `logs/qux-*.log`) gives this on the patch side:

`fix_runner: …/vqux.dart_analyze_pkg/vqux/lib/q.dart export 'hidden.dart' is not a declared input.`

The base side gives the same refusal for `.extpkgs/vqux/lib/q.dart`. On both sides the consumer gets `undefined_function hidden`.

### 2b. A shared copy is used only on an exact file-set match
This was checked on the patch side from the staged `package_config.json` and `shared_pkgs_manifest.txt` on disk, and from `aquery` over `mnemonic("Symlink|DartCopyTree", …)`:

| Consumer | Files of `vfoo` it would link | Records offered | Used |
|---|---|---|---|
| `c_sub` (`vfoo_a`) | {a} | {a} | the `vfoo_a` copy (it holds only `lib/a.dart`); `b` does not resolve |
| `c_split` (`vfoo_a` + `vfoo_b`) | {a, b} | {a}, {b} | **no match**: per-file links `zzv_c_split.dart_analyze.extpkgs/vfoo/lib/{a,b}.dart`, rootUri `../../zzv_c_split.dart_analyze.extpkgs/vfoo`, and an empty manifest |
| `c_super` (`vfoo_a` + `vfoo_ab`) | {a, b} | {a}, {a, b} | the `vfoo_ab` copy |

On the per-file path the diagnostics are correct: `c_split` analyses with no `vfoo` error, and they are identical to the base side (§3).

## 3. Diagnostics are unchanged: PASS
- **The seeded tree** (`scripts/probe_write.sh`):
  - lint errors (the logs report `unused_local_variable`, `directives_ordering`, `always_put_control_body_on_new_line` and `inference_failure_on_untyped_parameter`, alongside the type errors `undefined_*` and `return_of_invalid_type`);
  - format errors in `zzv_ui` and `zzv_pure`;
  - a transitive-only import (`clock`, through `intl`);
  - imports from outside the closure (`dio`, `collection`, `vbar`);
  - the `vfoo` subset and superset consumers.
- **My comparison** (`scripts/diagcmp.py`, not the engineer's normaliser):
  - It drops only Bazel progress and summary lines.
  - It replaces just the workspace and output-base roots with `<WS>` and `<OB>`, and the `(from aspects [...])` list, to which the patch adds one aspect.
  - Package names, staged paths and numbers are compared verbatim.
- **Diagnostics results:**
  - `logs/diagcmp-p1-summary.txt`: 30 = 30 lines, **identical**.
  - `logs/diagcmp-p1-source.txt`: 31 = 31 lines, **identical**.
  - `logs/diagcmp-p2-{summary,source}.txt` (with the r1 to r3 probes added): every differing line is an r1, r2 or r3 line, whose import path is layout-specific by construction. The only other difference is Bazel's one-off `Use --verbose_failures` hint. A count of other differing lines gives 0 in both modes.
- **Fix, format and stamp outputs** (`scripts/o4.py` on the two probe output bases, `logs/o4-probes.json`):
  - 73 first-party files were compared, with identical file sets.
  - The only difference is `zz_verify/r3/…fixes/…/zzv_r3.dart`. Its input file differs by construction, since the import names the side's own layout.

## 4. The stale-manifest hole is really closed: PASS
`scripts/stale.sh` was run twice on the patch side, in one output base, in source mode, with `DartAnalyze` and `DartFix`. A relative import into `vbar`'s shared copy is kept across these steps:
- **A:** depends on `vbar`.
- **B:** no dependencies at all, so no external package is staged.
- **C:** depends on `vbar` again (the reverse transition).
- **D:** depends on `vfoo_a` only (a changed dependency set).

| Step | manifest on disk | `vbar` copy on disk | guard |
|---|---|---|---|
| A | `…/vbar.dart_analyze_pkg/vbar` (71 B) | yes | accepts (0 refusals) |
| B | **0 bytes** (rewritten) | yes | **refuses** in `analyzer_summary` and `fix_runner` (2) |
| C | `…/vbar.dart_analyze_pkg/vbar` | yes | accepts (0) |
| D | `…/vfoo_a.dart_analyze_pkg/vfoo` only | yes | **refuses** (2) |

- **The two runs:**
  - `st1` ran with the default strategies: workers, unsandboxed, and `DartFix` darwin-sandboxed. Evidence: `logs/stale-st1-summary.txt`.
  - `st2` ran with `--spawn_strategy=local`, every action unsandboxed. Evidence: `logs/stale-st2-local-summary.txt`.
  - Per-step logs: `logs/stale-st{1,2}-{A,B,C,D}.log`.
- **Related transition:** per-file links go stale when a consumer switches from per-file staging to a shared copy (`scripts/stale_ext.sh`, `logs/stale-ext-summary.txt`). The old `.extpkgs/vfoo/lib/b.dart` link is gone after the rebuild, and the guard refuses the import, as on the base side.

## 5. Outputs are byte-identical: PASS
- **Command** (`scripts/side.sh`, one fresh output base per side, the same sequence on each, `--remote_download_outputs=all --lockfile_mode=error`): `build --config=lint //...` (B4), the two `aquery` runs, `test //...` (B3), then `build --config=sim //app/mini_client:mini_client_ios` (B1). All builds and tests exited 0 on both sides.
- **Comparison:** `scripts/o4.py`. It hashes every regular file under `bazel-out/*/{bin,testlogs}` that is not under `bin/external/`.
  - It sets aside only the staged-project layouts (`.dart_analyze*.{proj,extpkgs,scratch}/` and `.dart_analyze_pkg/`), and reports them separately.
  - `.runfiles_manifest` files are compared after the output-base and workspace roots are replaced.
  - `test.cache_status` files (Bazel's test-cache proto, which embeds the absolute output-base path: 247 per side) are counted, not compared.
- **Result** (`logs/o4-B4B3B1.json`): **18,246 first-party files compared, 0 differing, 0 only on one side.** This includes `mini_client_ios.ipa`, `App.framework/App` and `mini_client_app.dill`.
  - In the staged layout, 2,554 files are common and identical.
  - The patch side has 371 more files. They are the new, all-empty `shared_pkgs_manifest.txt` files (`find … -size +0` gives 0).
  - No `.dart_analyze_pkg` tree is materialised by B1, B3 or B4. Only `DartFix` and source mode read the copies.
- **Not compared:** B2 (optional).
- **Caveat:**
  - With the shared disk cache, almost every action on both sides was a disk-cache hit: B4 has 2,913 hits; B3 has 247 cached test results on each side. The O4 identity therefore covers outputs that the engineer's earlier runs put in the cache.
  - The uncached comparison is the probe tree in §3 (`--disk_cache=`), which also matched.

## 6. The counts hold: PASS
`aquery … --output=summary` on my output bases (`logs/{base,after}-aquery-{B4,B3}.txt`):

| Query | Symlink base | Symlink patch | Change |
|---|---|---|---|
| B4 `aquery --config=lint 'set(//...)'` | 700,436 | 139,745 | **−80.05 %** |
| B3 `aquery --output_groups=+dart_analyze,+dart_format 'tests(//...)'` | 493,587 | 37,037 | **−92.50 %** |

- **Exact match:** both rows equal the claimed numbers.
- **Other mnemonics:**
  - B4 total actions: 717,636 → 157,670.
  - `DartAnalyze`, `DartFormat` and `DartFix` are unchanged: 329, 329 and 358.
  - `FileWrite`: 13,081 → **13,806**.
- **Remaining Symlink families:** on the patch side, B4 has **0** `.extpkgs/` links. The rest are `proj` 43,636, `summary.proj` 2,201, `format.proj` 811, `pkg_roots` 89,153 and `summary_root` 1,228 (`logs/after-B4-symlink-families.txt`).
- **Executed B4 actions:** 110,919 (base) → **111,290** (patch). The +371 are the manifest `FileWrite`s (see Defect 1).

## 7. The tests are real: PASS
- **Clean patched fork:** the fork was checked out with `MC_FORK_DIR=/tmp/… tool/rules_fork.sh checkout ai_rules_dart`, from a separate `/tmp` worktree, so `.bazelrc.user` never touched mine. It has 4 commits over the pin.
  - The command (`scripts/forktests.sh`, `--disk_cache=`) runs `//dart/tests:analyze_pkg_staging_test`, `//dart/tests/shared_pkg_staging_fixture:all`, `//dart/private/tools:directive_guard_test` and `//dart/tests:project_staging_test`.
  - Result: **23/23 pass** (`logs/fork-clean.log`). This includes `probe_no_external_test`, from the fix round.
- **Reverting the covered behaviour** (fork checkout only; each change was discarded before the next):

| Revert | Diff | Tests that fail |
|---|---|---|
| M1: accept a copy that holds a **superset** of the consumer's files | `logs/fork-M1.diff` | `analyze_pkg_staging_test_test_1` (subset/superset), `_test_2` (picks the matching record). 2 fail |
| M2: declare the manifest only when shared roots exist (the pre-fix-round behaviour) | `logs/fork-M2.diff` | `probe_no_external_test`, `probe_missing_file_test`. 2 fail |
| M3: the guard ignores `shared_pkgs_manifest.txt` | `logs/fork-M3.diff` | `directive_guard_test`. 1 fails |

- **After reverting:** `git checkout -- .` left the fork with 0 changes, and the tests pass 23/23 again (`logs/fork-reverted.log`). The fork directory and its worktree, including `.bazelrc.user`, were deleted afterwards.
- **Repo gates:**
  - `test --lockfile_mode=error //...` gives `Executed 0 out of 247 tests: 247 tests pass` (`logs/after-B3.log`; cached results, whose action keys are the same as on the base side).
  - `build --config=lint //...` exits 0 (`logs/after-B4.log`).

## Defects (by severity)
1. **Low (documentation): F-0084 and the T-0084 Outcome state numbers from before the fix round.**
   - **What the documents say:**
     - "executed actions unchanged in all four" and B4 "110,919 → 110,919";
     - "`FileWrite` in B4 `//...`: 13,081 → 13,434".
   - **What I measured:** since the fix round declares the manifest for every exec-root project, a clean B4 runs **111,290** actions (+371 `FileWrite`, internal, no spawn), and `FileWrite` in `//...` is **13,806**.
   - **Reproduce:** `scripts/side.sh` on both sides, then compare the final line of `logs/base-B4.log` with `logs/after-B4.log`, and the `FileWrite:` line of `logs/{base,after}-aquery-B4.txt`.
   - **Impact:** none on correctness. The table should be refreshed.
2. **Low (documentation): F-0084 still records as open the residual risk that the fix round closed.** The last bullet ("Residual risk, documented: a project that once had `shared_pkgs_manifest.txt` and later stages no external files at all no longer declares the file…") contradicts the task log entry of 2026-12-02 and the code. The hole is closed (§4).
   - **Reproduce:** read F-0084 §Implications, then run `scripts/stale.sh <logs> stX --spawn_strategy=local`.

## Risks on a larger tree (not defects today)
- **Silent loss of the saving, never of correctness.** Sharing needs one record whose file set equals the consumer's. These cases fall back to per-file links without saying so:
  - a package name owned by two repos in one closure (for example the Flutter `pub_deps` and the rules' `ext_pub_deps` copies of `collection`);
  - a package split over several libraries (the `c_split` case);
  - generated files inside an external package.

  Today B4 has 0 fallbacks. A cheap guard would be a count of `.extpkgs/` links in the perf harness.
- **Analysis-time Starlark still grows with targets × closure.** Per analysed target, `shared_external_index` flattens the closure's record depset, and `shared_external_record` sorts the paths of every external package.
  - The actions are gone, but this CPU is not. AC5's timing (PENDING AC) is what will show it.
- **Relative paths across configurations.**
  - The manifest and rootUris are relative paths from the project to the owner's copy, and the copy sits in the owner's configuration.
  - Under `--experimental_output_paths=strip` (path mapping), a project and a copy in two different configurations would be spelled with the same stripped segment. A baked relative path would then be wrong.
  - This is not used here. Keep it in mind if path mapping is enabled.
- **The F-0084 plan to reuse the aspect from the codegen rules.**
  - Attaching `dart_analyze_package_staging` through another attribute path declares the same `<lib>.dart_analyze_pkg/<pkg>` trees again.
  - Bazel accepts this only while the two actions are byte-identical (shareable). Check for action conflicts when that lands.
- **The copies are real copies (`DartCopyTree`).** Disk use grows with packages × configurations. It is materialised only when `DartFix` or source mode runs.

## What I did not check
- **B2** (`--config=device`) O4 and counts: optional, skipped.
- **Wall times, null-build times and server heap** (AC5 and the heap claim): not measured, per the brief.
- **The full fork `//dart/...` suite:** I ran only the patch's new and touched suites, so I did not re-run the engineer's 1,073-passed / 6-pre-existing-failures result.
- **Sandboxed (`--config=ci`, `--worker_sandboxing`) runs of the probes**, and Linux or remote execution.
- **`dart_web_application`** (`link_ext_under_proj`, where sharing is disabled; only its now always-present empty manifest is new).
- **The U-0003 upstream repro** (`repro/run.sh`) and `tool/perf/staging_ab.py` / `symlink_families.py` themselves: I read them, but did my own comparisons instead.
- **The 247 tests' runtime behaviour:** not re-executed uncached. Their action keys are equal on both sides, so the patch changes none of their inputs.

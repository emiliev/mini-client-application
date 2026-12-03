# F-0084: Per-file symlink staging: the root cause per family, and what sharing the external packages buys

- **Date:** 2026-11-28
- **Author:** crew: Engineer (T-0084)
- **Type:** Bug root cause, Benchmark
- **Related:** T-0084, F-0082 (H3), U-0003, plan 04 KD-1, X-12, X-13; queue patch `ai_rules_dart/0004`

## Summary
- **Four families make the `Symlink` actions.** They are counted with `aquery` on the B4 graph (`--config=lint`, `set(//...)`, 700,436 links):

  | Family | Count | Share |
  |---|---|---|
  | `dart_analyze` external packages (`<t>.dart_analyze.extpkgs/`) | 560,691 | 80 % |
  | codegen `pkg_roots` | 89,153 | 13 % |
  | `dart_analyze` main-repo sources (`<t>.dart_analyze.proj/src/`) | 46,648 | 7 % |
  | kernel-module stages, summary roots and others | 3,944 | under 1 % |

  Each one is a `ctx.actions.symlink` per file **per consuming target**.
- **The open question in U-0003 is answered: no package is "split".**
  - Since upstream commit `f7a0b7c1` ("stage all from-source and uncovered dependency package roots"), `stage_dart_project` never points a rootUri at a package in place.
  - `external_package_placement` is called only by its unit tests, and the module docstring's "direct mode: nothing is copied per analyzed target" is stale.
  - Every external package of every analyzed closure is linked file by file, on purpose: a rootUri at `external/<repo>` would let an unsandboxed action read undeclared files.
- **Most of these links are created but never run.**
  - In this repo every analyzed target uses summary mode, which stages only the target's own files.
  - The full-closure project, and with it all 560,691 extpkgs links, is consumed only by `DartFix`, which neither `--config=lint` nor `test` requests.
  - So a clean B4 executes **0** extpkgs links. Its 110,919 executed actions are mostly the 86,850 codegen `pkg_roots` links.
  - The cost of the extpkgs family is therefore in **analysis**: graph size, server heap, and analysis after a restart. It is not in the warm null build, which re-checks only the executed set.
- **The fix (queue patch 0004, U-0003) stages each external package once.** A new aspect, `dart_analyze_package_staging`, is required by `dart_analyze` and propagates like `dart_analyzer_summary`. It copies each external package into one tree artifact, declared by the library that owns the package.
  - **What a project reads.** A project reaches the copy only when the copy holds exactly the files it would have linked (the same exec paths). Any other package is linked as before, so no target can see more or fewer files.
  - **The guard still scans the copies.** They are listed, project-relative, in `.dart_tool/shared_pkgs_manifest.txt`, and `projectStagedRoots` (the staged-directive guard) scans them as it scans `<t>.extpkgs`.
  - **Counts, B4:**
    - created actions 728,120 → 167,947 (−76.9 %, BEP);
    - `Symlink` actions in `//...` 700,436 → 139,745 (**−80.0 %**, aquery);
    - all extpkgs links 560,691 → 0.
  - **Counts, B3:** the test targets' `Symlink` actions 493,587 → 37,037 (−92.5 %).
  - **Server heap after a restart and a null build:** B4 546 → 372 MB (−32 %), B3 495 → 354 MB (−28 %).
  - **Unchanged:** the executed actions in B1 to B4, B1 and B2 in every count, and every first-party output byte.
- **The next lever is codegen `pkg_roots`, which is what actually runs.** It is 78 % of the executed B4 actions, and 51,698 of B1's 90k links. The fix plan is below; it waits for T-0083 (`dart_codegen.bzl`).

## Evidence

### Families (T-0084-AC1)
B4 = `aquery --config=lint 'mnemonic("Symlink", set(//...))'` on `origin/main` `39a43963`, classified by `tool/perf/symlink_families.py` (`documents/evidence/T-0084/aquery-B4-base-symlink-families.json`). Executed = links present on disk after a clean B4 build.

| Family | Created (B4) | Owning targets | Executed (B4 clean) | Declared by | Why per target |
|---|---|---|---|---|---|
| `analyze.extpkgs`: `<t>.dart_analyze.extpkgs/<pkg>/…` | **560,691** (86 packages, 4,721 distinct files) | 353 analysed targets, 2,280 links each for an app test | **0** | `dart/private/project_staging.bzl` `_stage_external_links`, from `_stage_external`, from `stage_dart_project(copy_external = False)`, from `analyze_targets.bzl` `stage_config_project`, from `dart_analyze_aspect.bzl` `_analyze_stage_all` (the full closure, every analysed target, even with `no-dart-analyze`) | An aspect declares outputs only in its target's package, and the staged project is named for the target. Since `f7a0b7c1`, no rootUri may name `external/<repo>` (hermeticity under local and worker strategies), so each target links its own copy of every file |
| `codegen.pkg_roots`: `<t>.pkg_roots.<digest>/<pkg>/lib/…` | 89,153 | 163 codegen targets, about 2,400 each for a Flutter closure | **86,850** | `dart/private/common.bzl` `synth_package_config`, then `_synth_stage_package`, for `dart_codegen`, `dart_aggregate_codegen` and `dart_sqlcodegen` | One `package_config.json` per codegen action. Since `f7a0b7c1` every package of the closure is staged; the digest directory guards against stale links |
| `analyze.proj.src`: `<t>.dart_analyze.proj/src/…` | 46,648 | 358 | 2,747 | `project_staging.bzl` `_stage_src_links` | Main-repo closure sources are laid out under one `src/` per project, with stub pubspecs, so lints see each package root |
| `kmod.stage`, `summary_root`, other | 2,551 + 1,228 + 165 | | 3,097 + 3,463 + 330 (all configurations) | kernel-module staging; `dart_analyzer_summary.bzl` | small |

The upstream-pinned repro (`documents/upstream/U-0003-per-target-symlink-staging/repro/run.sh`, `documents/evidence/T-0084/repro-u0003.txt`) shows the growth on its own: each extra Flutter library over `flutter` and `intl` adds **1,480** extpkgs links (N = 1, 2, 4, 8 gives 1,480, 2,960, 5,920, 11,840). With the patch, the count is 0 at every N.

### Where the null build goes (correction to F-0082 H3)
F-0082 attributed the 3.3 to 4.0 s warm null build to "walking these actions". The counts do not support that for the extpkgs family:
- A clean B4 executes **110,919** of 728,120 created actions, and **none** of the extpkgs links. On disk, the executed links are `pkg_roots` 86,850, `summary_root` 3,463, `kmod.stage` 3,097 and `proj.src` 2,747.
- A warm null build re-checks only that executed set. BEP `outputArtifactsSeen` is 130,639 before and 131,005 after the patch.
- Skyframe nodes after the invocation are 227,487 before and 229,109 after: actions live inside their `ActionLookupValue`s, not as nodes.

**Expected:** the patch leaves the warm null build (K2.1) about where it was, and lowers analysis after a restart (K2.2: "Load and analyze" 8.1 s at B4 in F-0082) and the heap. The timed A/B is **PENDING (AC)**. The warm null-build lever is `pkg_roots`.

### Counts before and after (T-0084-AC4)
Before = `origin/main` `39a43963`; after = the branch. Each side has its own fresh output base (`base2`, `after3`), the same command sequence and the shared disk cache. Files: `documents/evidence/T-0084/`.

| Build | Created actions (BEP) | Executed (BEP) | `Symlink` (aquery) | Heap after restart + null build |
|---|---|---|---|---|
| B4 `build --config=lint //...` | 728,120 → 167,947 (−76.9 %) | 110,919 → 110,919 | `set(//...)` 700,436 → 139,745 (−80.0 %) | 546 → 372 MB (−32 %) |
| B3 `test --build_tests_only //...` | 604,258 → 148,059 (−75.5 %) | 248 → 248 (after B4) | `tests(//...)` 493,587 → 37,037 (−92.5 %) | 495 → 354 MB (−28 %) |
| B1 `--config=sim` app | 92,466 → 92,466 | 87,837 → 87,837 | unchanged | 302 → 303 MB |
| B2 `--config=device` App.framework | 86,657 → 86,657 | 84,838 → 84,838 | unchanged | |

- **Other numbers:**
  - `FileWrite` in B4 `//...`: 13,081 → 13,434. A full-closure project with external files gets one `shared_pkgs_manifest.txt`.
  - `DartCopyTree`: +165 created, on the pub spokes. They run only when a project that reads a copy runs (`DartFix`, or source-mode analysis).
- **Second pair, an earlier output-base pair with B4 history only:** heap after the clean build 474 → 269 MB; after restart and null build 467 → 295 MB.
- **Measured:** on AC power at the end, but with other crew building (load 60 to 95), so these are counts only. No time is reported.

### Correctness (T-0084-AC3, KD-1)
- **O4, B1 to B4** (`tool/perf/staging_ab.py`, `T_0084_AC3_o4_B1-B4.json`): **18,160 first-party files, 0 differing, identical file sets**. This includes `mini_client_ios.ipa`, both `App.framework/App` and both `mini_client_app.dill`. Outputs were downloaded with `--remote_download_outputs=all`.
  - Excluded, each with a reason in the script: the staged-project trees (the layout under change), `*-N.params` and `*.unused_inputs`, which only a locally executed spawn writes (a disk-cache hit restores outputs, not these), and runfiles manifests.
  - Without the download flag, the default build-without-the-bytes leaves different intermediates on disk on each side. That is a gotcha for any O4 run with a disk cache.
- **Diagnostics on a seeded-error tree** (`T_0084_AC3_seed*.diag`, built by `T_0084_AC3_seed.sh` / `T_0084_AC3_seed_run.sh`, not committed):
  - **The tree:** a `flutter_library` and a `dart_library`, with lint errors, format errors, an import of a transitive-only package (`clock`) and imports of packages outside the closure (`dio`; `collection` for the pure library, whose shared copy exists in the same build for the Flutter one).
  - **Both modes:** built in summary mode and in source mode (`--@rules_dart//dart:analyzer_summaries=false`, where the full staged project with the shared copies is what the analyzer reads), with `dart fix` outputs.
  - **Result:** the normalised diagnostics are **identical** in both modes: 20 and 21 lines. `uri_does_not_exist` for `dio` and for `collection` stays, so **staging does not widen what a target can see**. The `.fixes/` and `.fix_manifest.json` outputs are byte-identical (`T_0084_AC3_seed_outputs_o4.txt`).
- **Fork tests** (`fork-tests-*.txt`): `//dart/...` gives 1,073 passed, 3 failing locally and 3 failing to build. The same 6 fail on the unpatched queue (1,062 passed): `kernel_module_test`, `app_jit_snapshot_test`, three `defines_fixture` builds (exit 247), and `corpus:exports_test` (patches 0001 to 0003 export macros the corpus does not list).
  - **New tests:** `//dart/tests:analyze_pkg_staging_test` (exact-match rule), `//dart/tests/shared_pkg_staging_fixture:{a,b}_records_test` (the copy is the owner's, holds exactly its files, and none exists for a package outside the closure), `probe_exact_test` and `probe_missing_file_test` (`stage_dart_project` uses an exact copy and falls back for a copy missing one file), `analyze_{a,b}`, `format_b` and `fix_b_builds_test` (executed), and four new `directive_guard_test` cases (the guard scans the listed copies and refuses a `file:` import inside one).
- **Repo gates** (`gates/`): `rules_fork.sh check` passes (4 patches strict). `test --config=ci //...` passes 247/247; the results come from the cache because every test input is byte-identical. `--config=lint //...`, `mc_arch_check` and the format gate pass.

## The codegen `pkg_roots` fix plan (not implemented; `dart_codegen.bzl` belongs to T-0083)
1. **Reuse the same shared copies.** `dart_codegen`, `dart_aggregate_codegen` and `dart_sqlcodegen` attach `dart_analyze_package_staging` to their `deps`.
   - `synth_package_config` takes the `shared_external_index`. For an external package whose indexed files equal a record's `paths`, it sets `roots[pkg] = record.root`, adds the tree to the inputs, and declares no per-file links.
   - Today it stages only `lib/` files of a package, while a record holds the owner's `DefaultInfo` files (sources and `lib/` resources). The match must compare against the set `pkg_roots` would have staged, and fall back otherwise.
2. **Drop the stale-link digest for shared copies.** It exists only because per-file links survive in the exec root; a tree artifact is recreated whenever its action runs.
3. **Keep main-repo packages per target** at first. Most of the roughly 2,400 links per Flutter-closure codegen target are external (`flutter`, `sky_engine`, `intl`, …).
4. **Compose with T-0083**, which prunes summary-covered sources from codegen inputs. The sharing applies to whatever T-0083 still stages, so rebase onto it and re-export after T-0083 merges.
5. **Proof**, as here:
   - O4 on B1 to B4, with every codegen output byte-identical;
   - the builders' resolver sees the same files, so `same_package_library_dep_files` is untouched;
   - the K4 sets for E01 and E03 are unchanged;
   - the warm null build is timed on AC power.
6. **Expected:** about −80k of B4's 111k executed actions and −45k of B1's 88k, so the warm null build (K2.1) should move. Confirm on AC.

## Implications / actions
- **TL:**
  - Queue patch **0004** is on this branch. T-0083 also exports as 0004, so whichever merges second rebases its fork commit onto the merged queue and re-exports (README rule); this one becomes 0005 if T-0083 lands first.
  - The narrow Verifier should focus on `shared_external_record` (exact match), the guard manifest, and the fallback.
- **F-0082 H3 needs a correction:** the extpkgs links are an analysis cost, not a null-build cost. The null-build cost is `pkg_roots`.
- **Pending-work candidates:**
  - (a) The codegen `pkg_roots` sharing above, after T-0083.
  - (b) An upstream note: `dart_analyze` stages the full closure and declares `DartFix` even for `no-dart-analyze` targets. The 22 `_stage` codegen-lane libraries in this repo are such targets; their extpkgs are shared now, but their `proj/src` links are not.
  - (c) The `project_staging.bzl` docstring and `external_package_placement` upstream are stale or dead since `f7a0b7c1`. This patch updates the docstring.
  - (d) O4 runs with a disk cache need `--remote_download_outputs=all`.
- **Residual risk, documented:** a project that once had `shared_pkgs_manifest.txt` and later stages no external files at all no longer declares the file. Under `--spawn_strategy=local`, a stale copy can then remain in the exec root, and the guard would also accept relative imports into the shared copies it names. Those copies are declared outputs of other actions, not host files. Reaching them needs a first-party relative import climbing into `bazel-out/<cfg>/bin/external/…`. This is not possible sandboxed.


## TL note, 2026-12-03 (after the fix round and the Verifier)
- The fix round (`a975c3c1`) declares the guard manifest for every exec-root project, even when it is empty. So the numbers above move slightly: a clean B4 runs **111,290** actions, not 110,919 (371 empty manifests), and `FileWrite` is 13,806, not 13,434. The `Symlink` counts are unchanged.
- **The residual risk described above is closed.** The Verifier reproduced every transition (shared copies → none → back, and a changed dependency set) with unsandboxed workers and with `--spawn_strategy=local`; the guard refuses the old copies each time.
- The `pkg_roots` plan is overtaken by ADR-0019: T-0086 removes the codegen actions that create those links.

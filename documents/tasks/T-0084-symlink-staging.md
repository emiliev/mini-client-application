# T-0084: Optimise: per-file symlink staging (F-0082 H3, U-0003): root cause and fix

| Field | Value |
|---|---|
| Status | Done (merged 2026-12-03 `3d557e57`; Verifier PASS). The timed A/B (AC5) moves to profiling campaign 2 (P-133) |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015 **exception (rules patch)**: `/code-review`, one fix round, a narrow Verifier on the patch, then the TL merge gates |
| Branch | `fleet/T-0084-symlink-staging` |
| Created | 2026-11-28 |
| Depends on | T-0082 (harness, F-0082, the U-0003 draft) |
| Related | plan 04 KD-1, §8, §9.2 (X-12, X-13); `third_party/rules_patches/README.md` |

## PO decision (2026-11-28)
Feature work stays paused. First confirm the root causes behind F-0082, then fix them.

## Problem (F-0082 H3)
97.6 % of all actions are per-file `Symlink`s: 90,221 in B1 and 709,739 in B4, for 69 packages.
- B3 and B4: each analysed target stages every external package file (`<t>.dart_analyze.extpkgs`, about 2,244 links for one test target; 247 test targets).
- B1: 51,698 links belong to the 21 Flutter-closure codegen targets (`pkg_roots`).
- Effect: a null build takes 3.3 to 4.0 s with 0 actions to run (target ≤ 1 s), and the Bazel server holds 1.4 to 4.0 GiB.
- It grows faster than linearly with size (targets × closure files), so it is the main risk at 169 packages.

## Scope
- **In:**
  1. **Confirm the root cause in the rules source,** in the fork checkout (`tool/rules_fork.sh checkout ai_rules_dart`, and `ai_rules_flutter` if needed).
     - Where is each family of symlinks declared? Why is it per target and per file?
     - Why do plain pub packages count as "split"? U-0003 leaves this open.
     - What would break with a shared tree?

     Give counts per family from `aquery`, and attribute the null-build time (Skyframe walk, action count) and the server heap (`bazel dump --rules`, `--skyfunctions`, heap histogram). Write it up before patching.
  2. **Fix the largest family first: the analyzer's external-package staging (`.dart_analyze.extpkgs`).**
     - Candidates: one shared staging target per external package or per closure, reused by every analysed target; tree artifacts; or passing package roots without staging.
     - Export as queue patch `0005` (after T-0083's `0004`; renumber at merge if needed). It is one upstream PR draft; update U-0003.
     - **Codegen `pkg_roots`** is in `dart_codegen.bzl`, which T-0083 is patching. Investigate it and write the fix plan. Implement it only after T-0083 merges (the TL will tell you), as a second commit or a follow-up.
     - Check our own macros and `buildgen` for repo-side contributors, and fix those in the repo.
  3. **Prove correctness before speed (KD-1):**
     - Lint and analysis results are identical: the same diagnostics on a tree with seeded lint errors, format errors, and an import of an undeclared dependency. Staging must not widen what a target can see.
     - First-party outputs of B1 to B4 are byte-identical against `origin/main` (O4).
     - `test --lockfile_mode=error //...` passes 247/247, `--config=lint` passes, and `tool/rules_fork.sh check` passes.
     - The fork's tests for the touched rules pass; add one for the shared staging.
  4. **Measure counts now, timings later.**
     - Now (no AC needed): action counts per mnemonic for B1 to B4 before and after; server heap after analysis; the output-base file count.
     - Later: null-build wall time, analysis time and clean times need AC power and a TL-confirmed exclusive window. Use the `ab` mode T-0083 adds to `tool/perf/run_matrix.py`. Do not edit `run_matrix.py` yourself: put any helper in a new file under `tool/perf/`.
- **Out:** codegen inputs (T-0083), worker pools (T-0085), outline bundling (X-13 proper).

## Acceptance criteria
- **T-0084-AC1:** the root cause is written up: each symlink family with its count, its declaring rule code, and the reason it is per target.
- **T-0084-AC2:** the patch applies strictly, `MODULE.bazel` lists it, and the build needs no `.bazelrc.user`.
- **T-0084-AC3:** the same diagnostics on the seeded-error tree, byte identity for B1 to B4, and a visibility check (a target cannot import an undeclared package after the change). Checks or tests are named `T_0084_AC3_*`.
- **T-0084-AC4:** action counts and server heap before and after. Target: at least 80 % fewer `Symlink` actions in B4 and B3.
- **T-0084-AC5:** the timed A/B on null builds and clean builds (once the TL opens a window). Until then it is marked PENDING (AC).
- **T-0084-AC6:** the gates pass; U-0003 is updated, with a standalone repro pinned to the upstream tags; a finding `F-0084-*.md` is written.

## Log
- 2026-11-28: Created and dispatched (TL).
- 2026-11-28: Root cause confirmed in the fork source (F-0084). Four `Symlink` families, all per consuming target. The extpkgs family (80 % of B4's links) is created but never executed here: summary mode reads only own files, and `DartFix` is not requested. Since upstream `f7a0b7c1` nothing is referenced in place, so U-0003's "split package" question is moot. The executed family is codegen `pkg_roots` (T-0083's file): plan only.
- 2026-11-28: Patch `ai_rules_dart/0004` (exported as 0004, because T-0083 has not merged; renumber at merge). It adds the `dart_analyze_package_staging` aspect: one tree copy per external package, used only on an exact file-set match, and listed for the staged-directive guard. Fork `//dart/...` fails the same 6 targets as the unpatched queue, plus 11 new tests that pass.
- 2026-11-28: Counts, O4 and diagnostics done; gates 1 to 5 green. Timings PENDING (AC). Measured with other crew building (load 60 to 95); AC power only at the end.
- 2026-12-02: Review fix round (TL `/code-review` on `origin/main...8ef284bb`).
  1. The stale manifest is closed by construction: `stage_dart_project` declares `.dart_tool/shared_pkgs_manifest.txt` (empty if need be) for every project with `copy_external = False`, so every build rewrites it. New fork tests for the transition: `shared_pkg_staging_fixture:probe_no_external_test` (a project with no external package still declares an empty manifest) and the `directive_guard_test` case "a rewritten, empty manifest no longer trusts the old copies" (the guard accepts a relative import into a copy while the manifest lists it, and refuses it once the manifest is rewritten empty).
  2. `tool/perf/staging_ab.py`: `manifest` exits 1 on a missing or empty tree (`EmptyTreeError`), and `o4` fails when nothing was compared. Tests: `test_T_0084_AC3_manifest_refuses_a_missing_or_empty_tree`, `test_T_0084_AC3_o4_fails_when_nothing_was_compared`. The recorded AC3 run compared **18,160** files (`T_0084_AC3_o4_B1-B4.json`, `"compared": 18160`); the seed-output comparison compared 11.
  3. The diagnostics normaliser keeps the package name (`<pkg:intl>/`), rewrites only the formatter's timing line, and the dead sandbox rule is gone. Test: `test_T_0084_AC3_diagnostics_keep_the_package_name_and_numbers`. The four seeded `.diag` files were re-made from the raw logs under it: **still identical** (summary 20 lines, source 21). No diagnostic named a staged package path, so the package rule changed nothing in them.
  Patch number stays `0004` (TL: this task merges first; T-0083 takes `0005`).

## Outcome
**Status: Done except T-0084-AC5 (timed A/B), which is PENDING (AC).** Branch `fleet/T-0084-symlink-staging`.

| AC | Evidence |
|---|---|
| T-0084-AC1 | `documents/findings/F-0084-symlink-staging-root-cause.md` §Families: each family's count, declaring code and why it is per target; corrects F-0082 H3. Counts: `documents/evidence/T-0084/aquery-B4-base-symlink-families.json`, made by `tool/perf/symlink_families.py` (tests `test_T_0084_AC1_classify_names_each_staging_family`, `test_T_0084_AC4_summarise_counts_mnemonics_families_and_owners` in `tool/perf/tests/test_t0084_staging.py`) |
| T-0084-AC2 | `third_party/rules_patches/ai_rules_dart/0004-perf-analyze-stage-each-external-package-once-shared.patch`, listed in `MODULE.bazel`; `tool/rules_fork.sh check`: 4 patches apply strictly (`documents/evidence/T-0084/gates/gate-1.log`); no `.bazelrc.user`; every gate ran on the committed queue |
| T-0084-AC3 | **O4:** `documents/evidence/T-0084/T_0084_AC3_o4_B1-B4.json`: 18,160 first-party files of B1 to B4, 0 differing, identical file sets (`.ipa`, both `App.framework/App`, both app dills).<br>**Diagnostics:** the seeded-error tree in summary and source mode, `T_0084_AC3_seed_{summary,source}_{base,after}.diag`, identical (made by `T_0084_AC3_seed.sh` and `T_0084_AC3_seed_run.sh`); `dart fix` outputs identical (`T_0084_AC3_seed_outputs_o4.txt`).<br>**Visibility:** `uri_does_not_exist` for `dio`, and for `collection` from the pure library, although `collection`'s shared copy exists in the same build. Fork `//dart/tests/shared_pkg_staging_fixture:a_records_test` (`expect_not_visible = ["collection"]`) and `:probe_missing_file_test`.<br>**Tooling:** `tool/perf/staging_ab.py`, tests `test_T_0084_AC3_manifest_skips_staging_and_exec_metadata_only`, `test_T_0084_AC3_o4_fails_on_one_changed_output_byte`, `test_T_0084_AC3_diagnostics_equal_across_layouts_but_not_across_findings` |
| T-0084-AC4 | F-0084 §Counts; `T_0084_AC4_bep_clean_counts.json`, `aquery-B4-{base,after}-*.{txt,json}`, `aquery-B3-tests-{base,after}-summary.txt`, `T_0084_AC4_heap.txt` (script `T_0084_AC4_nr_heap.sh`).<br>**`Symlink` actions:** B4 `set(//...)` 700,436 → 139,745 (**−80.0 %**); B3 `tests(//...)` 493,587 → 37,037 (**−92.5 %**).<br>**Created actions (BEP):** B4 728,120 → 167,947; B3 604,258 → 148,059. B1 and B2 unchanged; executed actions unchanged in all four.<br>**Heap after restart + null build:** B4 546 → 372 MB, B3 495 → 354 MB, B1 302 → 303 MB.<br>By BEP (which also counts actions outside `//...`), B4's `Symlink` actions are 709,739 → 149,048 (−79.0 %) |
| T-0084-AC5 | **PENDING (AC)** (below) |
| T-0084-AC6 | **Gates** (`documents/evidence/T-0084/gates/`): `rules_fork.sh check`; `test --config=ci //...` 247/247; `--config=lint //...`; `mc_arch_check`; format gate. All pass.<br>**U-0003** (`documents/upstream/U-0003-per-target-symlink-staging/`): README, issue (PR text) and evidence updated; standalone `repro/run.sh` pinned to the upstream tags, with before and after numbers in `documents/evidence/T-0084/repro-u0003.txt`. The patch applies to the bare upstream pin.<br>**Finding:** F-0084.<br>**Fork tests:** `fork-tests-{base,after}.txt`, `fork-tests-new-and-touched.txt` |

**What the fork commit changes** (fork `4 commits over pin`):
- `dart/private/analyze_pkg_staging.bzl` (new aspect);
- `project_staging.bzl`: `shared_external`, `shared_external_record`, the manifest, the docstring;
- `analyze_targets.bzl`, `dart_analyze_aspect.bzl` (plumbing, `requires`);
- `dart/guard/lib/directive_guard.dart`: `projectStagedRoots` reads the manifest, plus `joinStagedRelative`;
- tests: `dart/tests/analyze_pkg_staging_test.bzl`, `dart/tests/shared_pkg_staging_fixture/`, `directive_guard_test.dart`.

**PENDING (AC):** the timed A/B in one TL-confirmed exclusive window, using T-0083's `ab` mode in `tool/perf/run_matrix.py` (ABBA, before = `origin/main`, after = this branch).
- B4 and B3: NR (null build after restart: "Load and analyze" and wall), N (warm null build, expected about unchanged, see F-0084), and C (clean).
- B1: N, as a control.

**Test integrity:**
- No test deleted, skipped or weakened, and no `// ignore:`.
- Two lint findings in my new fork test code were fixed in the code, not baselined.
- The fork's pre-existing failures are recorded in `fork-tests-base.txt`, unchanged.

**Follow-ups (for the TL's `pending-work.md`):**
- (a) Codegen `pkg_roots` sharing, after T-0083 merges (plan in F-0084).
- (b) Upstream: `dart_analyze` stages the full closure and declares `DartFix` for `no-dart-analyze` targets.
- (c) Upstream: `external_package_placement` is dead code since `f7a0b7c1`.
- (d) O4 with a disk cache needs `--remote_download_outputs=all`.
- (e) F-0082 H3 wording (TL-owned file).

**Queue numbering:** T-0083 also exports 0004. Whichever merges second rebases its fork commit onto the merged queue and re-exports (README rule).

## Merge (TL)
- 2026-11-28: `/code-review` (medium) on `origin/main...8ef284bb`: 2 important issues (a stale `shared_pkgs_manifest.txt` trusted under unsandboxed workers; an O4 check that could pass having compared nothing) and one nit that weakened the AC3 evidence (the diagnostics normaliser). All three were fixed in one round (`a975c3c1`), delayed to 2026-12-02 by usage limits.
- 2026-12-03: **narrow Verifier: PASS** (`923288b7`, `documents/evidence/T-0084/verifier/verification-report.md`), with its own probes:
  - visibility is not widened (a three-owner split package; `package:` and relative imports; summary and source mode);
  - diagnostics, fix, format and stamp outputs are identical;
  - the stale-manifest hole is closed in every transition;
  - 18,246 first-party files are byte-identical for B1, B3 and B4;
  - the counts match exactly (B4 700,436 → 139,745 `Symlink` actions, B3 493,587 → 37,037);
  - 23/23 fork tests pass, and three reverted behaviours make tests fail.
- The Verifier's two documentation defects are corrected in F-0084 by a TL note: after the fix round a clean B4 runs 111,290 actions, not 110,919 (371 empty manifests), and the residual risk is closed.
- Integrity checks passed: patches `0001` to `0003` and the lockfiles are unchanged; no test was deleted or skipped; `documents/upstream/` has no personal paths.
- The TL merged `--no-ff` (`3d557e57`). Gates on the merge candidate (identical outside `documents/`):
  - `rules_fork.sh check`: 4 patches apply strictly;
  - 247/247 with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `tool/perf` unit tests pass; mcgen gates pass (420 tests); every `--check` is clean;
  - the tree is clean.
- **AC5 (timed A/B) was not run**: no AC power window. It is folded into campaign 2 (P-133).
- Not done here, by design: sharing the codegen `pkg_roots` links. ADR-0019 removes those actions altogether (T-0086).
- The review nits and the Verifier's larger-tree risks are filed as P-134.

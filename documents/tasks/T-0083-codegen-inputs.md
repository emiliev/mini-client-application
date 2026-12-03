# T-0083: Optimise: codegen re-runs only when its real inputs change (F-0082 H1 and H5, U-0001)

| Field | Value |
|---|---|
| Status | Closed 2026-12-03: superseded by [ADR-0019](../adr/0019-committed-generated-code.md); the wrap-up is merged (`425c9c68`) |
| Owner | crew: Engineer (Opus, reusing the T-0082 engineer) |
| Verification | ADR-0015 **exception (rules patch)**: `/code-review`, one fix round, then a narrow Verifier on the patch (cut-off correctness, byte identity), then the TL merge gates |
| Branch | `fleet/T-0083-codegen-inputs` |
| Created | 2026-11-28 |
| Depends on | T-0082 (harness, F-0082, U-0001 repro) |
| Related | plan 04 KD-1 (oracles and A/B before anything lands), §8, §9.2; `third_party/rules_patches/README.md`; F-0028 §5 (staging lanes) |

## PO decision (2026-11-28)
Feature work stays paused. First confirm the root causes behind F-0082, then fix them, so that builds are stable, faster and use less memory.

## Problem (F-0082 H1, H5)
`dart_codegen` actions list every transitive source of their deps as inputs, even where an analyzer summary covers it (`dart_codegen.bzl:349-352`, `_transitive(cg.library_dep_srcs)`, no `unused_inputs_list`).
- A body-only edit in `mc_prelude` re-runs 108 codegen actions whose outputs are byte-identical: B1 E03 takes 18.8 s (target 6 s), with precision 0.05.
- A body edit in one bloc re-runs all 9 freezed and injectable actions of its own package (H5).

## Scope
- **In:**
  1. **Confirm the root cause in the rules source,** in the fork checkout (`tool/rules_fork.sh checkout ai_rules_dart`).
     - Which inputs does each shim really read, per builder: freezed, json_serializable, retrofit, injectable shards and aggregate, go_router, bdd, combine?
     - What do summaries already cover? Why are sources still listed?
     - Which part of H5 is ours (the `_stage` lanes that `buildgen` and our macros create) and which is the rules'?

     Write this up in the finding before patching.
  2. **Fix it** as one fork commit, exported as queue patch `0004`. It must be exactly one upstream PR draft; update U-0001.
     - Candidates: drop summarised dep sources from the action inputs; or declare an `unused_inputs_list` written by the shim from what the analyzer really resolved.
     - Pick the one that is correct by construction: a codegen action must still re-run whenever anything it reads changes.
     - If part of H5 is repo-side (staging lanes in our macros or `buildgen`), fix that in the repo in the same task.
  3. **Prove correctness before speed (KD-1):**
     - **Byte identity:** every codegen output and every first-party output of B1, B2, B3 and B4 is identical before and after the patch (O4 against `origin/main`).
     - **No stale output:** adversarial edits that *must* re-run codegen still do. Cover each builder:
       - an annotation change in a dependency;
       - a field or type change in a dependency class that a dependent's freezed or json class embeds;
       - a constructor signature change for injectable;
       - a route change for go_router;
       - a change in a part file.

       Then an incremental build equals a clean build of the same tree (O3 for these edits).
     - **Rebuilt sets:** E01 and E03 precision go from 0.41 and 0.05 towards 1.00 (counts need no AC power).
     - `test --lockfile_mode=error //...` passes 247/247 and `tool/rules_fork.sh check` passes.
     - The fork's own tests for the touched rules pass. Add a fork test for the cut-off.
  4. **A/B timing.** Add a small `ab` mode to `tool/perf/run_matrix.py`: ABBA, two checkouts (`origin/main` against the branch), separate output bases, paired geometric mean, inconclusive when the control cell moves more than ±5 %. Run B1 and B3 on E01, E03 and E07, plus clean. **Timed runs need AC power and a TL-confirmed exclusive window.** Other crew are building, so ask the TL when everything else is done.
- **Out:**
  - summaries for Flutter-closure codegen (H4, X-10; the next task);
  - worker pools (T-0085);
  - symlink staging (T-0084; it will touch `pkg_roots` in the same file after you merge).

## Acceptance criteria
- **T-0083-AC1:** the root cause is written up per builder: what is read, what is listed, and why.
- **T-0083-AC2:** patch `0004` applies strictly (`rules_fork.sh check`), `MODULE.bazel` lists it, and the build needs no `.bazelrc.user`.
- **T-0083-AC3:** byte identity of all first-party outputs against `origin/main` for B1 to B4; each adversarial edit re-runs the right codegen action and matches a clean build. Checks or tests are named `T_0083_AC3_*`.
- **T-0083-AC4:** rebuilt-set counts before and after for E01, E03, E07 and E09 in B1 and B3, with precision and recall.
- **T-0083-AC5:** the A/B result (once the TL opens a window): wall time, CPU and peak memory, with the verdict. Until then it is marked PENDING (AC).
- **T-0083-AC6:** the gates pass (all tests, lint, arch, sim build, format, `tool/perf` unit tests); U-0001 is updated to match the patch; a finding `F-0083-*.md` is written.

## Log
- 2026-11-28: Created and dispatched (TL), after the PO chose to fix the profiled root causes before resuming features.
- 2026-11-28 (Engineer): root cause confirmed in the fork, written up per builder in F-0083 §Root cause.
  - `dart_codegen.bzl:349-352` lists `library_dep_srcs` and every same-package `--dep` copy as inputs; summaries (`:310-315`) never changed the cache key.
  - H5 is in the rules (same-package files always staged); no repo-side change is needed once reads are pruned.
- 2026-11-28 (Engineer): fix as one fork commit: the shim records its reads (`IOOverrides`, `input_recorder.dart`) and writes `unused_inputs_list`; `dart_codegen` wires it for builder-shim generators under `//dart:codegen_prune_unused_inputs`.
  - Exported as queue patch `0004` (it becomes `0005` after T-0084), listed in `MODULE.bazel`, no `.bazelrc.user`; `tool/rules_fork.sh check` passes.
  - Fork tests pass: the new `//dart/ext:unused_inputs_test` and four analysis tests, plus `//dart/ext:builder_shim_test` and the codegen fixture tests.
  - `test --lockfile_mode=error --disk_cache= //...`: 247/247 executed.
- 2026-11-28 (Engineer): AC3.
  - Adversarial suite (`tool/perf/t0083_checks.py adversarial`), 7/7 PASS: each case requires the expected re-run, named outputs that changed, and incremental == clean.
  - Byte identity against `origin/main`: B1, B2 and B4 identical (only the codegen params files differ, by exactly the two new flags).
  - `ab` mode added to `run_matrix.py`, with tests.
- 2026-12-02 (Engineer): the counts run was killed by its 2 h background limit while B1's clean build ran on a saturated machine (load 139). It was started with `--smoke`, so no load gate was involved; the build itself ran 5,815 s. Added `--shared-machine` (counts only, no load wait or exclusivity, records flagged), with `test_T_0083_AC4_*`.
- 2026-12-03 (TL): **Superseded.** The PO decided to commit generated code (ADR-0019), so the patch would change nothing in our build. The patch does **not** join the queue. The engineer wraps up: the harness work (the ABBA `ab` mode, a shared-machine option for counts-only runs) and the adversarial and byte-identity tooling merge as tooling; the patch, the per-builder root-cause write-up and the evidence so far (B1, B2 and B4 byte-identical) go to U-0001 and F-0083 as upstream material.
- 2026-12-03 (Engineer): rebuilt-set counts done (B1 and B3; F-0083 §Rebuilt sets). B3 byte identity: identical. CI gate script on the branch: all 11 gates PASS. Then the PO's ADR-0019 superseded the patch, so the work was wrapped up as the TL directed.

## Outcome
**Status: superseded by ADR-0019** (the PO committed generated code and removed every code generator from the Bazel build, so the patch would change nothing in our build). The patch is **not** in the rules queue: `MODULE.bazel`, the lockfiles and `third_party/rules_patches/` equal `origin/main`, and there is no `.bazelrc.user`.

| AC | Result | Evidence |
|---|---|---|
| T-0083-AC1 root cause per builder | done | F-0083 §Root cause per builder |
| T-0083-AC2 queue patch | superseded: the patch applied strictly while queued (`rules_fork.sh check`) and is now stored as U-0001's proposed fix | `documents/upstream/U-0001-codegen-flutter-closure-reads-sources/patch/` |
| T-0083-AC3 byte identity and adversarial edits | done | B1, B2, B3 and B4 identical against `origin/main` (`documents/evidence/T-0083/T_0083_AC3_byte_identity*.{log,json}`); adversarial 7/7 (`T_0083_AC3_adversarial.log`); checks in `tool/perf/t0083_checks.py` (`T_0083_AC3_*`) |
| T-0083-AC4 rebuilt sets before and after | done | `documents/evidence/T-0083/T_0083_AC4_rebuilt_sets.md`, F-0083 §Rebuilt sets. Core body edit: 108 → 21 codegen re-runs (the 21 Flutter-closure actions); E01: 12 → 4 |
| T-0083-AC5 A/B timing | superseded: not run (no AC power or exclusive window before ADR-0019); the `ab` mode exists | `tool/perf/run_matrix.py ab`, tests `test_T_0083_AC5_*` in `tool/perf/tests/test_t0083_ab.py` |
| T-0083-AC6 gates | done for what remains: `tool/perf` unit tests (87 OK); CI gate script PASS on the branch with the patch; `test --lockfile_mode=error //...` after the merge; U-0001 updated; F-0083 written | `documents/evidence/T-0083/unittest.log`, `ci-summary.md` |

**Kept for later campaigns:**
- `run_matrix.py ab` (ABBA, two checkouts, paired geometric mean, ±5 % control rule);
- `--shared-machine` for counts-only runs, with `test_T_0083_AC4_*`. The 2-hour stall was not the load gate: that run used `--smoke`, which has no gate, and Bazel itself ran 5,815 s on a machine at load 139. The option is still the right tool for counts while other crew build.
- `tool/perf/t0083_checks.py o4 --base origin/main --builds B1 B2 B3 B4`: byte identity of every first-party build output of clean builds, a checkout of `--base` against this tree.

## Merge (TL)
- 2026-12-03: the wrap-up (`e514745a`) is merged `--no-ff` as `425c9c68`. Outside `documents/` it touches only `tool/perf/`: `MODULE.bazel`, the lockfiles, `.bazelrc` and the patch queue equal `origin/main`, so the Bazel gates were not re-run. `tool/perf` unit tests: 95 pass (one pre-existing skip). `rules_fork.sh check`: 4 patches apply strictly.
- **What the task established before it was superseded:**
  - the root cause per builder (F-0083);
  - a patch that prunes unopened dependency sources through `unused_inputs_list`;
  - byte identity for B1 to B4 against `origin/main`;
  - 7 of 7 adversarial edits still re-running the right actions;
  - codegen re-runs on a core body edit down from 108 to 21 (B1 E03), with every remaining re-run either a Flutter-closure target (H4) or a real import.

  The patch lives in `documents/upstream/U-0001-codegen-flutter-closure-reads-sources/patch/` as the proposed upstream fix. The A/B was never run.
- **Kept for later campaigns:** the ABBA `ab` mode, `--shared-machine` for counts-only runs, and `t0083_checks.py o4` (byte identity against a base ref).
- **Deviation from the one-fix-round rule, recorded here:** `/code-review` (medium) found 5 important issues in the new `ab` mode and 4 smaller ones. Nothing uses that mode until campaign 2, and the engineer's context was too large to resume cheaply. So they are filed as **P-135, to be fixed before any A/B result is trusted**, inside the campaign 2 task.
- One correction from the engineer: the two-hour stall on 2026-12-02 was not the load gate (that run used `--smoke`); the build itself ran 5,815 s at load 139 while two other crew were building.

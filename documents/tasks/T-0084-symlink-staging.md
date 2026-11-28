# T-0084: Optimise: per-file symlink staging (F-0082 H3, U-0003): root cause and fix

| Field | Value |
|---|---|
| Status | In Progress |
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

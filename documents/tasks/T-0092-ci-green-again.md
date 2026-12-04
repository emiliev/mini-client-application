# T-0092: CI green again: gate 6 must not need the code generators (URGENT)

| Field | Value |
|---|---|
| Status | Done (merged 2026-12-04 `d88ec38e`; green CI run 47276815261 on the branch, all 11 gates) |
| Owner | crew: Engineer (Sonnet, worktree). The TL pushes the branch and relays the CI result |
| Verification | ADR-0015: `/code-review`, TL merge gates, **plus a green CI run on the pushed branch** |
| Branch | `fleet/T-0092-ci-green-again` |
| Created | 2026-12-04 |
| Depends on | nothing |
| Related | T-0068 (CI), T-0080 (the analyze tests), ADR-0019 (no code generation in CI), T-0086 (`tool/gen` tests kept out of CI for the same reason), P-131 (e, f), F-0068 |

## What is wrong
`main` has been red in CI since **2026-11-28** (run 46165315598, commit `5d07b8ba`, the T-0080 merge). Every run since fails at gate 6, "mcgen analyze, test, wire and buildgen --check":
- five tests in `tool/mcgen/test/analyze_sc_test.dart`, `analyze_st_test.dart` and `analyze_fw_test.dart` run the stock code generators through `tool/build_runner_overlay`;
- on a clean runner `dart pub get --offline` there fails: "the generator packages are not in the pub cache";
- `tool/ci/ci.sh` stops at the first failing gate, so gates 7 to 11 (l10n check, provenance, overlays, the sim app build, app-tagged tests) have not run in CI since then.

The TL's local merge gates passed throughout (the generators are in the local pub cache), which is why nothing looked wrong locally. The TL did not check the CI result after pushing; that is fixed in the protocol by the TL.

## Scope
- **In:**
  1. **Tag every `tool/mcgen` test that runs a code generator** (the analyze tests, the corpus cases that analyse, any other test that reaches `tool/build_runner_overlay` or `tool/gen.sh`) with a `dart test` tag such as `generators`, declared in `tool/mcgen/dart_test.yaml`. Find them by running the suite with an empty `PUB_CACHE` for the overlay, or by reading which tests call the analyze step; don't guess from file names.
  2. **CI gate 6 excludes that tag** (`dart test --exclude-tags generators`). ADR-0019: CI runs no code generator; `tool/gen`'s own tests are already out of CI for that reason.
  3. **The local gate still runs everything.** `tool/checks/T-0065-AC5_gates.sh` runs the full suite, and it **fails if a generator-tagged test is skipped** (today they skip silently when the root has no `pub get`: P-131 f). Make the skip an error there.
  4. **Prove gate 6 on a clean machine locally** before asking for a CI run: run `tool/ci/ci.sh --only 6` with `MC_DART=dart` semantics and an empty `PUB_CACHE` (a temp directory), the way CI resolves, and show it passes; and show that the same run without the exclusion fails as CI does.
  5. **Run the whole `tool/ci/ci.sh` locally**: gates 7 to 11 have not run in CI for six days. Fix anything that fails only because of that gap, and report it. If a later gate needs more than a small fix, stop and report.
  6. `tool/README.md` (CI section): which tests CI excludes and why; `F-0068`'s durations are stale, so note the current ones from the CI run.
- **Out:** speeding CI up (T-0081, paused), putting `tool/gen.sh --check` into CI.

## Acceptance criteria
- **T-0092-AC1:** the generator-running tests carry the tag; a script or test named `T-0092-AC1_*` proves that the untagged suite passes with an empty overlay pub cache, and that every tagged test fails or is refused there.
- **T-0092-AC2:** `tool/ci/ci.sh` passes locally, all 11 gates; `T-0065-AC5_gates.sh` passes and fails when a tagged test is skipped.
- **T-0092-AC3:** a green CI run on `fleet/T-0092-ci-green-again` (the TL pushes; all 11 gates), with the run id and per-gate times in the task file.
- **T-0092-AC4:** the README section is updated; the merge gates pass (`tool/checks/tl_merge_gates.sh`).

## Log
- 2026-12-04: Created and dispatched (TL). Found when the TL checked the CI history on resuming: 9 failed and 1 cancelled run on `main` since 2026-11-28, all at gate 6.
- 2026-12-04 (Engineer): Reproduced with an empty `PUB_CACHE`: exactly five tests fail (the `T-0080-AC1` tests that run `mcgen gen` with analysis on and lint off: `analyze_sc_test.dart` x2, `analyze_st_test.dart` x2, `analyze_fw_test.dart` x1). The other analyze tests, the corpus cases and the T-0087 tests pass (lint refuses before the analyzer runs; `--no-analyze`, `--check` and exemplars do not analyse). One more failure in that first run, `gen_test` T-0065-AC2, was only my offline `tool/loc` resolution under an empty cache; CI resolves `tool/loc` online first (gate 6 `pub get`), so it is not tagged. The five carry the `generators` tag (`tool/mcgen/dart_test.yaml`, `generatorsTag`). Gate 6 runs `dart test --exclude-tags generators`. `T-0065-AC5_gates.sh` has a new step: reruns the tag with `--run-skipped` and needs >= 5 run, none skipped, all passing. Skip proof: with the root `package_config.json` moved away, a plain `-t generators` run reports "All tests skipped" and exits 0 (the old silent skip); with `--run-skipped` it fails.
- Proof: `tool/checks/T-0092-AC1_generators_tag.sh` (evidence `AC1.md`): empty cache, untagged suite 477 pass, 5 of 5 tagged fail. `ci.sh --only 6` with `MC_DART=<fvm dart>` and an empty `PUB_CACHE`: PASS (47 s); the same without the exclusion: FAIL with "the generator packages are not in the pub cache" (logs in `documents/evidence/T-0092/`). Full local `tool/ci/ci.sh` (warm, 90 s): all 11 gates PASS, gates 7 to 11 needed no fix. `T-0065-AC5_gates.sh`: PASS. AC3 (CI run id and per-gate times) and AC4's `tl_merge_gates.sh` are the TL's.

## Merge (TL)
- 2026-12-04: `/code-review` (low) on `origin/main...103e60e2`: one nit. `T-0092-AC1_generators_tag.sh` reads the JSON reporter with stderr mixed in, so a stray warning gives a false FAIL; it fails closed. Filed in P-141.
- **CI run 47276815261 on `fleet/T-0092-ci-green-again` (`103e60e2`): success, 25 min, all 11 gates.**

| Gate | Seconds |
|---|---|
| 1 rules_fork.sh check | 12 |
| 2 bazel test //... | 952 |
| 3 bazel build lint //... | 10 |
| 4 mc_arch_check | 6 |
| 5 format gate | 21 |
| 6 mcgen analyze, test, wire and buildgen --check | 182 |
| 7 l10n_check | 7 |
| 8 flow_builder provenance | 6 |
| 9 no direct overlays | 35 |
| 10 sim app build | 160 |
| 11 app-tagged tests | 2 |
| total | 1,393 |

- Gates 7 to 11 ran in CI for the first time since 2026-11-28 and needed no fix.
- The TL merged `--no-ff` (`d88ec38e`). `tool/checks/tl_merge_gates.sh` passed on the merge result (with `--check --since origin/main`, since no generator input changed): every gate, 429/429, tree clean.
- Five tests carry the `generators` tag. CI excludes it; `T-0065-AC5_gates.sh` runs them with `--run-skipped` and fails if fewer than five ran or any was skipped.

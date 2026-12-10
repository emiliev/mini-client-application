# T-0096: Root-cause the three tests that fail rarely under load

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015: `/code-review`, one fix round, the TL merge gates; plus the flake check below on the fixed tests |
| Branch | `fleet/T-0096-flaky-storage-tests` |
| Created | 2026-12-10 |
| Depends on | — |
| Related | F-0095, F-0097 (the table of failures and where their logs are), P-145; CLAUDE.md "Never retry a flaky test until it passes; root-cause it" |

## Why
Three tests failed once each on 2026-12-09/10 while many tests ran in parallel. Bazel caches a pass, so a test that fails one time in some hundreds hides until it breaks an unrelated change or a timed run (it stopped two of the TL's windows). All three use the tests' real storage layer.

## The failures
1. `//feature/discovery/discovery_search:bdd_test`, T-0046-AC6 ("The searches that found something are remembered…" once; "Clearing the recent searches while a search is being saved…" once): `discovery_search.history` not found. Suspect named by the T-0094 engineer: `mcFinishStorageIo` returns after 50 ms without a change in the storage directory, so a write that has not started yet is missed. F-0095.
2. `//app/mini_client:reading_list_route_test`, T-0048-AC5 "the link miniclient://app/me/lists/new opens the editor (after the sign-in it asks for)": `FileSystemException: Deletion failed` from `storage.deleteSync(recursive: true)` in `tearDown` (`reading_list_route_test.dart:52`), right after `resetDIContainer()`. Suspect: a write still in flight creates a file while the directory is being removed.
3. `//app/wiring/chronicle_wiring:routes_test`, T-0066-AC3 "requestSignIn: the trivia quiz signs in on the screen and gets true only once a session exists": did not finish within 50 s; `flutter_tester` was killed and the six cases after it did not run. Seen on `2193b121` in a clean build.
Logs of 2 and 3: the perf worktree, paths in F-0097. Copy what you use into `documents/evidence/T-0096/`.

## What to do
- **Reproduce first.** For each test: `bazel test --runs_per_test=<N> --nocache_test_results` under a parallel load like the one it failed in (for example `--runs_per_test=200 --local_test_jobs=14`, or with a `test //...` running beside it on your own output base). Record the failure rate before any change. A failure you cannot reproduce is reported as such with what you tried; do not "fix" by guess alone.
- **Root cause** in the code: which future is not awaited, which timer or file-system wait is too short, what order of events hangs the sign-in case. Say whether the defect is in the test, in a shared test helper (`mc_test_utils`: the session helper, `mcFinishStorageIo`, the storage fakes) or in product code. A defect in product code (a write that can outlive its owner, a session that is never published) is fixed in product code, with a test that fails before the fix.
- **Fix the cause, not the symptom.** No longer sleeps, no retries, no `flaky = True`, no raised timeouts, unless the root cause is a timeout that is wrong for a stated reason. If `mcFinishStorageIo` is the cause, replace the quiet-window heuristic by something that knows when I/O is done (the storage layer's own pending-operations future, or an injected file-system the test controls).
- **Then look for the same pattern elsewhere:** every test that deletes a temporary directory in `tearDown` after real storage I/O, every caller of the helper. List them; fix the ones with the same defect.
- **Prove it:** the same reproduction after the fix, with at least ten times the runs it took to see a failure before (state both numbers); the JUnit case set unchanged for the other tests (`tool/perf/junit_cases.py`); the gates.

## Acceptance criteria
- **T-0096-AC1:** each of the three failures is reproduced with a measured rate, or documented as not reproduced with the attempts made.
- **T-0096-AC2:** a root cause per failure, in a finding (update F-0095 or write a new one that supersedes it), with the code location.
- **T-0096-AC3:** fixes with tests whose names carry `T-0096-AC3` where a deterministic test of the cause is possible (for example a storage write that completes after the owner is disposed).
- **T-0096-AC4:** the post-fix flake check passes at ten times the pre-fix runs; the list of other tests with the same pattern, and what was done with each.
- **T-0096-AC5:** `tool/checks/tl_merge_gates.sh` passes (`tool/gen.sh --check --all` included if a generator input changed); no test is deleted, skipped or weakened; any `// ignore:` is named in the handoff.

## Constraints
- Your own Bazel output base (`--output_base=/tmp/mc-ob-T-0096-engineer`); never touch another worktree or server. Before a long loaded run, check that no timed perf window is going (`/tmp/mc-perf.lock` held exclusively means one is; wait).
- `fvm flutter` / `fvm dart` only. No simulator is needed.
- Commit after every green step; never push; edit only this task file plus new findings and the code.

## Log
- 2026-12-10 (Engineer): branch `fleet/T-0096-flaky-storage-tests` at `6fad1346`. Failure logs of F-0097 copied into `documents/evidence/T-0096/` (`failure2-…`, `failure3-…`, paths as `<perf-worktree>`). Root cause and fix: **F-0098** (supersedes F-0095).
- **Reproduction, pre-fix** (an export of `6fad1346`, own output bases, `--nocache_test_results`; measured):
  - R1, 100 runs each, `--local_test_jobs=14`, no extra load: 0 / 100 for all three.
  - R2, 200 runs each, `--local_test_jobs=14`, a repeated `test //...` on a second output base beside it (load 40 to 99): discovery 2 failures in the first 134 runs (run 111: `discovery_search.history` not found, failure 1; run 126: `Deletion failed … errno 66` in `McTestSession._finish`, failure 2's race in the shared helper). From run 135 the disk was full (another tenant; 153 MiB free): those runs are void, and reading_list got no status. chronicle 0 / 200.
  - R3, 10 CPU busy loops beside it (the disk could not take a second output base), `--local_test_jobs=28`, `--keep_going`: **reading_list 2 / 500** (runs 11 and 203, `Deletion failed` at the `tearDown`'s `deleteSync`, failure 2); **discovery 1 / 200** (run 108, failure 1's case and line); **chronicle 1 / 500** (run 456, the T-0066-AC3 sign-in case "did not finish within 50s", the 6 cases after it not run: failure 3, identical to F-0097's log). Summary: `evidence/T-0096/R3-prefix-summary.log`; the failing logs `repro-prefix-*.log`.
  - Runs it took to see each failure first (counting all earlier attempts): discovery 111 (R2), reading_list 111 (R1 100 + R3 11), chronicle 756 (R1 100 + R2 200 + R3 456).
- **Which write (failure 2), measured:** an instrumented copy of the original `FileStore` shows the deep-link case ending with one `feature_flags.cache` write still running (the fetch of the sign-in's new session epoch); it never completes (`probe-reading_list_route_test-io-trace.txt`).
- **Fix** (commits `bc33f449`, `469185a4`): `FileStore.pendingOperations` / `pendingOperationsInIsolate` (product code, a counter only); `mcAwaitStorageIdle`, `mcSettleWithStorageIo`, `mcAppTestWidgets` in `mc_test_utils/session.dart`; `mcFinishStorageIo` delegates to `mcAwaitStorageIdle`; `McTestSession._finish` drains before deleting. Same pattern elsewhere, all changed: the 13 `app/mini_client` tests with their own storage directory (`testWidgets` → `mcAppTestWidgets`; the sign-in loops of `reading_list_route`, `deep_link_back_stack`, `sign_in_guard_app`, `analytics_screens`, the sign-out 50 ms wait of `sign_in_guard_app`, `settleIo`/`pumpIo` of `settings_route`, `_settleRealIo` of `search_route` and `characters_search_route` → `mcSettleWithStorageIo`, the search ones after an explicit 500 ms for the debounce); `_settleRealIo` of the 5 wiring `routes_test`s (chronicle, commerce, library, publishing, universe); `app_core:feature_flags_boot_test` (400 × 5 ms loop → `mcAwaitStorageIdle`, `mcAppTestWidgets`). Inspected, not changed: `app_core:boot_test` (no async write: no flags domain, no sign-in), `formatters_root_test` and `links_and_hooks_test` (plain `test`, real time), the three feature `*_bloc_guards_test`s and the `utility/*` storage tests (plain `test`, they await their writes), `runAsync(() => op())` callers (await the operation itself).
- **T-0096-AC3 tests** (pass on HEAD): `//utility/mc_storage:file_store_test` (4 new cases), `//utility/mc_test_utils:storage_idle_test` (5 at `bc33f449`; 7 at `08e3cbc4`, 14 after the review round: see the last entry), `//utility/mc_test_steps:storage_io_test` (1). Against the pre-fix helpers they fail (`evidence/T-0096/ac3-tests-before-fix.log`): the end-of-body cases with `pendingOperations` 1, the old `mcFinishStorageIo` returning before a write delayed 600 ms by a slow `Directory.create`. The `mcSettleWithStorageIo` spinner case is a contract test (it also failed pre-fix only because of the earlier cases' leftover writes).
- Affected targets on HEAD: `//app/mini_client:all //app/wiring/... //utility/mc_test_utils:all //utility/mc_test_steps:all //utility/mc_storage:all //feature/discovery/discovery_search:all //feature/auth/auth_signin:all`: 69 of 69 pass. `tool/gen.sh --check --all`: rc 0. Format gate: 0 changed.
- **Post-fix flake check: started and cut by the TL's pause** (disk-cache clear): an export of `469185a4`, R3 load, runs 1,110 (discovery, reading_list) and 7,560 (chronicle). When interrupted: chronicle 92 runs and discovery 143 runs had finished with **0 failures**, reading_list no status. **Not counted**; to be re-run after the resume (first build is warm-up).
- **Not done yet:** the post-fix flake check, the full `test //...` on HEAD (the isolate-wide count makes a test that leaves a `FileStore` call running fail the next one loudly; not yet checked across the whole suite), `tool/checks/tl_merge_gates.sh`.
- 2026-12-10 (Engineer, resumed after the disk-cache clear; the cut post-fix run above is not counted):
  - **Full `test //...` on HEAD, first pass (`5652dc2c`): 498 of 502**, 4 BDD suites red: `characters_details`, `comics_details`, `trivia_quiz`, `library_reading_list_editor`. In each, one case ("A rejected refresh during a write signs out…" and similar) saw the store idle **before** the sign-out's delete had started, and every later case then waited 20 s on a call left running. Cause (test-side, no product defect): `I am signed in as` signs in inside `runAsync`, so `Session._tail` is a future of the real zone; a later `_enqueue` from the test body chains on it, and its next step is a real-zone microtask that runs only at a `runAsync` turn. **Fix** (`913b0eaf`): `mcAwaitStorageIdle` ends only after two rounds in a row (a `runAsync` turn and a pump each) with nothing pending; a microtask always runs in the next turn, so this counts zone hops, not time. New test "waits for a write queued behind a future of the real zone…" (fails with the single check). No product code keeps I/O running after its owner is disposed: none found.
  - `6d16f496`: the counting runs only with asserts enabled (F-0098, "Cost of the counter"). Full `test //...`: **502 of 502** (and 502 of 502 on `913b0eaf`).
  - `e23ce1a2`: deterministic T-0096-AC3 test of failure 3 ("the old 20-round budget gives up before a sign-in whose save lands after round 20…"): the old `_settleRealIo` loop copied verbatim, a save delayed 5 s, the answer still null where the old test awaited it; it does not run the hang itself.
  - **Post-fix flake check** (an export of `6d16f496`; the three targets are unchanged at HEAD), the R3 recipe (10 busy loops, `--local_test_jobs=28`), warm build first, `evidence/T-0096/post-fix-flake-check.log`, all measured:

    | Test | Pre-fix (R3) | Runs to the first failure pre-fix | Post-fix |
    |---|---|---|---|
    | discovery `bdd_test` | 1 / 200 (and 2 / 134 in R2) | 111 | **0 / 1,110** (run A, alone) + **0 / 200** (run B, with the others) |
    | `reading_list_route_test` | 2 / 500 | 111 | **0 / 1,110** |
    | chronicle `routes_test` | 1 / 500 | 756 | **0 / 7,560** (about 50 min of run B) |

    Per-run times were lower than in R3 (discovery 31 to 35 s against 68.6 s, chronicle 3.4 s against 5.6 s): same recipe, but other tenants' builds also loaded the machine during R3. Inferred bound: at 0 of 7,560 the chronicle failure rate is below about 1 in 2,500 (95 %, rule of three), against about 1 in 500 to 750 before.
  - New and changed targets, 20 uncached runs each: `file_store_test`, `storage_io_test`, `storage_idle_test` 20 / 20.
  - **Gates** (`22f616da`, `MC_TL_OUTPUT_BASE` = my output base): first pass red on lint (`file_store_test.dart:236`, `return_of_invalid_type_from_closure`) and `T-0065-AC5` (`tool/mcgen` `split_imports_test`: the three new `session.dart` names were missing from `tool/mcgen/lib/src/core/split_libraries.dart`); both fixed. Second pass: **22 of 22 EXIT 0, dirty files 0** (`evidence/T-0096/tl_merge_gates.txt`).
  - **JUnit case set** against the base (`6fad1346`; `origin/main` has since moved to `a203797b`, docs only): 5,592 → 5,604 cases, 500 → 502 targets, all pass, **12 cases only after, 0 only before**: the T-0096-AC3 tests (4 in `file_store_test`, 1 in `storage_io_test`, 7 in `storage_idle_test`) (`evidence/T-0096/junit-cases-compare.txt`).

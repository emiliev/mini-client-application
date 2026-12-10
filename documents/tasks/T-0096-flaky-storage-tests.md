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

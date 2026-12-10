# F-0098: Widget tests waited for real storage I/O by the clock, and ended with it still running

- **Date:** 2026-12-10
- **Author:** crew: Engineer (T-0096)
- **Type:** Bug root cause
- **Related:** T-0096, supersedes F-0095; F-0038 (fact 1: real I/O under fake time), F-0097 (the failures and their logs), ADR-0006

## Summary
The three rare failures under load have one cause: **a `testWidgets` body cannot await the app's real file I/O, and the tests either guessed how long it takes or did not wait at all.** Under fake time each `dart:io` call completes in real time, and the code after it runs only at the next pump (F-0038 fact 1). Three things went wrong with that, all in test code (no product defect was found):

1. **The 50 ms quiet window** (failure 1). `mcFinishStorageIo` (`utility/mc_test_steps/lib/storage_io.dart:28-50` at `6fad1346`) returned once the storage directory had not changed for 25 rounds of 2 ms. One I/O call that takes longer than that (a read, an open, a flush: none changes the directory) ends the wait while the recent-searches queue is still writing. `DiscoverySearchBloc` shows the history only when the last `add` has completed (`_historyVersion`), so `discovery_search.history` was not on screen.
2. **Tests that end with a write in flight, then delete the directory** (failure 2). After the test body nothing pumps the fake zone again, so a write's next step never runs, but the call already handed to the I/O thread still runs. If it creates a file while the `tearDown`'s `deleteSync(recursive: true)` empties the directory, the delete fails with `Directory not empty` (errno 66). In `reading_list_route_test` that write is the feature flags' cache (`utility/mc_feature_flags/lib/src/feature_flags.dart:489-491`, the fetch that a sign-in's new session epoch starts): nothing in the test waits for it. The same race is in `McTestSession._finish` (`utility/mc_test_utils/lib/session.dart:82-84` at `6fad1346`), which deletes the session's directory the same way: reproduced there too.
3. **A fixed real-time budget followed by an unpumped `await`** (failure 3, inferred, not reproduced). `_settleRealIo` in `app/wiring/chronicle_wiring/test/routes_test.dart:128-138` (at `6fad1346`) gave the sign-in 20 rounds of 20 ms, then returned silently. The session save is about six I/O calls. If they did not all land, the test went on to `await pending` (line 229): a future that only moves on a pump, so the test hung until the 50 s limit, as in the log.

## Evidence
Reproduction on an exported tree of `6fad1346` (unchanged), own output bases, `--nocache_test_results`:

| Run | Load beside it | `discovery_search:bdd_test` | `reading_list_route_test` | `chronicle_wiring:routes_test` |
|---|---|---|---|---|
| R1: 100 runs each, `--local_test_jobs=14` | none (machine load 5 to 12) | 0 of 100 | 0 of 100 | 0 of 100 |
| R2: 200 runs each, `--local_test_jobs=14` | a `test //...` on a second output base, repeated (load 40 to 99) | 2 failures in the first 134 runs (see below); the disk filled at run 135 (another tenant), so runs 135 on and the other two targets' last runs are void | no status (Bazel stopped at the first failure without `--keep_going`) | 0 of 200 |
| R3: see the task log | 10 CPU busy loops, `--local_test_jobs=28` | see the task log | first failure at run 11 | see the task log |

- R2 run 111: "The searches that found something are remembered…" [T-0046-AC6], `Found 0 widgets with key [<'discovery_search.history'>]`, the same case and line as F-0095 (`evidence/T-0096/repro-prefix-discovery-run111-history-missing.log`).
- R2 run 126: another case of the same target, `Deletion failed … Directory not empty, errno = 66` in `McTestSession._finish` (`…run126-deletion-failed.log`): failure 2's race in the shared helper.
- R3 run 11: `reading_list_route_test`, "a double tap on New reading list…", `FileSystemException: Deletion failed` at the `tearDown`'s `deleteSync` (`…reading_list-run11-deletion-failed.log`): failure 2, in the sibling case of the one in F-0097.
- **Which write:** an instrumented copy of the original `FileStore` (`evidence/T-0096/probe-instrumentation.py.txt`) printed every call and completion in `reading_list_route_test` (`probe-reading_list_route_test-io-trace.txt`). In the deep-link case four calls start (a flags cache write at boot, the cache delete and the session write of the sign-in, the cache write of the new epoch's fetch) and three finish: one `feature_flags.cache` write is still running when the body ends, and it never finishes. Earlier tests of the same file leave one each (the count at the start of a test is not 0).
- The failure logs of F-0097 are copied in `evidence/T-0096/failure2-…log` and `failure3-…log`.

## The fix (T-0096)
- **`FileStore.pendingOperations` and `FileStore.pendingOperationsInIsolate`** (`utility/mc_storage/lib/src/file_store.dart`): how many `read` / `write` / `delete` calls have not completed, counted from the call (also while queued behind an earlier write of the key) until the caller has the result. The isolate-wide count also sees a store that no container has published yet (boot reads the saved session while the root container is still staged). This is the only product-code change; nothing in the app reads it.
- **`mcAwaitStorageIdle(tester)`** (`utility/mc_test_utils/lib/session.dart`): pumps, with 1 ms of real time in between, until the count is 0. It knows the I/O is done, so a slow machine only makes it longer. It fails after 20 s of real time (a call that never completes, or one an earlier test left running).
- **`mcFinishStorageIo`** is now `mcAwaitStorageIdle` (same signature, `afterEachPump` kept).
- **`McTestSession._finish`** drains the storage after unmounting and before deleting the directory.
- **`mcAppTestWidgets`**: `testWidgets` that unmounts the app and drains the storage at the end of the body (inside the fake zone), for the tests that boot the whole app over their own directory and delete it in `tearDown`.
- **`mcSettleWithStorageIo(tester)`**: `pumpAndSettle` in which every 100 ms frame first waits for the storage; it replaces the fixed loops (`for (var i = 0; i < 20; i++) { runAsync(20 ms); pump… }`) of the sign-in and search helpers.

## Implications / actions
- **A widget test never waits for storage by the clock.** Use `mcAwaitStorageIdle` (no fake time passes) or `mcSettleWithStorageIo` (settles). A `testWidgets` that boots real storage and deletes its directory uses `mcTestWidgets` or `mcAppTestWidgets`, never a plain `testWidgets` with a deleting `tearDown`.
- **A test that leaves a `FileStore` call running breaks the next one in the same file loudly:** the isolate-wide count never returns to 0, and the next `mcAwaitStorageIdle` fails after 20 s, naming the count. That is deliberate (no silent race), and it is why every `testWidgets` with real storage must end through one of the two wrappers.
- `tester.runAsync(() => something())` that awaits the operation itself (`i am signed in as`, the favourites probes) is correct and was not changed.

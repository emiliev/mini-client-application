# F-0095: `discovery_search:bdd_test` failed once: the recent-searches list was not on screen (not root-caused)

- **Date:** 2026-12-09
- **Author:** crew: Engineer (T-0095)
- **Type:** Bug root cause (**draft, not root-caused**)
- **Related:** T-0095 (where it was seen), T-0046 (the feature and its ACs), ADR-0006 (never retry a flaky test)

## Summary
One case of `//feature/discovery/discovery_search:bdd_test` failed once, on an unpatched tree, under heavy machine load:
- the case: "The searches that found something are remembered, most recent first, without repeats, at most 10 [T-0046-AC6]";
- the failure: `Found 0 widgets with key [<'discovery_search.history'>]` in the step "the recent searches show" (`discovery_search_env.dart:272`).

The same target passed in the build before and the build after, on the same tree. It was not retried. Nothing here says whether the cause is the test (a missing pump or settle) or the product (a race between storing and reading the search history). Root cause to be dispatched by the TL.

## Evidence
- **Tree:** `e48625ee` (T-0093's pins `rules_dart-v0.44.0` / `rules_flutter-v0.49.0` + `origin/main` `f2eaacdb`), exported into a private tree with no change. The rules patch queue was empty.
- **Which build:** the T-0095 counts driver on that tree ran these builds, each `test --build_tests_only --test_tag_filters=-ios_integration,-app //... --disk_cache=`:
  1. a clean build: passed 500 of 500;
  2. a null build;
  3. E01 and its revert rebuild;
  4. E03 (an `assert` in `utility/mc_prelude/lib/src/result.dart`): passed;
  5. **the rebuild after reverting E03: this test failed** (1 of 500; exit 3). It re-ran because `mc_prelude` reaches it;
  6. E11 (an image edit), which re-ran it: passed.
- **Output:** [`../evidence/T-0095/F-0095-discovery-search-failure.log`](../evidence/T-0095/F-0095-discovery-search-failure.log). That is Bazel's `--test_output=errors` copy: 46 passed, 1 failed, with the stack:
  - `shownHistory` (`test/feature/util/discovery_search_env.dart:272`);
  - `theRecentSearchesAre` (`test/feature/step/the_recent_searches_are.dart:9`);
  - `discovery_search_typing_test.dart:182`.

  The `test.log` in the testlogs directory was overwritten by build 6.
- **Load:** the machine was shared with other agents' builds. The load average was 49 at 12:14 (14 cores), when the driver started. The failing build finished at 12:32, with 288 s elapsed. The suite ran for 76.7 s, with up to 14 actions in parallel. Load was not sampled at the moment of the failure.
- **Not done:** no retry, no `--runs_per_test`, no reading of the step or the product code.

## Implications / actions
- For the TL: dispatch the root cause. A likely first step is `test //feature/discovery/discovery_search:bdd_test --runs_per_test=50 --nocache_test_results` under load (`--local_test_jobs` high, a parallel build), then read what the step waits for before it looks for `discovery_search.history`.
- Until then, a red merge gate on this target is not evidence against a rules patch: check whether it is this case first.

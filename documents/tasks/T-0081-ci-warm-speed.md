# T-0081: CI: profile a warm run and cut its fixed overhead (P-123)

| Field | Value |
|---|---|
| Status | In Progress (resumed 2026-12-10 with a narrower first step: affected-test selection in CI) |
| Owner | crew: Engineer (Sonnet, worktree). The TL pushes the branch and relays CI logs and artifacts, because crew never push. |
| Verification | ADR-0015: `/code-review`, TL merge gates, **plus green CI runs on GitHub that show the time saved** |
| Branch | `fleet/T-0081-ci-affected-tests` (from `origin/main` on 2026-12-10; the old `fleet/T-0081-ci-warm-speed` holds one WIP commit from November, 370 commits behind: read it, do not merge it) |
| Created | 2026-11-28 |
| Depends on | T-0068 (CI) |
| Related | P-123; F-0068; ADR-0015 |

## Why
Every merge to `main` starts a macOS run. Private-repo macOS minutes bill at 10×. Recent warm `main` runs took 9 to 23 min, about 90 to 230 billed minutes each. Phase E will merge one batch after another. In run 3 the work was mostly fixed overhead: `bazel test` took 750 s with about 2,400 disk-cache hits and only about 500 actions executed, and the sim build took 403 s.

## Scope
- **In:**
  - **Measure first.**
    - Add `--profile` / `--generate_json_trace_profile` output for the Bazel gates. Also add `--execution_log_compact_file`, or a cheaper equivalent, only if it helps.
    - Upload the profiles as a CI artifact on every run, not only on failure; they are small.
    - Locally, reproduce "warm disk cache, fresh output base" (`MC_CI_CACHE_DIR`, new `--output_base`) and break the time down:
      - analysis;
      - external-repo fetch and extraction (Flutter SDK, iOS engine and the rest);
      - actions that miss the disk cache, and why (`--execution_log`, or the profile's critical path);
      - test execution;
      - link and sign.
  - **Then cut, keeping the gates' meaning:**
    - Avoid repeated analysis across gates 2, 3, 4, 7 and 10. Can lint run as an aspect inside the test invocation? Can the sim build share it?
    - Find actions that should hit the cache but don't, such as non-hermetic inputs or volatile stamps.
    - Cache what is safe to cache: for example, the extracted external repos or `--repo_contents_cache`, if Bazel 9.3 supports it. Mind the 10 GB repo cache cap.
    - Stop running the same work twice: gate 6, mcgen pub get, analyze and test, vs anything else.
  - Any change to what a gate checks must be argued in the finding. "Faster but checks less" is not acceptable without TL sign-off.
  - **Budget:** at most 4 GitHub runs, each pushed by the TL on `fleet/T-0081-ci-warm-speed`. Make each one count, and ask the TL for a push with a clear hypothesis.
- **Out:** remote cache or remote execution, self-hosted runners, dropping gates, Linux runners for subsets (note the idea in the finding if the numbers support it).

## Step A, 2026-12-10 (PO: "do it"): only the affected tests on branches and pull requests
**Why now.** T-0094 made the set of tests an edit can reach small (F-0094, F-0097), and `tool/ci/affected_tests.sh` computes it from a diff. CI still runs `bazel test //...` and relies on the restored disk cache to skip the rest; when the cache misses (it is restored from the newest saved entry and saved only on non-PR runs), a one-line change runs all 500 tests. Since 2026-12-09 CI has 15 gates; gate 2 (`bazel test //...`) took 319 to 648 s and gate 3 (lint) 9 to 2,307 s in the last five runs on `main`.

**What to build.**
- On pushes to `fleet/**` and on pull requests, gate 2 runs the tests `affected_tests.sh` selects against the merge base with `origin/main` (the checkout must have that history: check `fetch-depth`). When the script answers `//...` (a change to the build graph: `MODULE.bazel`, `.bazelrc`, `*.bzl`, lock files…) the gate runs everything, as today. Nothing selected is a pass that says so in the log.
- On pushes to `main` and on `workflow_dispatch`, gate 2 stays `bazel test //...`: the backstop.
- Decide with evidence whether gate 3 (lint), gate 10 (the simulator app build) and gate 11 (app-tagged tests) can be narrowed the same way on branches (lint over the changed packages and their dependents; the app build only when the app's closure changed). Propose it in the task file before you build it; lint narrowing needs proof that a seeded analyzer error in a changed file, and one that only shows in a dependent of a changed API, still fail.
- `tool/ci/ci.sh` keeps working locally with no arguments (everything) and gets one switch for the affected mode, so that crew can run exactly what CI will run on their branch.

**Negative controls (each is a check named `T-0081-AC5_*`, runnable locally on a clone):** a body edit in one leaf feature selects that feature's tests and the app-level tests that reach it, and nothing else; a `.bazelrc` edit selects `//...`; a seeded failing test in an affected package fails the gate; a deleted or renamed file still selects the tests that depended on it (the script already handles renames: keep its test); a docs-only change selects nothing.

**Budget:** at most 4 GitHub runs on the branch, pushed by the TL. One run must be a branch push whose disk cache is cold or stale, to show the bound.

## Acceptance criteria
- **T-0081-AC1:** a warm-run breakdown table goes in the finding: local warm with a fresh output base, plus at least one GitHub warm run, with the profile attached as evidence. It shows where the minutes go.
- **T-0081-AC2:** a warm GitHub run of the final branch is measurably faster than the median of recent warm `main` runs. Record before and after per gate. Every gate still runs and still fails when it should; re-run the T-0068-AC4 style negative only if the gate wiring changed.
- **T-0081-AC3:** `tool/ci/ci.sh` still passes on a fresh local clone, and `actionlint` is clean, with actions pinned to SHAs. `test --lockfile_mode=error //...` stays green, and the lockfiles are unchanged.
- **T-0081-AC5 (step A):** branch and pull-request runs test only the affected set (and whatever else the proposal narrows), `main` runs everything; the negative controls pass; a GitHub branch run with a small change shows gate 2's time against the last full runs; `actionlint` clean; the T-0068-AC4 style negative (a failing test fails the run) re-run because the gate wiring changes.
- **T-0081-AC4:** finding `F-0081-ci-warm-speed.md` exists, and `tool/README.md` has the new CI durations.

## Log
- 2026-11-28: Created and dispatched (TL). Recent warm `main` runs took 9, 12, 21, 22 and 23 min. Runs on `main` cancel older runs of the same ref.
- 2026-11-28: Paused by the TL. The PO paused feature work to profile Bazel (T-0082), which needs a quiet machine and the agent slot. Resume after T-0082.
- 2026-12-10: Resumed by the TL with step A (affected-test selection). The profiling scope above stays for after step A.
- 2026-12-10 (Engineer, step A): **Proposal for gates 3, 10 and 11 on branches and pull requests. Nothing below is built; only gate 2 is, until the TL answers.** `main` and `workflow_dispatch` keep every gate whole.
  - **Principle.** Reuse the one selector (`tool/perf/affected.py`: changed files since the merge base, `//...` on a graph-file change, `//pkg:all` for a BUILD, new or deleted file). It already prints the reverse closure of the change; today it keeps only the tests of it (`tests(...)`). Gates 3 and 10 need other filters over the same closure, so it gets a `--kind` switch (`tests` default, `all` = rule targets of the closure, `app` = the closure that reaches the app). No second selector.
  - **Gate 3 (lint).** Run `build --config=lint` over `rdeps(//..., changed)` (every rule target, libraries and tests, not only tests) instead of `//...`. This is exactly the set whose analyzer and format actions have a changed input, so it is what a warm `//...` would re-run (an edited public API reaches its dependents through their summaries, and they are in the closure). What it saves: nothing when the disk cache is warm (gate 3 took 9 s then), all of the cold cost when it is stale (2,307 s after the import rewrite). What it must still catch, as controls on a clone: (a) a seeded analyzer error in a changed library fails; (b) a changed public signature that breaks only a dependent (the dependent's file is not edited) fails; (c) a format error in a changed test file fails; (d) an `analysis_options` or `.bazelrc` edit selects `//...`. Risk: lint of an untouched package never runs on a branch. That is the same coverage as the cache gives and `main` still lints `//...`; a lint rule that is changed lives in `.bazelrc`/`analysis_config` (root package), which selects everything.
  - **Gate 10 (simulator app build).** Skip when no changed file is in `deps(//app/mini_client:mini_client_ios)` (one query: `rdeps(//app/mini_client:mini_client_ios, changed)` empty means nothing in the app's closure changed; tests, docs, tool and CI-only edits qualify). The log says "app closure unchanged: skipped". Otherwise build as today. Controls: (a) a compile error seeded in a library inside the closure fails the gate; (b) a test-only edit skips it; (c) a `.bazelrc`, `MODULE.bazel` or a BUILD edit of a closure package does not skip. Saves the 400 s of a cold or stale run on every test-only or tool-only branch. Gate 13 (no generator in the build) keeps running: its aquery is analysis only.
  - **Gate 11 (app-tagged tests).** Today a no-op (a query finds no `app` test). Narrow it the cheap way: the same invocation over `attr(tags, "\bapp\b", <gate 2's affected set>)`, `//...` when gate 2 ran `//...`. Control: a seeded `app`-tagged failing test in an affected package fails, and in an unaffected package is not run. It costs nothing now and keeps its meaning when the first app test lands.
  - **Decision wanted.** Build all three (my recommendation, gate 3 last because it needs the `--kind all` selector and the most controls), or only 10 and 11, or none.
- 2026-12-10 (Engineer, step A): **Gate 2 built; proposal above still waiting for the TL.** `tool/ci/ci.sh --affected` (or `MC_CI_AFFECTED=1`, base `MC_CI_BASE`, default `origin/main`): gate 2 runs `--target_pattern_file` over `affected_tests.sh`'s answer; `//...` on a graph change or when no merge base exists (the log says why); empty = "nothing to test (PASS)". Workflow: `MC_CI_AFFECTED` is `1` on `pull_request` and on `push` to any ref but `main`; `checkout` gets `fetch-depth: 0` only then. `actionlint` clean. Controls: `tool/checks/T-0081-AC5_affected_selection.sh` (9 rows, all PASS, `documents/evidence/T-0081/AC5_controls.md`) and `tool/perf/tests/test_t0081_ac5.py`. Found by control 4: a deleted file still listed in BUILD left a dangling label and the query returned 1 test of 23; `affected.py` now maps a deleted or renamed-away path to its package (`//pkg:all`). Gates: `tl_merge_gates.sh` 21 of 22 green, 0 dirty files; `gen_check_all` failed with ENOSPC (the data volume had 1.2 GB free; four old `mc-gen-check-*` dirs of 0.1 to 3.6 GB in `$TMPDIR`, from other sessions, not removed) and was not re-run. `ci.sh` full: 15 PASS (192 s warm); `ci.sh --affected` on this branch: 15 PASS, gate 2 selected 0 tests (the diff touches no test input). Not verified without GitHub: the `fetch-depth: 0` checkout giving `origin/main` and a merge base on a `pull_request` merge ref and on a branch push, and the expression's value on each event.
- 2026-12-10 (Engineer, review round, TL answer: build gates 11, 10, 3 in that order): **Fixed.**
  - **1 `fetch-depth`:** the operands are the strings `'0'` and `'1'` (the number 0 is falsy in an expression, so the first version always gave 1). I kept a full fetch (about 60 MB of packs) rather than a deepening loop: one step, no guessing of a depth, and the merge base of any branch exists. `ci.sh` now warns when it is missing anyway: log line, `::warning title=Affected mode inactive (no merge base)::`, a `Warning:` line in the job summary, and the gate names say "(affected mode: no merge base)"; the gates then run their full scope.
  - **2 startup options:** `affected_tests.sh` splits `MC_BAZEL_STARTUP` as `ci.sh` does and hands each word to `affected.py` (`--bazel-startup=`), plus `--query-arg` for the cache flags; the query uses the test run's server. Tested with two options in both orders (`tool/test/ci_infra_test.sh`) and, against real Bazel, by running both control scripts with `--output_base=... --host_jvm_args=-Xmx3g`.
  - **3 CI mechanism files select `//...`:** `CI_MECHANISM_FILES` and `CI_MECHANISM_PREFIXES` in `affected.py` (`tool/bazelw`, `tool/rules_fork.sh`, the selector, `.github/`, `tool/ci/`, `tool/checks/`), one unit test per path. Gate 16, "affected-mode unit tests", runs `test_t0081_ac5`, the selector part of `test_t0094_ac1` and `tool/test/ci_infra_test.sh`: 3 s, no Bazel, so it is a gate of its own rather than part of an existing one. The README sentence that admitted a workflow-only edit selects nothing is gone.
  - **4 names:** the table says what ran: `bazel test (affected: N targets)`, `(affected: nothing selected)`, `//... (affected: graph change)`, `//... (affected mode: no merge base)`; the same for gates 3, 10 and 11, and `sim app build (skipped: app closure unchanged)`.
  - **5 manual:** every query leaves out `attr(tags, manual, //...)` (unit test and a stub test of the query text).
  - **6 evidence:** `tl_merge_gates.sh` did exit 1 after the failed `gen_check_all` (my run printed `tl done 1`): `run` sets `rc=1` and the script ends with `exit $rc`; the `**PASS T-0065-AC5**` line was only `tail -1` of the mcgen gates' own log. The script now ends with `RESULT: ALL GATES PASSED` or `RESULT: FAILED (<names>)` and labels the mcgen line. `documents/evidence/T-0081/tl_merge_gates.txt` is replaced by the green run at the end of this round.
  - **7 finding:** F-0099.
  - **8 disk cache GC:** `.bazelrc` has `common --experimental_disk_cache_gc_max_size=30G` and `--experimental_disk_cache_gc_max_age=7d` next to the cache flag, with the reason. Accepted by `query`, `cquery`, `aquery`, `info`, `build`, `test` and `run` (the gates ran them all after the change). `ci.yml` and `ci.sh` set neither flag, so CI's 1.3 GB cache is unaffected.
  - **9 disk:** `tl_merge_gates.sh` exits 2 with a clear message under 20 GB free (`MC_TL_MIN_FREE_GB`); `tool/gen.sh --check` runs its generator with a private TMPDIR that an EXIT, INT and TERM trap removes; both have tests in `tool/test/ci_infra_test.sh`.
  - **Gates 11, 10, 3 built.** Controls: `tool/checks/T-0081-AC5_gates_3_10_11.sh` (selector rows and rows that build), results in `documents/evidence/T-0081/`.

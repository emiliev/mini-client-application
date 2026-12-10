# F-0097: Timed `bazel test //...`: the rules update, the test optimisations and the shared asset tree

- **Date:** 2026-12-10
- **Author:** Tech Lead
- **Type:** Benchmark
- **Related:** T-0093, T-0094, T-0095, F-0089, F-0094, F-0096, upstream issues #190 to #198 on Mivr/ai_rules_dart

## Summary
- **The rules update (0.38.0 / 0.42.0 to 0.44.0 / 0.49.0) is neutral for test builds:** clean 134.7 s against 133.5 s, edits equal in CPU and spawns. Peak memory of a clean build is about 0.5 GiB higher (one run of 4 pairs; not confirmed).
- **One shared test asset tree (queue patch, upstream #193):** an image edit takes 5.5 s where it took 14.4 s; a clean build uses 16 % less CPU and about 7 % less wall-clock (noisy). The patch stays in the queue.
- **The analysis aspect under `--config=lint` only (OPT 1b, upstream #194):** a clean build uses 9 % less CPU, 5 % less wall-clock and 0.6 GiB less peak memory.
- **The split test libraries (OPT 3):** a rarely used step 51.2 s to 2.9 s; the golden harness 74.2 s to 9.0 s; the test container 78.7 s to 68.7 s; the session flags 74.9 s to 73.2 s. A clean build costs nothing more.
- **Everything together, clean build:** 149.1 s to 131.8 s, CPU 0.72×, peak memory 7.6 to 6.8 GiB, 4,454 to 3,432 spawns.
- **Three tests failed once each under load during these runs** (see Flaky tests). They are not caused by any change measured here, as far as the evidence goes, and are not root-caused.

## Method
- `tool/perf/run_matrix.py ab` from a dedicated worktree at `2193b121`: two private clones (A = before, B = after), own output bases, no disk cache, build kind B3 (`bazel test //...`), arm D. Clean cells are fresh-server builds; edit cells run on a warm server with a fresh variant of the edit per repeat. Pairs alternate in ABBA order.
- One Apple M4 Pro (14 cores), on mains power, no crew agent and no other Bazel server running. The harness refuses to start at load 2 or more and discards a build that something else disturbed.
- Medians below; "ratio" is the geometric mean of the per-pair B/A, with the range over the pairs.
- Every build is one row of `documents/evidence/T-0094/timed/records.tsv` (run, refs, cell, pair, side, wall, CPU, peak, spawns).

## Results

### The shared test asset tree: `7b8921fb` against `1fa40102`
| Cell | Pairs | Wall A | Wall B | Wall ratio | CPU A | CPU B | Spawns A / B |
|---|---|---|---|---|---|---|---|
| clean | 6 | 130.4 s | 123.5 s | 0.93 (0.79 to 1.03) | 1,055 s | 892 s | 3,591 / 3,249 |
| image edit (E11) | 4 | 14.4 s | 5.5 s | 0.38 (0.37 to 0.38) | 146 s | 37 s | 235 / 16 |
| leaf body edit (E01), control | 4 | 16.3 s | 14.9 s | 0.94 (0.91 to 1.04) | 109 s | 109 s | 43 / 43 |
| null, warm | 6 | 0.4 s | 0.4 s | 0.95 | | | 0 |
| null after a restart | 3 | 6.2 s | 5.7 s | 0.92 (0.90 to 0.97) | 66 s | 57 s | 0 |

Peak memory does not move (6.8 against 6.6 GiB clean). The control's CPU and spawns are identical; its wall ratio is inside the pair-to-pair spread.

### The analysis aspect: attached to every command (`perf/aspect-attached`, a local variant of `2193b121`, never pushed) against `2193b121`
| Cell | Pairs | Wall A | Wall B | Wall ratio | CPU A | CPU B | Peak A | Peak B | Spawns A / B |
|---|---|---|---|---|---|---|---|---|---|
| clean | 4 | 128.2 s | 121.1 s | 0.95 (0.92 to 0.99) | 1,011 s | 918 s | 7.4 GiB | 6.8 GiB | 3,762 / 3,432 |

One build was discarded (the Mac was on battery for a moment) and repeated.

### The rules: `05200fd0` (0.38.0 / 0.42.0) against `7b8921fb` (0.44.0 / 0.49.0), same tree otherwise
| Cell | Pairs | Wall A | Wall B | Wall ratio | CPU ratio | Peak A | Peak B | Spawns A / B |
|---|---|---|---|---|---|---|---|---|
| clean | 4 | 134.7 s | 133.5 s | 1.00 (0.92 to 1.11) | 1.00 | 6.4 GiB | 6.9 GiB | 3,252 / 3,591 |
| leaf body edit (E01) | 4 | 16.4 s | 18.4 s | 1.08 (0.98 to 1.19) | 0.97 | 4.4 GiB | 4.2 GiB | 43 / 43 |
| leaf API edit (E02) | 4 | 15.2 s | 15.1 s | 0.99 (0.91 to 1.07) | 0.99 | 4.6 GiB | 4.6 GiB | 49 / 50 |
| core body edit (E03, `mc_prelude`) | 4 | 82.4 s | 81.5 s | 0.95 (0.84 to 1.03) | 1.00 | 4.4 GiB | 4.4 GiB | 658 / 658 |
| null, warm | 4 | 0.45 s | 0.5 s | 1.11 (1.08 to 1.17) | 1.14 | 4.0 GiB | 5.0 GiB | 0 |
| null after a restart | 3 | 6.2 s | 6.6 s | 1.06 (1.02 to 1.10) | 1.08 | 1.1 GiB | 1.2 GiB | 0 |

The 339 extra spawns of a clean build on the new rules (328 of them `DartOutlineStable`) cost nothing measurable. The null builds are a little slower (50 ms warm). The server holds about 1 GiB more during a warm null build on the new rules; with the clean build's 0.5 GiB this suggests a modest memory increase, which one dedicated run should confirm before it is reported upstream.

### The split test libraries (OPT 3): `1fa40102` against `2193b121`
| Cell | Pairs | Wall A | Wall B | Wall ratio | CPU A | CPU B | Spawns A / B |
|---|---|---|---|---|---|---|---|
| clean | 4 | 128.9 s | 127.7 s | 0.97 (0.90 to 1.04) | 897 s | 891 s | 3,249 / 3,432 |
| a rarely used step (E24) | 4 | 51.2 s | 2.9 s | 0.06 | 353 s | 7 s | 219 / 6 |
| the golden harness (E28) | 4 | 74.2 s | 9.0 s | 0.12 (0.12 to 0.13) | 576 s | 65 s | 445 / 44 |
| the session flags (E23) | 4 | 74.9 s | 73.2 s | 0.97 (0.88 to 1.03) | 578 s | 511 s | 445 / 393 |
| the test container (E27) | 4 | 78.7 s | 68.7 s | 0.84 (0.74 to 0.92) | 592 s | 448 s | 445 / 367 |

E23 and E27 stay high by design: most tests really use the session helper and the container.

### Everything: `de252ecf` (old rules, analysis inside every test, no optimisation) against `2193b121`
| Cell | Pairs | Wall A | Wall B | Wall ratio | CPU A | CPU B | Peak A | Peak B | Spawns A / B |
|---|---|---|---|---|---|---|---|---|---|
| clean | 3 | 149.1 s | 131.8 s | 0.87 (0.81 to 0.90) | 1,267 s | 907 s | 7.6 GiB | 6.8 GiB | 4,454 / 3,432 |

The first attempt stopped on a failing test (below); this is the second. The edits were not timed across the whole span; their gains are in the sections above.

### Not measured
- Lint (`build --config=lint //...`): CI gate 3 took 2,307 s on the push that rewrote 536 files' imports. Not timed here.
- OPT 2's own contribution on a clean build, and any `budget16` arm.

## Flaky tests seen during the runs
Each failed once; none was retried to make it pass; the harness stops a cell on a failing test.
| Test | Failure | Tree | Evidence (perf worktree, `tool/perf/perf-out/`) |
|---|---|---|---|
| `//app/mini_client:reading_list_route_test`, T-0048-AC5 "the link … opens the editor" | `FileSystemException: Deletion failed` in the test's own `deleteSync` of its temporary directory (`reading_list_route_test.dart:52`) | `1fa40102`, 216 tests running after E23 | `20261210T1311-w3c-opt3-edits2/AB/A/B3/E23/v2/bazel.log` |
| `//app/wiring/chronicle_wiring:routes_test`, T-0066-AC3 "requestSignIn: the trivia quiz signs in on the screen…" | did not finish within 50 s; `flutter_tester` killed, the 6 cases after it not run | `2193b121`, clean build | `20261210T1322-w4a-all-clean/AB/B/B3/C/p0/bazel.log` |
| `//feature/discovery/discovery_search:bdd_test`, T-0046-AC6 | `discovery_search.history` not found (F-0095) | before and after OPT 3, seen twice on 2026-12-09/10 by crew | F-0095 |

All three touch the tests' real storage layer (search history, reading lists, the stored session). A common cause is likely and not shown. Bazel caches a lucky pass, so these hide; root-cause task to be dispatched (P-145).

## What to do with this
- Keep queue patch `ai_rules_flutter/0001` until upstream answers #193.
- Reduce fan-in further only where an edit is frequent: the session helper and the container reach about 180 to 190 tests.
- Root-cause the three flaky tests before the next timed campaign.

# T-0097 timed windows, 2026-12-12 (TL), quiet machine, mains power, one Apple M4 Pro (14 cores)
Harness at `32e30da7` (perf worktree), product tree `origin/main` (`1a553e6b`, i.e. with T-0096, before any T-0097 change) unless stated. Medians; every build is a row of `timed-records.tsv`. Window 4 (arm T series) was not run.

## Window 1a and 1b: one full check (clean), 3 runs each; stock warm 5 runs
| Cell | Wall | CPU | Peak | Spawns |
|---|---|---|---|---|
| Bazel lint clean, arm D | 438.8 s (435.1 to 440.4) | 2,247 s | 8.62 GiB | 4,708 |
| Bazel lint clean, arm T (`budget16`) | 696.9 s (693.4 to 697.8) | 1,887 s | 5.36 GiB | 4,708 |
| Bazel lint clean, arm W (14 analyzer workers) | 1,019.4 s (1,016.9 to 1,024.1) | 11,899 s | 13.63 GiB | 4,708 |
| Bazel lint clean, arm A (analysis and format groups only) | 425.2 s (424.4 to 425.4) | 2,074 s | 5.25 GiB | 2,322 |
| stock `dart analyze`, cold analyzer cache | 17.5 s (17.4 to 18.2) | 28 s | 1.99 GiB | |
| stock `dart analyze`, warm | 10.1 s (7.2 to 13.6, falling run by run) | 16 s | 1.46 GiB | |
| stock `flutter analyze`, warm | 8.7 s (5.9 to 13.5, falling) | 12 s | 1.58 GiB | |

## Window 2: Bazel lint on a warm server, arm D, 5 runs each (NR 3)
| Cell | Wall | CPU | Peak | Spawns |
|---|---|---|---|---|
| warm-up clean | 432.2 s | 2,224 s | 8.02 GiB | 4,708 |
| N (null) | 0.6 s | 7 s | 5.81 GiB | 0 |
| NR (null after a restart) | 7.1 s | 81 s | 1.47 GiB | 0 |
| E01 leaf body | 60.4 s (59.2 to 66.3) | 266 s | 4.98 GiB | 45 |
| E02 leaf API | 63.8 s | 266 s | 5.03 GiB | 56 |
| E03 core body | 378.4 s (373.6 to 382.9) | 1,800 s | 5.35 GiB | 577 |
| E04 core API | 384.9 s | 1,856 s | 6.66 GiB | 1,041 |
| E07 freezed field | 60.8 s | 266 s | 6.66 GiB | 55 |
| E13 BDD scenario | 4.7 s | 10 s | 4.81 GiB | 4 |
| E30 one test file | 0.6 s | 7 s | 4.73 GiB | 5 |
| E31 one new lint (exit 1) | 55.3 s (41.3 to 55.8) | 251 s | 6.15 GiB | 38 to 42 |
The job hit its 2-hour cap after the last cell; the resident-after snapshots may be missing.

## Window 3: stock `dart analyze` after the same edits, 5 runs each
| Cell | Wall | CPU | Peak | Issues |
|---|---|---|---|---|
| warm-up | 17.9 s | 29 s | 2.00 GiB | 114 |
| N | 10.2 s (13.8, 12.1, 10.2, 9.1, 7.2) | 17 s | 1.39 GiB | 114 |
| E01 | 4.5 s (6.0 to 4.0) | 6 s | 0.63 GiB | 114 |
| E02, E03, E04, E30 | 3.9 s each | 4 s | 0.55 GiB | 114 |
| E31 | 3.9 s | 4 s | 0.56 GiB | 115 |

## Window 5: `flutter analyze` on a developer's checkout, tree `2f5c6e5c` (before the root excludes)
| Cell | Wall | CPU | Peak | Issues |
|---|---|---|---|---|
| no links, first run | 14.0 s | 20 s | 1.67 GiB | 114 |
| no links, warm (5) | 6.9 s (5.1 to 10.3) | 9 s | 1.14 GiB | 114 |
| live `bazel-*` links, first run | 227.3 s | 316 s | 9.42 GiB | 312,964 |
| live links, warm (5) | 80.5 s (78.6 to 125.4) | 81 s | 2.95 GiB | 312,964 |
| live links with the exclude, first run | 7.2 s | 7 s | 0.95 GiB | 114 |
| live links with the exclude, warm (5) | 5.1 s (4.7 to 6.4) | 7 s | 0.96 GiB | 114 |

## Window 6: lint before against after T-0094 OPT 3 (`1fa40102` against `2193b121`), ABBA pairs
| Cell | Pairs | Wall A | Wall B | Ratio | CPU A | CPU B | Peak A | Peak B | Spawns A / B |
|---|---|---|---|---|---|---|---|---|---|
| clean | 2 | 59.7 s | 424.3 s | 7.1 (6.9 to 7.3) | 482 s | 2,183 s | 7.37 GiB | 8.32 GiB | 4,344 / 4,696 |
| E01 leaf body | 4 | 0.8 s | 54.3 s | 67 (62 to 74) | 8 s | 236 s | 5.94 GiB | 9.37 GiB | 25 / 43 |
| E03 core body | 4 | 1.8 s | 365.3 s | 196 (192 to 200) | 11 s | 1,723 s | 5.89 GiB | 9.31 GiB | 339 / 569 |

## Read with these
- Upstream fixed #237 on its `main` on 2026-12-12 (their PR #242, "perf(analyze): summarize a target that adds libraries to a split package"); unreleased. The repository moved to `SimpleSoftwareOrg/ai_rules_dart` (old URLs redirect).
- CI on `main` for the T-0096 merge (run 48965290639): lint gate 1,620 s of 2,249 s.

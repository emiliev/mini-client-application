# Verification report — T-0095 patch 1: one asset tree for the tests that bundle nothing of their own

- **Verifier:** crew: Verifier (fresh agent, not the implementer), narrow brief (ADR-0015 exception: rules patch)
- **Date:** 2026-12-09
- **Branch / commit verified:** `fleet/T-0095-rules-test-perf-patches` @ `7e2f7317` (contains `origin/main` `7b8921fb`, the baseline). The engineer's later fix round (draft texts, a `.bazelrc` comment, an `aquery` check, a finding) is **not** verified here; the TL says it does not touch the queue patch's functional hunks.
- **Simulator:** none needed, none created.
- **Verdict:** _in progress_ (filled in at the end)

## Method
- Three private exports (`git archive`), each on its own output base, never the worktree:
  - `<scratch>/B` = `7b8921fb` (baseline);
  - `<scratch>/W` = `7e2f7317` as committed (patch + wiring);
  - `<scratch>/U` = `7e2f7317` with the line `common --@rules_flutter//flutter:test_assets=//:test_assets` **deleted from `.bazelrc`** in the private copy (patch in the queue, `//:test_assets` still declared, flag at its default). "Wiring off" below always means this copy.
- Upstream: a fresh read-only clone of `https://github.com/Mivr/ai_rules_dart` at `rules_flutter-v0.49.0` / `rules_dart-v0.44.0`, and the release archives downloaded from the URLs in `MODULE.bazel`.
- Counts come from `--execution_log_json_file` (spawns by mnemonic) and `--build_event_json_file` (test results), with a small counter of my own; not from the console summary.
- B3 flags for every `test //...`: `--build_tests_only --test_tag_filters=-ios_integration,-app //...`, plus `--keep_going --nocache_test_results --disk_cache=` and `--lockfile_mode=error`.

## Results per item

### 1. Queue integrity — PASS
| Check | Command | Result |
|---|---|---|
| Queue applies on the pin | `tool/rules_fork.sh check` | exit 0: `ai_rules_flutter: 1 patch(es) apply strictly on pin 234c191a826d`; `ai_rules_dart: queue empty` ([rules_fork-check.txt](rules_fork-check.txt)) |
| Status | `tool/rules_fork.sh status` | exit 0; both: "MODULE.bazel: patches match the queue (names and order)", no fork, no override ([rules_fork-status.txt](rules_fork-status.txt)) |
| Tags are the pinned commits | `git rev-parse` in the fresh clone | `rules_dart-v0.44.0` = `5bdd71e4…`, `rules_flutter-v0.49.0` = `234c191a…`, as in the `# rules_fork:` comments |
| Archive hashes | `curl` the two release URLs, `openssl dgst -sha256 -binary \| base64` | `JImfkQ8a…mN30=` (rules_flutter) and `clUNo0MW…Qy8=` (rules_dart): equal to `integrity` in `MODULE.bazel` |
| Patch on the archive itself | `patch -p1 -F0 --dry-run` in the extracted `rules_flutter-0.49.0/` | exit 0, all 11 files, no fuzz, no offset. The archive equals the tag's `rules_flutter/` tree except `flutter/private/prebuilt_tools.json` (archive only), which the patch does not touch |
| `MODULE.bazel` against `origin/main` | `git diff 7b8921fb 7e2f7317 -- MODULE.bazel` | urls, integrity, strip_prefix, patch_strip, `# rules_fork:` lines unchanged; only the comment block and the one `patches` entry differ |
| Lockfile | `git diff` + the clean `test` run with `--lockfile_mode=error` | `MODULE.bazel.lock` unchanged by the commit; the wired run with `--lockfile_mode=error` succeeded |
| `.bazelrc.user` | `ls`, `git ls-files` | none in the worktree, none in the export; not tracked (only historical evidence copies under `documents/evidence/T-0024`, `T-0090`) |

Code files changed against `origin/main`: `.bazelrc` (+4), `BUILD.bazel` (+15), `MODULE.bazel` (+6 −3), the queue patch and its README; everything else is under `documents/`.

### 6. Tests really ran — PASS
- Wired tree, fresh output base, `--nocache_test_results --disk_cache=`: `Executed 500 out of 500 tests: 500 tests pass`, exit 0 ([wired-clean.summary.txt](wired-clean.summary.txt)). BEP: 500 `testSummary` events, all `PASSED`; 500 `testResult` events not cached locally or remotely. Exec log: 500 `TestRunner` spawns, 0 cache hits.
- JUnit (`tool/perf/junit_cases.py collect` on that output base): 5,592 cases in 500 targets, all `pass` ([wired-cases.tsv](wired-cases.tsv)).
  - `compare` wiring off (my run) → wiring on (my run): identical, all pass, exit 0.
  - `compare` the engineer's `counts/base-cases.tsv` (`e48625ee`) → my wired run: identical, all pass, exit 0.
- No golden or other source file changed: no file in the wired export is newer than the archive it was extracted from after the run.
- No test failed, so F-0095 (`discovery_search:bdd_test`) did not reproduce in my two clean runs (each 2 to 2.5 minutes on this machine).

### 7. The counts — clean `test //...` reproduced (E11 below, under item 5)
Measured by me, exec log, no disk cache, 0 cache hits ([unwired-clean.counts.json](unwired-clean.counts.json), [wired-clean.counts.json](wired-clean.counts.json)):

| Mnemonic | Wiring off | Wiring on |
|---|---|---|
| **total** | **3,591** | **3,249** |
| `FlutterAssets` | 343 | **1** (`//:test_assets`) |
| `FlutterExtractLibraryTags` | 343 | 343 |
| `TestRunner` | 500 | 500 |
| `DartKernel` | 818 | 818 |
| `DartImportCheck` | 676 | 676 |
| `DartKernelLink` | 506 | 506 |
| `DartOutlineStable` | 308 | 308 |
| `Genrule` | 86 | 86 |
| `DartCompile` | 6 | 6 |
| tools (`DartModuleCompiler*`, `DartTestRunnerSnapshot`, `FlutterAssetsTool*`) | 5 | 5 |

The engineer's 3,591 → 3,249 and `FlutterAssets` 343 → 1 reproduce exactly; every other mnemonic is equal.

### 10. Upstream hygiene — partial (grep done; `git am` and the repro still to do)
Grep over the 40 files in `U-0004*` … `U-0012*` and every `*.patch` under `documents/upstream/` and `third_party/rules_patches/`:
- Personal paths (`/Users/`, `/home/`, `/private/var`, `/var/folders`, `/tmp/claude`): **none**.
- E-mail addresses other than `noreply@example.invalid`: **one**, `noreply@anthropic.com` in a `Co-Authored-By` line of `U-D-retrofit/0001-*.patch` (old draft, not of this task).
- Repository name: **in the three new PR patches and in every `issue.md`, `pr.md`, `repro/run.sh`: none** (and no task, finding or question numbers). It appears in:
  - author lines of older drafts: `U-0001/…0001-*.patch`, `U-D-bdd`, `U-D-injectable`, `U-D-retrofit` (`mini-client fleet <noreply@example.invalid>`), and `U-0003/…0004-*.patch` (`mini-client fleet <fleet@localhost>`, a host-style address);
  - the internal cover sheets `U-0006/README.md`, `U-0007/README.md`, `U-0009/README.md`: "mini-client", task and question numbers. These are our index pages, not the filed text, but the brief's rule covers the folder.
- Host name and user name: none.

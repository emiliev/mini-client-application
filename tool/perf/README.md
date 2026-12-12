# tool/perf: perf harness foundations (T-0016)

Python 3.9 stdlib only, no pip. Run every script as `python3 -I`. Plan: `documents/plan/04-profiling-optimization-upstream.md`.

| File | Purpose |
|---|---|
| `bench.py` | `flags` (AC1 inventory, exit 1 and names missing flags), `env`, `run --out DIR -- CMD` (timed-run skeleton: lock, env.json, contamination polling) |
| `flags.py` | Flags from `profiles/*.bazelrc` plus plan 04 §6.3, checked against `bazel help <topic> --long` |
| `env.py` | `env.json` capture, `machine_drift` (> 5 %) |
| `lock.py` | `/tmp/mc-perf.lock` (flock), foreign Bazel server / `launchd_sim` detection, mid-run contamination. Read-only on the process table: it never boots or kills anything |
| `execlog.py` | Streaming execution-log ingestion and 1:1 spawn diff by input digest |
| `traceprof.py` | Trace-profile phase totals, BEP timing |
| `sampler.py` | Process-tree sampler: Σ`phys_footprint` (KD-2), ΣRSS, per-class peaks, 1 s swap / swapouts / pressure series |
| `classes.json` | argv class table (versioned with `bench_version`) |
| `run_matrix.py` | The scenario runner (T-0082, T-0083, T-0089): `resolve`, `run`, `ab`, `regen-check`, `revert-all`; see below |
| `edits.py` | The edit corpus and its expected rebuilt sets (terms); `verify-reversible`, `verify-regen ROOT` |
| `bounds/` | Resolved K4 bounds, committed before the edit cells that use them (`run --bounds`) |
| `appmem.py` | App memory at run time on the task's own simulator (T-0089 item 7) |
| `classes_check.py` | The share of peak bytes each build leaves in `other` under a class table (T-0089 item 6) |
| `report.py` | Run summary (`documents/perf/runs/<id>.md` and `.json`) |
| `testdata/genrule_ws/` | Genrule-only Bazel workspace for real logs |

## Runs never measure a checkout (T-0089)
- `run --tree REF` clones REF under a run-owned directory (`/tmp/mc-perf-T-0082-<run>-tree/src`), builds there and removes the clone at the end. Every record carries `tree: {ref, commit}`, and every build records `tree_commit`, read from the clone before and after it. A build whose tree moved, or is not the commit asked for, fails its cell; the clone must be byte-identical to its commit after the revert (`git status --porcelain` empty) or the run fails. **Timed `run`s refuse without `--tree`**; `--smoke` and `--counts-only` may still run in place.
- `ab --base REF --head REF` already builds two private clones. Since T-0089 it also measures null builds (`--null-pairs`), null builds after a restart (`--nr-pairs`) and clean builds per arm (`--clean B1:D B1:T B2:D …`); edits that do not apply to a build kind are skipped for it.
- Untimed runs (`--smoke`, `--counts-only --shared-machine`) hold `/tmp/mc-perf.lock` *shared*: they refuse to start inside a timed window, and a timed run refuses to start while one is going (P-135 a).
- The A/B summary pairs only records of its own invocation (`invocation` in every record), only uncontaminated and timing-valid ones; a contaminated repeat is recorded as discarded and re-measured with a fresh variant (at most 3 attempts); a cell with fewer pairs than requested makes the verdict inconclusive. `run --cells ab` is refused; a failed clone is removed and fails the cell (P-135 b to e).

## The stock analyzer beside B4 (T-0097)
`run` measures `flutter analyze` / `dart analyze` with the same `measure()` as a Bazel build: the same sampler and class table (`stock_analyzer`: the analysis server; `stock_driver`: fvm, the flutter tool, the `dart analyze` front), the same record shape (`build` is `SF` or `SD`, `arm` is `-`, no spawn counts), plus `issues` (by severity and code). The analyzer's exit code is recorded, never required. Stock cells need `--tree`: they run `pub get --offline` in the clone (root and the standalone `tool/gen`, `tool/mcgen`, `tool/loc`), recorded as `stock-setup`.

| Cell | What |
|---|---|
| `stock:SD:clean` | `fvm dart analyze --cache=<fresh dir>` per repeat (`--clean-repeats`): nothing cached |
| `stock:SD:warm`, `stock:SF:warm` | one unmeasured warm-up, then `--repeats` runs (SF: `fvm flutter analyze --no-pub`, the user's `~/.dartServer` cache) |
| `…:links` | the same with live `bazel-*` links in the root (a lint build first, unmeasured), as in a developer's checkout; without `:links` the links are removed before measuring |
| `stockseries:SD`, `stockseries:SF` | warm cache: N ×`--n-null`, then E01-E04, E30, E31 (a warm-up and `--repeats` variants each) |
| `series:B4:T` | B4's series in arm T; B4's series also records `…-resident-after-clean` and `…-resident-after-edits` (the idle server tree: processes per class, each worker's footprint) |

B4's series has two more edits: **E30** (a test file's body) and **E31** (one `unnecessary_parenthesis` in E01's place). E31 makes the lint build fail by design: its builds must exit 1 (`edits.expected_exit`), and it is last in the series.

**Parity** (`tool/checks/T-0097-AC2_analyzer_parity.sh`, logic in `analyzer_parity.py`): seeds diagnostics on a private clone and tables what each check reports; untimed, refuses on battery under 30 %.

## Test speed analysis (T-0094)
Counts only; none of these runs a build.
```
python3 -I tool/perf/test_anatomy.py EXEC_LOG [--app-log B1_EXEC_LOG] --json OUT --md OUT
python3 -I tool/perf/blast_radius.py query --output-base /tmp/mc-ob-<task>-<role> --out DIR
python3 -I tool/perf/blast_radius.py report DIR --json OUT --md OUT
python3 -I tool/perf/edit_baselines.py DIR RUN_DIR… --md OUT
tool/ci/affected_tests.sh [<base ref>] [--explain] [--run] [-- <bazel test args>]
```
- **`test_anatomy.py`** reads the JSON exec log of a `test //...` build (a `run --cells clean:B3:D` record keeps it as `exec.json.gz`). It reports:
  - kernel-family spawns by kind (library module, test entry, link, tool), configuration (Flutter tests in `darwin_arm64-fastbuild`, pure-Dart tests in the transitioned `…-ST-…`) and variant;
  - libraries compiled more than once, with the reason;
  - per test, the link's module inputs against the SDK files it stages;
  - per-test outputs that are byte-identical across tests (`FlutterAssets`, `FlutterExtractLibraryTags`);
  - with `--app-log`, what an app build compiles again (X-17).
- **`blast_radius.py`** gives, for every package with a library rule, the tests in the reverse closure of its targets and files: direct, transitive, and the dependent packages that carry them. It does the same for classes of files (test utilities, steps, fixtures, barrels, pubspecs, wiring, app tests). The `query` subcommand needs a fourth file for `edit_baselines.py`: `query 'tests(//...)' --output=build > DIR/tests_build.txt`.
- **`edit_baselines.py`** sets each measured B3 edit of a run against two baselines:
  - Bazel's floor: the tests whose closure holds the changed files, generated ones included;
  - the ideal: the tests whose entry point imports them (`import`/`export`/`part`, `package:` URIs resolved through the workspace pubspecs).
  It splits the kernel work into library compiles, test entry compiles and links, so the outline cut-off shows. Any measured re-run outside the floor is counted: it would be a test `affected_tests.sh` misses.
- **`tool/ci/affected_tests.sh`** (logic in `affected.py`) prints the tests in the reverse closure of the files changed since a ref, working tree included.
  - It prints `//...` when a change can alter the build graph: `MODULE.bazel`, the lock files, `.bazelrc`, `*.bzl`, `tool/bazel/`, the rules patch queue, or a file outside every package.
  - A BUILD file, or a file no target declares, stands for its whole package.
  - It always passes an output base when `MC_BAZEL_STARTUP=--output_base=…` is set. Without one, `tool/bazelw` starts a server on the checkout's default output base, which makes timed runs refuse until it is shut down.

## Locks, signals and recovery (T-0089 review)
- Both tools turn SIGTERM into a normal unwind before they clone, build or boot anything, so a background job killed at its time cap still runs every `finally`: the revert, `bazel shutdown`, the clone's removal and the simulator's deletion. A second SIGTERM during that cleanup is ignored.
- Untimed work holds `/tmp/mc-perf.lock` *shared*: `--smoke`, `--counts-only --shared-machine`, `resolve`, `regen-check` and `appmem.py run --proof`. A timed `run`, a timed `ab` and an `appmem.py` result run hold it exclusively.
- `revert-all` reverts every state file: the top-level one that `edits.py apply` writes, and each run's (`abA`/`abB` included), each on the tree it recorded. It skips plain files, reports a broken state and carries on, and exits 1 if anything was not reverted.
- If a run id is re-run after a crash, the old clone's edit state is discarded when the clone is recreated, because its pre-images belong to the old commit. A state file that names no tree is refused.
- A `git status` that fails counts as dirty, never as clean.

## Edits on a tree with committed generated code (ADR-0019)
- E07 (freezed field), E09 (ARB string) and E13 (`.feature`) edit a generator input. `Editor.apply` writes the source edit, then runs `tool/gen.sh <package>` in the tree it edits; the regeneration's own wall time is recorded as `regen: {s, exit, packages, changed}` beside the build's stats, never inside them. Every file the regeneration changes or creates gets a pre-image, so a revert restores the generated files byte for byte (a created file is deleted); reverting one of two regenerating edits on a package regenerates for the one still applied. A tree with `MODULE.bazel` but no working regeneration is refused for these edits.
- `regen-check --run-id ID --tree REF` is the end-to-end proof (it runs the code generators, no Bazel): on a clone, each regenerating edit applies two variants, `tool/gen.sh --check <package>` passes after each, and after the revert the clone is byte-identical and `--check` passes again. On a shared machine one regeneration of `trivia_quiz` took 24 to 34 s (87 s the first time, which compiles the build script): an untimed figure.
- E01A and E03A are B2 body edits that survive AOT (P-132 c): a branch on `identityHashCode` the compiler cannot fold, with a string per variant, so `gen_snapshot` (`FlutterAotMacho`) re-runs. E01 and E03 (an `assert`) stay in B2 to measure the cut-off before it.
- The bounds (`bench_version` 3, `edits.BOUNDS_VERSION` 3) are written for the old pins without codegen, with P-132 (b)'s corrections: an import check or a format is never expected of a dependent; `FlutterExtractLibraryTags` is hi only; `FlutterIOSDebugAssets` is expected for asset edits only; links and runs of t(X) are hi, and lo names the tests that reach X or list the edited file. `resolve --tree REF --out tool/perf/bounds/<name>.json` resolves them on a clone; commit the file before the cells that use it, and pass it with `run --bounds`.

## App memory at run time (`appmem.py`)
```
python3 -I tool/perf/appmem.py run --run-id ID --tree origin/main [--launches 3] [--idle-s 60] [--screenshots] [--proof]
python3 -I tool/perf/appmem.py cleanup    # delete a leftover mc-T-0089-perf
```
Builds the sim app from a private clone (own output base `/tmp/mc-ob-T-0089-appmem-*`, removed), creates the task's simulator `mc-T-0089-perf` (no other device is ever touched; a leftover of that name is deleted first), installs, and per cold launch samples the app's `phys_footprint` every 0.5 s with checkpoints at **launch**, after the **journey** and at **idle**. The journey (home → characters → a details page → search → settings → the catalogue → three generated flows → back) is driven through the Dart VM service's HTTP interface: `getInstances` finds the app's `GoRouter`, `invoke` builds each location in the app's heap (`AppLocations.character`, `AppLocations.search`, and paths assembled from `toRadixString(36)` pieces, since const strings are inlined) and calls `push`, then `pop` back home. No product code, no taps, no flutter tool. The Dart heap comes from `getMemoryUsage`; the Simulator's own processes (the device's `launchd_sim` tree without the app, and the host's CoreSimulatorService) are reported apart. `simctl list devices` is saved before and after; the simulator is deleted on exit, error or SIGTERM. **Debug only (AC4 as decided):** the rules refuse a profile or release simulator app, and Flutter runs AOT on devices only. Debug-mode memory (JIT, the VM service on, asserts on) overstates what a release app uses. Every result carries that caveat. `--proof` marks a tooling run; a result also needs no other Bazel server or simulator running.

## The dev-session cell (`--cells devsession:B1`)
On one warm server: a clean build, a null build that must execute 0 actions, a warm-up variant of E01 and E03; then fresh variants of each edit with nothing running (`quiet`), with `mc-T-0089-perf` booted and the app this build produced installed and running (`dev`), and with the simulator deleted again (`quiet2`, the drift control). The resident load (the device's `launchd_sim` tree, app included) is sampled on its own: `stats.resident` holds its peak, mean, CPU and the peak of Bazel tree + resident per sample. Our own `launchd_sim` is not an intruder; any other simulator still is. There is no hot reload to measure: the rules' dev tool is gone (plan 06 delta 17), so an edit in a dev session is a rebuild.

## Tests
```
cd tool/perf && python3 -I -m unittest discover -s tests -v
```
Tests that run Bazel use a copy of `testdata/genrule_ws` with `--output_base` under `/tmp` and run `bazel shutdown` on cleanup. Test names carry the AC ID. The AC6 test allocates 1.5 GiB for about 4 s; the AC7 test spawns 200 `sleep` processes.

## Execution-log ingestion: what is and is not done
- **Done:** `--execution_log_json_file`. Bazel 9.2 writes *concatenated pretty-printed* JSON objects (not newline-delimited), so `execlog.iter_json_objects` is an incremental `raw_decode` reader. Per spawn only a small record is kept, nothing is sorted. KD-7 allows JSON at S0-S1 only.
- **Follow-up:** the compact log (`--execution_log_compact_file`, zstd protobuf). The Homebrew Bazel 9.2 install has no converter binary. Build Bazel's `//src/tools/execlog:converter` from the pinned source tag, then run `execlog.py --converter /path/to/converter --input_path ...`: `iter_spawns(converter=[...])` streams the converter's stdout into the same reader. Note that the converter's flags must be confirmed against the tag.
- Other Bazel 9.2 facts: `--execution_log_*` flags are mutually exclusive (one per build); `bazel analyze-profile` no longer exists; `--verbose_explanations` no longer exists (so `bench.py flags` currently exits 1 naming it; `--explain` alone remains). A missing flag in plan 04 §6.3 needs a plan edit by the Tech Lead.

## Sampler notes
No forks per sample: `proc_listallpids`, `proc_pidinfo` (parent pid, cached), `proc_pid_rusage(RUSAGE_INFO_V4)` and `host_statistics64` (swapouts) through ctypes; `sysctl` for `vm.swapusage`, pressure level and `KERN_PROCARGS2`. `ps` / `vm_stat` are fallbacks (`ps_fallback` has no footprint). Processes living under 0.5 s can be missed (plan 04 §6.4).

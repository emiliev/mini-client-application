# tool/

Scripts used by Engineers and Verifiers. All of them run on the macOS default `/bin/bash` (3.2) and need only Xcode (`xcrun simctl`, `sips`), FVM and `/usr/bin/python3` (used to parse `simctl` JSON). Nothing has to be installed.

## `e2e_ios.sh`: e2e tests on a private iOS simulator

Runs a Flutter project's `integration_test` targets on a simulator that it creates for this run only, collects screenshots and logs as evidence, and always deletes the simulator ([T-0012](../documents/tasks/T-0012-ios-sim-e2e-runner.md), [ADR-0006](../documents/adr/0006-verification-strategy.md) §5 and §6, [F-0004](../documents/findings/F-0004-ios-verification-pipeline.md)).

```sh
tool/e2e_ios.sh --task T-0010 --role engineer --project .
tool/e2e_ios.sh --task T-0010 --role verifier --project . \
    --target integration_test/browse_test.dart --device "iPhone SE (3rd generation)" \
    --runtime com.apple.CoreSimulator.SimRuntime.iOS-18-2
```

| Option | Default | Meaning |
|---|---|---|
| `--task T-XXXX` | required | Task ID. Used in the simulator name and the default evidence dir. |
| `--role <name>` | required | Any `[a-z0-9-]+` (`engineer`, `verifier`, `reverify`, ...). Used in the simulator name `mc-<task>-<role>-<pid>` and in the default evidence dir. Anything else is refused in pre-flight (exit 2). |
| `--project <dir>` | required | Flutter project (must contain `pubspec.yaml`). The runner runs from here. With the default `flutter drive` runner it must also have `ios/Runner.xcodeproj`: see "A raw tree" below. |
| `--target <file>` (repeatable) | every `integration_test/*_test.dart` | Target files, relative to the project. |
| `--driver <file>` | `test_driver/integration_test.dart` | Host-side driver. Checked only if the runner command uses `{driver}`. |
| `--device <name or id>` | `iPhone 17 Pro` | Simulator device type. |
| `--runtime <id>` | `com.apple.CoreSimulator.SimRuntime.iOS-26-2` | Simulator runtime. |
| `--evidence-dir <dir>` | `<repo>/documents/evidence/<task>/<role>` | Where the summary, logs and screenshots go. One dir per role, so Engineer and Verifier runs never overwrite each other. |
| `--runner-cmd "<cmd>"` | `fvm flutter drive --driver={driver} --target={target} -d {udid}` | Command run once per target. `{target}`, `{driver}` and `{udid}` are replaced (shell-quoted); `$SCREENSHOT_DIR` is exported. |
| `--bundle-id <id>` | Debug id of `ios/Runner.xcodeproj` | App bundle id to uninstall before each target (see "Build failures" below). |
| `--keep-build` | off | Don't delete `build/ios/iphonesimulator` before each target (for runners that reuse a prebuilt app). |
| `--keep-sim` | off | Don't delete the simulator; the script prints how to delete it. |

What it does:
1. **Pre-flight** (before any simulator exists): checks `xcrun`, `sips`, `pgrep`, `fvm` (only if the runner command uses it), the project, targets and driver, that the runtime exists and is available, that the device type exists, and that the runtime supports it. A bad value fails in about a second, with exit code 2 and the bad value in the message.
2. Prepares the evidence dir. It belongs to the run: the previous run's outputs there (`e2e-summary.md`, `e2e-*.log`, `*.png`) are removed, so no stale screenshot lingers, and any other file is kept. A dir that holds PNGs but no `e2e-summary.md` written by this script is refused (exit 2), because those PNGs belong to someone else.
3. Creates `mc-<task>-<role>-<pid>` with `simctl create` (never `clone`), boots it and waits with `simctl bootstatus -b`.
4. Runs each target with `SCREENSHOT_DIR` set to a per-target temp dir. The output goes to `e2e-<target-basename>.log` (for example `e2e-app_test.log`) in the evidence dir. A failing target prints the last 30 lines of its log and the script carries on with the next target.
5. Copies each screenshot into the evidence dir. It is downscaled with `sips -Z 1200` **only if it is taller than 1200 px**; anything else is copied byte for byte. If a name is already taken in this run, the later file is saved as `<target-stem>-<name>.png`, then `<target-stem>-3-<name>.png` and so on until it is unique; log names work the same way (`e2e-<stem>-2.log`, …). If a screenshot can't be written, the run stops with exit 4 and the file is not listed in the summary.
6. Writes `e2e-summary.md`: result, task, role, device, runtime, simulator name and UDID, runner, per-target result, duration and log, and the screenshots with their original size. It is rewritten after each target, so an interrupted run still leaves a summary (`INTERRUPTED (SIGINT)`).
7. A `trap` on `EXIT`, `INT` and `TERM` stops the runner (it runs in its own process group, so children that were re-parented are killed too; SIGTERM, then SIGKILL after 5 s), keeps the interrupted target's log link and any screenshots it had already taken, then shuts down and deletes the simulator. During teardown, further SIGINT and SIGTERM are ignored, so a second Ctrl-C can't leave the simulator behind. `SIMULATOR_DELETED_AT=` is printed only once a fresh listing confirms the deletion.

**A raw tree has no Xcode project.** The repo builds with Bazel, so `app/mini_client` has no `ios/Runner.xcodeproj` (the generated Dart is committed, ADR-0019). With the default `flutter drive` runner the script checks this in pre-flight (after the simulator checks, before any simulator exists) and fails once, with exit 2, naming the command to run (P-108, T-0062). It does not prepare the project itself, because that needs a scratch copy (no Bazel run since T-0086):
```sh
tool/e2e/prepare_pub_project.sh --app app/mini_client --out /tmp/mc-<task>-<role>-proj   # prints E2E_PROJECT=<dir>
tool/e2e_ios.sh --task T-XXXX --role reverify --project <that E2E_PROJECT dir>
```
`prepare_pub_project.sh` also sets `PRODUCT_BUNDLE_IDENTIFIER` to `com.emiliev.miniclient` (Q-004, the id Bazel builds) in every configuration, `com.emiliev.miniclient.RunnerTests` for the tests; `flutter create` alone would camel-case it (capital C, P-109). `tool/ide_sync --env dev` does the same for a checkout, and `e2e_ios.sh` reads the id from the project, so it follows. A custom `--runner-cmd` is not asked for an Xcode project.

Machine-readable lines on stdout: `SIMULATOR_NAME=`, `SIMULATOR_UDID=`, `SIMULATOR_CREATED_AT=` and `SIMULATOR_DELETED_AT=` (epoch seconds).

Exit codes: `0` all targets passed, `1` at least one target failed, `2` bad arguments or failed pre-flight (no simulator created), `3` simulator setup failed (or its deletion couldn't be confirmed), `4` evidence (log, screenshot or summary) couldn't be written, `130` / `143` interrupted by SIGINT / SIGTERM.

Timings on this Mac (iPhone 17 Pro, iOS 26.2): pre-flight about 1 s, boot about 16 s, first `flutter drive` of a project about 30 to 45 s (cold Xcode build), later runs about 15 s, teardown about 1 s. The first run after a Flutter SDK change also downloads the SDK's iOS artifacts and migrates the project, which took about 65 s on its own.

Build failures never pass ([T-0055](../documents/tasks/T-0055-e2e-false-pass.md), [F-0055](../documents/findings/F-0055-e2e-false-pass.md)). `flutter drive` exits 0 when the Xcode build fails but an older `build/ios/iphonesimulator/Runner.app` is left over from a previous target: it prints `Application failed to start on attempt: 1`, installs and runs that old app, and reports its tests as passed. Two independent defences:
1. **No stale app.** Before each target the script runs `simctl uninstall` for the app's bundle id (the Debug id from `xcodebuild -showBuildSettings -scheme Runner`, else the Xcode project file; a `$(VAR)` value is refused; `--bundle-id` overrides) and deletes the project's `build/ios/iphonesimulator` (Xcode's intermediates stay, so builds are still incremental). The delete is the one that matters: uninstalling alone is not enough, because `flutter drive` re-installs the leftover bundle. The delete happens **only for the default `flutter drive` runner**: never with `--keep-build`, nor when the runner command has `--use-application-binary` or `--no-build`, nor for a custom runner without `flutter drive` in its command. The log's first lines record what was really done (`uninstalled <id>` only if `simctl` succeeded).
2. **Build-failure markers.** A target whose runner output (everything after the `# --- runner output ---` line the script writes, so the echoed command is not scanned) contains one of these lines is FAIL, whatever the exit code, and the summary shows `FAIL (build failed: <marker>)`: `BUILD FAILED`, `Error (Xcode)`, `Failed to build iOS app`, `Could not build the application`, `Error: Compilation failed`, or a Dart compile error line (`<file>.dart:<line>:<col>: Error:`). `Application failed to start on attempt: N` is deliberately **not** a marker: a launch that timed out and then recovered prints it too. The list is `E2E_BUILD_FAIL_MARKERS` at the top of `e2e_ios.sh`; it is the only place to change it.

Notes:
- Parallel runs are safe as long as each uses its own project folder (own `build/`), which separate worktrees give you (F-0004 gotcha 8).
- To send SIGINT to a run started in the background from another script, enable job control (`set -m`) before starting it: otherwise bash starts background jobs with SIGINT ignored and nothing can trap it ([F-0005](../documents/findings/F-0005-bash-background-jobs-ignore-sigint.md)). SIGTERM always works.
- `kill -9` skips the trap and leaves the simulator behind: use `sim_cleanup.sh`.

## `sim_cleanup.sh`: delete orphaned fleet simulators

```sh
tool/sim_cleanup.sh --dry-run   # list what would be deleted
tool/sim_cleanup.sh             # shut down and delete every simulator named mc-*
```

Deletes only simulators whose name starts with `mc-`; every other simulator is left alone. `--device-set <dir>` works on a custom `simctl --set` device set instead of the default one (the test suite uses this). **It also deletes the simulator of an e2e run that is still in progress**, so only run it on the default set when no `e2e_ios.sh` is running. If the simulators can't be listed (`simctl` fails or returns bad JSON), it exits 3 instead of reporting "nothing to delete". Exit codes: `0` done, `1` a simulator couldn't be deleted, `2` bad arguments, `3` listing failed. Takes about 1 s plus 1 s per simulator.

## `test/e2e_ios_test.sh`: tests for both scripts

```sh
tool/test/e2e_ios_test.sh            # all tests, one per T-0012 acceptance criterion
tool/test/e2e_ios_test.sh AC5 AC7    # only tests whose name contains AC5 or AC7
E2E_TEST_KEEP=1 tool/test/e2e_ios_test.sh AC1   # keep the temp dir (fixtures, outputs, evidence)
```

The suite creates a throwaway Flutter app in a temp dir (`fvm flutter create`, a 2-screen app with keyed list items, an `integration_test` that takes 2 screenshots, a failing variant, and a screenshot driver), so nothing large is committed. It runs the scripts with `/bin/bash` 3.2 (override with `E2E_TEST_BASH`), prints `PASS` or `FAIL` per test and a summary, and exits non-zero if any test fails. On exit, even after a failure or Ctrl-C, it stops its background runs and deletes every simulator it created. The AC6 test works on a private device set, so it never deletes another agent's live `mc-` simulator.

| Test | Covers | Time |
|---|---|---|
| `test_T-0012-AC1_pass_run_collects_evidence` | passing run: exit 0, 2 PNGs at most 1200 px tall, summary shows PASS, log saved | about 50 s (includes the cold build) |
| `test_T-0012-AC2_failing_target_reports_fail` | failing run: exit 1, summary shows FAIL, failure log saved | about 50 s |
| `test_T-0012-AC3_no_simulator_left_after_pass_fail_sigint` | no `mc-T-0012-*` simulator after a pass, a fail and a SIGINT during `flutter drive`; runner processes are gone | about 100 s |
| `test_T-0012-AC4_parallel_runs_isolated` | engineer and verifier runs at the same time on two fixture copies: both pass, different simulators, overlapping lifetimes | about 70 s |
| `test_T-0012-AC5_bad_runtime_or_device_fails_fast` | bad `--runtime` and bad `--device`: exit 2 in under 10 s, message names the value, no simulator | about 1 s |
| `test_T-0012-AC6_cleanup_only_mc_simulators` | `sim_cleanup.sh` deletes booted and shut-down `mc-` simulators, keeps the control one; `--dry-run` deletes nothing | about 20 s |
| `test_T-0012-AC7_small_screenshot_not_upscaled` | images of 600 and 1200 px are copied byte for byte, 1800 px is shrunk to 1200; also end to end through a stub `--runner-cmd` | about 20 s |

T-0055 tests (build failures never pass):

| Test | Covers | Time |
|---|---|---|
| `test_T-0055-AC1_good_pass_runtime_fail_build_fail` | through the real script with a fake runner: good PASS, runtime failure plain FAIL, build error with exit 0 `FAIL (build failed)`, a build error as the only target FAIL | about 50 s |
| `test_T-0055-AC1_stale_build_dir_removed_only_for_flutter_drive_runner` | build dir deleted for the default runner; kept with `--keep-build`, `--no-build`, `--use-application-binary` and custom runners; the log note is true when the uninstall fails | about 1 s |
| `test_T-0055-AC1_keep_build_flag_through_the_script` | `--keep-build` keeps the dir, the default deletes it, through the script | about 50 s |
| `test_T-0055-AC1_bundle_id_resolution` | pbxproj fallback skips RunnerTests, a `$(VAR)` id is refused, `--bundle-id` wins | about 2 s |
| `test_T-0055-AC2_command_text_with_marker_is_not_a_failure` | a runner command that only mentions `BUILD FAILED` is PASS (sentinel) | about 25 s |
| `test_T-0055-AC2_every_marker_is_found_in_a_log` | every marker in `E2E_BUILD_FAIL_MARKERS` and a Dart compile error line is found in a log; a clean log, a bare `Error:` and a marker in the log header are not | about 1 s |
| `test_T-0055-AC2_fake_runner_printing_a_marker_with_exit_0_is_fail` | through the real script and a simulator, a fake runner that prints each marker and exits 0 gives `FAIL (build failed: ...)` and exit 1; a clean last target stays PASS | about 30 s |

Regression tests for the code-review findings, each named after the AC it protects:

| Test | Covers | Time |
|---|---|---|
| `test_T-0012-AC1_unwritable_screenshot_is_an_error_not_a_phantom` | a screenshot that can't be written (both the `cp` and `sips` paths) gives exit 4 and no summary entry | about 20 s |
| `test_T-0012-AC1_multiple_targets_get_unique_names` | 3 targets whose renamed logs and screenshots would collide all get unique names | about 20 s |
| `test_T-0012-AC3_teardown_survives_second_sigint_and_kills_orphans` | Ctrl-C (SIGINT to the process group), then a second one 1 s later during teardown: the simulator is still deleted; a re-parented, TERM-ignoring child of the runner is killed; the interrupted row links its log and keeps the screenshot already taken | about 30 s |
| `test_T-0012-AC4_default_evidence_dir_is_per_role_and_reset` | without `--evidence-dir`, engineer and verifier write to `<task>/engineer` and `<task>/verifier`; stale outputs are removed and other files kept; a dir of foreign PNGs is refused | about 30 s |
| `test_T-0012-AC5_fvm_checked_only_when_runner_uses_it` | without `fvm` on PATH, the default runner fails pre-flight but `--runner-cmd true` doesn't | about 1 s |
| `test_T-0012-AC6_cleanup_fails_loudly_when_listing_fails` | a failing or garbage `xcrun simctl list` (fake `xcrun` on PATH) gives exit 3, not "nothing to delete" | about 1 s |

T-0062 adds three tests (`test_T-0062-AC3_*`): any `[a-z0-9-]+` role names the simulator `mc-T-0062-<role>-<pid>` and it is deleted; a bad role is refused with exit 2 before any simulator exists; a raw tree fails with the `prepare_pub_project.sh` message while a prepared tree (and a custom runner) gets past it.

The whole suite takes about 7 to 8 minutes.

## `gen.sh`: generate, or check, the committed generated code

Generated code is committed and Bazel runs no code generator ([ADR-0019](../documents/adr/0019-committed-generated-code.md), [T-0086](../documents/tasks/T-0086-committed-generated-code.md), [F-0086](../documents/findings/F-0086-committed-generated-code.md)). `tool/gen.sh` is the one way to write it; `mcgen gen` calls it for the modules it writes.

```sh
tool/gen.sh <package dir>...             # e.g. feature/characters/characters_list
tool/gen.sh --all                         # every workspace member, in dependency order
tool/gen.sh --check --all                 # regenerate in a temp copy: exit 1 naming every STALE, MISSING or ORPHAN file
tool/gen.sh --check -v <package dir>      # ... and the first 40 lines of each stale diff
tool/gen.sh --jobs 4 --all                # packages at once (default: cores / 2)
tool/gen.sh --scaffold <package dir>      # stubs for BDD steps no file defines (was `bazel run //tool/bdd:scaffold`)
```

Per package, in dependency order over the whole workspace (`dependencies`, plus `dev_dependencies` that close no cycle; a chain through a package with nothing to generate keeps its order), a level of independent packages in parallel. One write run per checkout (`.dart_tool/mc_gen.lock`):

| Generator | Input | Output | How |
|---|---|---|---|
| gen-l10n | `l10n.gen.yaml`, `lib/src/l10n/*.arb` | `lib/src/l10n/<name>_l10n*.dart` | `flutter gen-l10n --no-format` with the file's options as flags, in an overlay |
| freezed, json_serializable, retrofit, go_router_builder | a `part '*.freezed.dart'` / `'*.g.dart'` in `lib/` or `test/` | `*.freezed.dart`, `*.g.dart` | stock build_runner, toolchain `tool/build_runner_overlay` |
| injectable | `@InjectableInit` in `lib/` | `lib/src/di/*.config.dart` | stock build_runner, toolchain `tool/build_runner_overlay/injectable` (its own analyzer pin, F-0028) |
| BDD | `test/feature/*.feature`, `test/feature/step/**`, `test/feature/util/*`, the step files of `mc_test_steps` | `test/feature/<stem>_test.dart`, `test/feature/bdd_test_main.dart` | `tool/gen/lib/src/bdd` (rules_dart patch 0003's generator, moved here) |

- **Overlays.** build_runner runs in `.dart_tool/mc_gen/<package>/<toolchain>/`: a copy of the package's Dart sources and a `package_config.json` that maps the package to the copy, the other packages to the root workspace's resolution and the generators to the toolchain's (the T-0080 technique). No `pub get` runs and nothing is fetched; `tool/gen.sh` runs `dart pub get --offline` in the root, the two toolchains and `tool/gen` only when one is not resolved. The compiled build script is cached in `.dart_tool/mc_gen_cache/`.
- **What counts as generated** (orphans, the BUILD globs, the format gate, `tool/loc`): `**/*.g.dart`, `**/*.freezed.dart`, `lib/src/di/*.config.dart`, `lib/src/l10n/*_l10n*.dart`, `test/feature/*_test.dart`, `test/feature/bdd_test_main.dart` (`MC_GENERATED_DART` in `tool/bazel/defs.bzl`, `generatedGlobs` in `tool/gen/lib/src/workspace.dart`).
- **`--check`** copies the root resolution and every member's pubspec, `l10n.gen.yaml`, `BUILD.bazel`, `lib/` and `test/` sources to a directory under the system temp dir, generates there and compares. It writes nothing in the checkout.
- **Never deletes a hand-written file.** A file that matches the patterns but that no generator produced is deleted (or reported `ORPHAN`) only if it is provably generated: it starts with `// GENERATED CODE - DO NOT MODIFY BY HAND`, a `part` directive names it, it has a sibling `.feature`, or it is gen-l10n's: `<stem>.dart` or `<stem>_<language>.dart` for a language of the package's ARB files (`<stem>` from `l10n.gen.yaml`), or a `<stem>_<language>.dart` of a removed ARB that still has gen-l10n's exact shape. Anything else is `UNOWNED`: both modes fail naming it and leave it alone; rename or move it. **The header marks a file as the tool's:** a file that starts with it and that no generator produces any more is deleted by the next write run, whoever wrote it. `--check` lists every file that run would delete.
- **Outputs outside the patterns fail.** A generator output the patterns do not place (an `@InjectableInit` outside `lib/src/di/` makes a `.config.dart` elsewhere) is an error naming it, never dropped.
- **The BDD setup is the BUILD file's:** the suite main calls `bddSetUpAll` of the `setup` of `mc_bdd_tests(...)` (any file under `test/feature/`; `void`, `Future<void>` or `FutureOr<void>`); no `setup`, no `setUpAll`. Without a BUILD file (a new module before `mcgen buildgen`), the one file under `test/feature/` that defines it.
- **The root resolution is refreshed** (`dart pub get --offline`, about 0.5 s) when the root `pubspec.yaml` or `pubspec.lock`, or any member's `pubspec.yaml`, is newer than `.dart_tool/package_config.json` (`mcgen wire` edits pubspecs, not the lock).
- **Deterministic:** two `--all` runs give the same bytes; the second writes nothing.
- A package directory that is not a workspace member yet (a module `mcgen gen` just wrote) is accepted; its first-party dependencies must be members.
- Exit codes: `0` done or nothing stale, `1` a generator failed or `--check` found a difference, `2` bad usage.
- Time on this Mac: `--all` about 90 s, one package about 10 to 20 s (each build_runner run starts a fresh analyzer).
- Tests: `cd tool/gen && fvm dart test` (`T-0086-AC1_*` and the BDD generator's own tests); `tool/checks/T-0065-AC5_gates.sh` runs them as a local gate. They run generators, so they are not in `tool/ci/ci.sh`. `tool/gen` is a standalone package like `tool/mcgen` (not a workspace member, not built by Bazel).

## `analyze.sh`: the analysis instead of `flutter analyze` (T-0097)
```
tool/analyze.sh                  # the targets your change since the merge base with origin/main can affect
tool/analyze.sh --all            # every target
tool/analyze.sh --stock          # fvm flutter analyze at the root, for comparison
tool/analyze.sh //pkg/...        # these target patterns
tool/analyze.sh --all -- ARGS    # ARGS go to Bazel
```
The Bazel analyzer (`build --config=analyze`: the analysis and format checks only, no kernels; plus the `manual` targets a selected `dart_analysis_test` checks, which that config would not reach), the same check as `flutter analyze` on every file a target lists (F-0100). One line per diagnostic (`path:line:col  severity  rule  message`), one per file `dart format` would change, a summary; exit 1 on any of them, infos included. Files in no target are not checked: `tool/checks/T-0097-S3_dart_files_in_targets.sh` keeps that list short and explained. Tests: `tool/test/analyze_test.sh` (stubs, no Bazel).

## `checks/lib/format_gate.sh`: the one `dart format` gate

```sh
tool/checks/lib/format_gate.sh          # check: exit 0 when nothing would change
tool/checks/lib/format_gate.sh --fix    # rewrite the gated directories
source tool/checks/lib/format_gate.sh && mc_format_gate   # from a gate script
```

New gate scripts call this instead of their own `dart format` line (the old per-task scripts are left as they were). It:
- runs `fvm dart pub get --offline` at the repo root when `.dart_tool/package_config.json` is missing. The formatter resolves `package:mc_analysis/analysis_options.yaml` through it, so in a fresh worktree a bare `dart format` formats with the wrong style and reports about 140 false changes (P-101);
- formats exactly `app/`, `feature/`, `utility/`, `spike/` and `tool/` (so `tool/loc` too) and nothing else. In the four package trees it passes every `.dart` file except the committed generator outputs (`MC_GENERATED_DART`, ADR-0019): those are the generators' bytes, and `tool/gen.sh --check` guards them. `third_party/` (vendored; `flow_builder` must stay byte-identical as patched, see `checks/T-0035-AC4_provenance.sh`) and `documents/` are never passed (P-111). Save evidence probes under `documents/` as `.dart.txt`.

It is the only tool that may format; never run `dart format .` by hand. `tool/checks/T-0062-AC2_format_gate.sh` proves it in a fresh worktree, with a negative control in `tool/loc` and one in `third_party/flow_builder`.

## TL merge gates
`tool/checks/tl_merge_gates.sh <log dir>` runs every merge gate of `CLAUDE.md` on the current tree and prints one line per gate (exit code and seconds); the per-gate logs go to the log directory. It runs them all even when one fails, and exits 0 only if every gate passed and the tree is clean afterwards:
- `rules_fork.sh check`, the root `pub get --offline`, `tool/gen.sh --check --all` (or `--check --since <ref>` with `MC_TL_GEN_SINCE=<ref>`);
- `test --lockfile_mode=error //...`, the lint build, `mc_arch_check`, the sim app build;
- the format gate, the provenance check, the pubspec-in-data check (`T-0091-AC3_library_pubspec_data.sh`), the no-generator guard (`T-0091-AC3_no_generator_in_build.sh`), the Dart-matches-Flutter check (`T-0093-AC3_dart_matches_flutter.sh`), the one-test-asset-tree check (`T-0095-AC1_one_test_asset_tree.sh`), `T-0065-AC5_gates.sh` (mcgen and `tool/gen` analyze and tests), the `tool/perf` and `tool/loc` tests;
- `mcgen wire --check`, `buildgen --check`, `check --all`, `spec lint --all`, `fixtures --check` and `gen --check` for every module.

The 20-run uncached flake check on new targets is not in it: the engineer runs it per task.


## `ci/ci.sh`: the delivery gates (local and GitHub Actions)

```sh
tool/ci/ci.sh            # all gates, stops at the first failure
tool/ci/ci.sh --list     # gate names
tool/ci/ci.sh --only 6   # one gate by number
tool/ci/ci.sh --affected # gates 2, 3, 10 and 11 narrow to what the change can affect (what CI runs on a branch or pull request)
```

[`.github/workflows/ci.yml`](../.github/workflows/ci.yml) runs this same script on a GitHub-hosted Apple Silicon macOS runner (`macos-26`) on push to `main` and `fleet/**`, on `pull_request` and on manual `workflow_dispatch`, with a per-ref concurrency group (a newer push cancels the older run) and a 120 minute timeout. No secrets. The gates mirror the TL merge gate of ADR-0015 (minus the flake check and review items) and print a per-gate time table (also in the job summary):

| # | Gate |
|---|---|
| 1 | `tool/rules_fork.sh check` |
| 2 | `bazel test --config=ci //...` (lockfile `error`, `--keep_going`) |
| 3 | `bazel build --config=ci --config=lint //...` (the checks plus everything `//...` builds; `--config=analyze` is the checks only, `tool/analyze.sh`, T-0097) |
| 4 | `bazel run //tool/mc_arch_check:bin` |
| 5 | the format gate (`checks/lib/format_gate.sh`) |
| 6 | `tool/mcgen`: `pub get` (also in `tool/gen` and `tool/loc`), `dart analyze --fatal-infos` (also of `tool/gen` and `tool/loc`, T-0097: standalone packages the Bazel analyzer never sees), `dart test --exclude-tags generators` (standalone package, not built by Bazel, F-0065; the generator tests are excluded, see below) |
| 7 | `bazel run //tool/l10n_check:bin` |
| 8 | `checks/T-0035-AC4_provenance.sh` (needs network) |
| 9 | `checks/T-0058-AC4_no_direct_overlays.sh` |
| 10 | `bazel build --config=ci --config=sim //app/mini_client:mini_client_ios` |
| 11 | the `app`-tagged tests, in their own `--config=app` invocation (a no-op while none exist) |
| 12 | `checks/T-0091-AC3_library_pubspec_data.sh`: every first-party `flutter_library` in a package with a `pubspec.yaml` lists **its own** `//<pkg>:pubspec.yaml` in `data`. rules_flutter's asset tool walks the pubspec graph through those files, and skips a library without one silently, together with every asset behind it ([F-0091](../documents/findings/F-0091-rules-migration-gotchas.md)). A `bazel query`, no generator. The verdict logic is `checks/lib/library_pubspec_data.py`; its tests are `tool/test/library_pubspec_data_test.sh` (another package's pubspec, none, no `data`, nothing checked) |
| 13 | `checks/T-0091-AC3_no_generator_in_build.sh`: the deliberate guard for [ADR-0019](../documents/adr/0019-committed-generated-code.md). It fails, naming the file or target, on three things: (1) any `l10n.yaml` in the tree (rules_flutter would run gen-l10n in Bazel and drop the committed copies; options live in `l10n.gen.yaml`; no exceptions); (2) any target of a generator rule kind in `//...`, which covers `flutter_gen_l10n` (the implicit `_gen_l10n`), `dart_build_runner_rule` and the build_runner support rules (read from the pinned rules' source); (3) any `FlutterGenL10n` or `DartBuildRunner*` action in `aquery --config=sim deps(//app/mini_client:mini_client_ios)`, which reuses gate 10's analysis. Verdicts are in `checks/lib/no_generator_in_build.py`; tests are in `tool/test/no_generator_in_build_test.sh`. `tool/gen.sh` also refuses a package with an `l10n.yaml` |
| 14 | `checks/T-0093-AC3_dart_matches_flutter.sh`: rules_dart's own Dart SDK (the host SDK of its repository-phase tools: the pub scanner) is the Dart inside the pinned Flutter SDK, on which every build action runs. MODULE.bazel pins the first by hand (`dart.toolchain(dart_version = ...)`), so a Flutter bump must move it too. The pin began as the macOS workaround of [F-0093](../documents/findings/F-0093-rules-bump-0-44-macos-tools.md); since rules_dart 0.45.0 the build no longer needs it (T-0098 experiment 4b, [F-0101](../documents/findings/F-0101-rules-bump-1-1-0.md)): every build action uses the Flutter SDK's Dart with or without it, and this gate is what keeps it. It resolves the host's `@dart_<host>` and `@flutter_<host>` through Bazel's repository mappings, fetches them (no build) and compares the Dart repository's `version`, the Flutter SDK's `dart-sdk/version` and the pin. Verdicts are in `checks/lib/dart_matches_flutter.py`; tests are in `tool/test/dart_matches_flutter_test.sh` |
| 15 | `checks/T-0095-AC1_one_test_asset_tree.sh`: the tests share one asset tree, `//:test_assets`, through rules_flutter's `flutter_test_assets` and the `--@rules_flutter//flutter:test_assets` line in `.bazelrc` (T-0095, U-0007; upstream #213, released in rules_flutter 0.51.0, a queue patch until T-0098). An aquery of `deps(tests(//...))` must hold exactly 1 `FlutterAssets`, owned by `//:test_assets`, once the rules' own shared shader bundle (`@rules_flutter//flutter/private:tester_shaders`, every test's implicit dependency since rules_flutter 1.0.0) is set aside; that one must occur at most once. The negative control (the flag reset to its default on the command line) must give one per `flutter_test`. Two aqueries; about 3 s on a warm server |
| 16 | the selector's unit tests (`tool/perf/tests`: `test_t0081_ac5`, the selector part of `test_t0094_ac1`) and `tool/test/ci_infra_test.sh` (affected mode with stubs, `gen.sh --check` cleanup, the merge gates' preflight, the lint configs' callers), and `tool/test/analyze_test.sh`, `tool/test/dart_files_in_targets_test.sh` and `tool/test/options_files_test.sh` (T-0097: `tool/analyze.sh` and gate 17's verdict with stubs; no package-level `analysis_options.yaml` says what the root one does not, `tool/checks/T-0097-S3_options_files.sh`). No Bazel, 3 s. |
| 17 | `tool/checks/T-0097-S3_dart_files_in_targets.sh` (T-0097): every tracked `.dart` file is a source or entry point of a target the analysis reaches, or is in `tool/checks/T-0097-S3_dart_files_allowlist.txt` with a reason; a stale or over-broad entry fails. Queries only. |

**Affected mode (T-0081).** On pushes to `fleet/**` and on pull requests the workflow sets `MC_CI_AFFECTED=1` (from the event and the ref; `main` pushes and `workflow_dispatch` leave it unset, so `main` runs every gate whole) and checks out the full history (`fetch-depth: '0'`, about 60 MB of packs; the operands are strings because the number 0 is falsy in an expression) so that `origin/main` and the merge base exist. `tool/ci/affected_tests.sh` (logic in `tool/perf/affected.py`) answers for the files changed since the merge base with `origin/main` (`MC_CI_BASE` changes the base), Bazel's floor, never less than a warm `//...` would re-run, `manual` targets left out:

| Gate | Branch or pull request | Name in the table |
|---|---|---|
| 2 tests | the tests of the changed files' reverse closure, as a `--target_pattern_file` | `bazel test (affected: N targets)` |
| 3 lint | every rule target of that closure (`--kind all`), `--config=lint` | `bazel build lint (affected: N targets)` |
| 10 simulator app build | skipped when no changed file is in `deps(//app/mini_client:mini_client_ios)` (`--kind app`; an asset or font the app bundles is in it) | `sim app build (skipped: app closure unchanged)` |
| 11 app-tagged tests | the app-tagged tests among gate 2's selection | `app-tagged tests (affected: N targets)` |

Every one of them runs `//...` (or its full scope) when the selector says the build graph may have changed (`MODULE.bazel`, `.bazelrc`, `*.bzl`, lock files, a file outside every package, **and the CI mechanism itself**: `tool/bazelw`, `tool/ci/`, `tool/checks/`, `tool/rules_fork.sh`, `.github/`, `tool/perf/affected.py`), and when the merge base is missing: then the log says so, `::warning::` marks the run and the job summary gets a warning line (a green run cannot hide a dead mode). A deleted file, the old side of a rename, a new file and a changed BUILD file select their whole package. Nothing selected is a pass that says so ("nothing to run (PASS)"). The other gates are unchanged. Gate 16 runs the selector's unit tests and `tool/test/ci_infra_test.sh` (3 s). Locally, `tool/ci/ci.sh --affected` (or `MC_CI_AFFECTED=1`) runs exactly that for your branch against your `origin/main`. Controls: `tool/checks/T-0081-AC5_affected_selection.sh` and `tool/checks/T-0081-AC5_gates_3_10_11.sh` (private clone, seeded changes; `--skip-runs` leaves out the rows that run Bazel builds). Finding: [F-0099](../documents/findings/F-0099-affected-selection-gotchas.md).

**Disk (T-0081, 2026-12-10 disk-full).** `.bazelrc` caps the shared disk cache (`--experimental_disk_cache_gc_max_size=30G`, `--experimental_disk_cache_gc_max_age=7d`; Bazel collects it when a server has been idle for 5 minutes). `tool/checks/tl_merge_gates.sh` exits 2 at once when the temporary volume has less than 20 GB free (`MC_TL_MIN_FREE_GB`), and ends with a `RESULT:` line naming the failed gates. `tool/gen.sh --check` removes its temporary directory on exit, SIGINT and SIGTERM.

Environment switches (all optional): `MC_CI_AFFECTED`, `MC_CI_BASE`, `MC_BAZEL_STARTUP` (e.g. `--output_base=/tmp/x`), `MC_CI_CACHE_DIR` (own disk and repository caches, for a cold and measurable run), `MC_CI_LOG_DIR`, `MC_BAZELISK`, `MC_DART`.

**What CI does not run (T-0092).** CI runs no code generator ([ADR-0019](../documents/adr/0019-committed-generated-code.md)). Five `tool/mcgen` tests (the `T-0080-AC1` ones in `analyze_sc_test.dart`, `analyze_st_test.dart` and `analyze_fw_test.dart` that run `mcgen gen` with the analysis on and lint switched off) run the stock generators through `tool/build_runner_overlay`, which needs freezed, json_serializable and the rest in the pub cache; a clean runner has none, so the overlay's `pub get --offline` fails. They carry the `generators` tag (`tool/mcgen/dart_test.yaml`, `generatorsTag` in `test/support/analyze_support.dart`) and gate 6 excludes it. They run in the local gate `tool/checks/T-0065-AC5_gates.sh`, which fails if one is skipped (it reruns the tag with `--run-skipped` and needs at least 5 run, none skipped). `tool/checks/T-0092-AC1_generators_tag.sh` proves the split with an empty pub cache: the untagged suite passes, every tagged test fails. A new test that reaches the overlay must carry the tag. `tool/gen`'s tests are out of CI for the same reason. Gate durations of the first green run are in `documents/tasks/T-0092-ci-green-again.md`; the figures in F-0068 predate T-0080 and are stale.

Portability to a clean machine: `tool/bazelw` falls back to a `bazelisk` on PATH when the Homebrew one is missing; the format gate runs `$MC_DART` (the runner has Flutter 3.47.7 cloned from the `.fvmrc` version, no FVM) and does an online `pub get`. Without `MC_DART`, `ci.sh` uses `fvm dart` when `fvm` exists, else `dart` on PATH.

Caches: `~/.cache/mc-bazel/repo` (3.5 GB, one entry per lockfile) and `disk` (1.3 GB, one per commit, saved on pushes only) are kept with `actions/cache`. On failure the workflow uploads `ci-logs/` (the per-gate logs plus the `test.log` of each failing test target). Durations and cache sizes: [F-0068](../documents/findings/F-0068-ci-github-actions.md).

## `rules_fork.sh`: patch queue for the rules forks

Develops fixes and shims for `ai_rules_dart` / `ai_rules_flutter` in a local clone and exports them as numbered patches in `third_party/rules_patches/<repo>/` ([T-0024](../documents/tasks/T-0024-rules-patch-queue.md), plan 03 KD2). Conventions and the full workflow: [third_party/rules_patches/README.md](../third_party/rules_patches/README.md).

```sh
tool/rules_fork.sh checkout ai_rules_dart   # clone pin, apply queue, write .bazelrc.user (absolute --override_module)
tool/rules_fork.sh export ai_rules_dart     # fork commits (pin..HEAD) -> NNNN-slug.patch; refuses binary hunks
tool/rules_fork.sh status
```

**Pins and module directories** ([T-0090](../documents/tasks/T-0090-rules-fork-new-layout.md), plan 06):
- **The pin is read from either override form.**
  - `git_override(commit, remote, strip_prefix?)`: `strip_prefix` is the module's subdirectory, for example `rules_dart` in the `SimpleSoftwareOrg/ai_rules_dart` monorepo (formerly `Mivr/ai_rules_dart`).
  - `archive_override(urls, integrity, strip_prefix)`, with exactly one comment inside the block: `# rules_fork: remote=<git url> commit=<40-hex sha> subdir=<module dir>`.
- **`check` ties that comment to the archive.** The url's release tag (`…/releases/download/<tag>/…`) must resolve to `commit`.
- **With a subdirectory, the fork dir is the whole repository.**
  - `.bazelrc.user` points at `<fork>/<subdir>`.
  - Patches stay relative to the module directory, because Bazel applies them after `strip_prefix`. `check` and `checkout` re-root them with `git am --directory`.
  - `export` writes them with `format-patch --relative` and refuses fork commits that touch files outside the subdirectory. That includes a move into it, and the check handles any file name.
- **`status`** adds a `form:` line for an archive pin or a subdirectory.
- The format, the empty-queue behaviour and how to move a pin: [third_party/rules_patches/README.md](../third_party/rules_patches/README.md) ("To move the pin").

Tests, all local with real Bazel and no network:
- `tool/test/rules_fork_test.sh` (T-0024, fake upstream);
- `tool/test/rules_fork_monorepo_test.sh` (T-0090, fake monorepo in both forms; a pin cache moved between remotes; a stale archive comment; renames; non-ASCII and spaced paths).

**`check` must run before merging any queue change.**
- `tool/rules_fork.sh check [<repo>]` replays every queued patch on the pinned commit with `git am` (strict, no fuzz) and exits non-zero naming the first bad patch. Bazel's own patcher is lenient and can silently drop a stale hunk (F-0022), so a green build proves nothing about the queue.
- It uses the fork dir or a pin cache (`~/.cache/mc-bazel/pins`, `MC_PIN_CACHE`), and fetches the pin from the remote `MODULE.bazel` names now (a cache cloned from an older remote is repointed) only when neither has it.
- With an empty queue it never fetches, and says what it could verify offline.
- The TL wires it into the verify gate.

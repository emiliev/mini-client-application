# T-0093: Update the rules to the latest releases (plan 06, step M5)

| Field | Value |
|---|---|
| Status | READY: handed off for TL review, a narrow Verifier and the CI run (2026-12-09) |
| Owner | crew: Engineer (Opus, the T-0091 engineer) |
| Verification | ADR-0015 **exception (rules)**: `/code-review`, one fix round, a narrow Verifier, the TL merge gates and a green CI run on the pushed branch |
| Branch | `fleet/T-0093-rules-bump-latest` |
| Created | 2026-12-09 |
| Depends on | T-0091 (merged) |
| Related | plan 06 (§1 re-pointing, §5 M5), ADR-0020, F-0091, T-0091's gates and check scripts, P-144 |

## PO request (2026-12-09)
"Pick up bazel rules update and then focus entirely on bazel test profiling." And, on 2026-12-05: "Update rules to latest. Then continue with profiling."

## Target
The newest releases when the task starts. On 2026-12-09 they are **`rules_dart-v0.44.0`** and **`rules_flutter-v0.49.0`**; we are on `rules_dart-v0.38.0` and `rules_flutter-v0.42.0`. Fix the target in the first commit (tags, commits, archive hashes) and do not chase newer tags mid-task.

## Scope
- **In:**
  1. Read every commit between our pins and the target; extend plan 06's delta table with the breaking and the relevant ones. **Pay special attention to anything about tests:** kernel compilation for tests, module sharing between targets and configurations, test linking, test runners, `flutter_test` and `dart_test` attributes, outline or summary invalidation, test sharding, and anything that changes which tests re-run after an edit. T-0094 (test speed) starts from that list.
  2. Move the pins (`archive_override` with the `# rules_fork:` comment), regenerate the lock, apply whatever the delta needs (BUILD macros, `buildgen` templates and bricks, `.bazelrc` preset), regenerate every module, keep the patch queue empty unless something forces a patch (say why).
  3. ADR-0019 holds: no generator in the build (gate 13 must stay meaningful: update its list of generator rule kinds and mnemonics from the new rules' source).
  4. Docs: ADR-0020's target line, plan 06, F-0091 additions or a new finding for new gotchas, the upstream index (re-test U-0001's repro against the target; check whether the asset-loss and l10n opt-out candidates still hold).
- **Gates, as T-0091's (a) to (g):**
  - the TL merge gates (`tool/checks/tl_merge_gates.sh`) and the whole `tool/ci/ci.sh` locally (13 gates);
  - (a) the test-target set and every JUnit case equal `origin/main`'s (read every testlogs directory);
  - (b) every golden passes with no golden file changed;
  - (c) the app's asset and font manifests equal stock `fvm flutter build bundle`'s, and `app_config.json` per environment matches;
  - (d) `tool/gen.sh --check --all` passes; no generator in `aquery`;
  - (e) every `mcgen` check;
  - (f) e2e on a task-owned simulator `mc-T-0093-engineer` (created and deleted by the task), and the app boots;
  - (g) a green CI run on the pushed branch (the TL pushes).
- **Counts for T-0094, no timings:** actions per mnemonic for `test //...` and for the app build, before and after; the number of `DartKernel`-family actions per test target and per configuration.
- **Out:** timings and memory; optimisation of the tests (T-0094).

## Acceptance criteria
- **T-0093-AC1:** the target is recorded; the delta table covers every breaking commit up to it, with the test-related changes listed separately.
- **T-0093-AC2:** the build needs no `.bazelrc.user`; `rules_fork.sh check` and `status` pass on the new pins.
- **T-0093-AC3:** gates (a) to (e), evidence in `documents/evidence/T-0093/`.
- **T-0093-AC4:** gate (f): the e2e log, `simctl list` before and after.
- **T-0093-AC5:** gate (g): the CI run id and result.
- **T-0093-AC6:** the docs of scope item 4 and the before/after action counts.

## Log
- 2026-12-09: Created and dispatched (TL).
- 2026-12-09 (Engineer): branched from `origin/main` `8da1b00d`, which is the "before". **Target fixed:**

  | Module | Release tag | Commit | Archive (`archive_override`) |
  |---|---|---|---|
  | `ai_rules_dart` | `rules_dart-v0.44.0` | `5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f` | `rules_dart-v0.44.0.tar.gz`, `sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=`, `strip_prefix = "rules_dart-0.44.0"` |
  | `ai_rules_flutter` | `rules_flutter-v0.49.0` | `234c191a826d3967808f4d3dad2a745d0ca479a6` | `rules_flutter-v0.49.0.tar.gz`, `sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30=`, `strip_prefix = "rules_flutter-0.49.0"` |

  - **Pairing:** `rules_dart/` at `rules_flutter-v0.49.0` is identical to `rules_dart-v0.44.0` (0 diff lines), and rules_flutter's floor is `ai_rules_dart` 0.44.0. Upstream `main` is the flutter tag. This is the pair upstream tests.
  - **Delta from our pins** (`54e90085` / `9330ed6e`): 126 commits under `rules_dart/` and 67 under `rules_flutter/` (no merges); 2 marked breaking, both in rules_dart.
  - **New in the release notes:** the rules_flutter release ships prebuilt tools for `macos-arm64` at Flutter 3.47.7, our SDK; T-0091's pins had none for macOS.
- 2026-12-09 (Engineer):
  - **Before:** collected on a clone of `8da1b00d`: 500 targets, 5,593 JUnit cases from every testlogs directory, the bundles for dev, e2e and perf, action counts, the kernel anatomy.
  - **Pins moved;** the lock didn't change (archive overrides are not recorded in it).
  - **First failure: every pub fetch failed** in the pub archive scanner, with exit 137. The cause: Dart 3.14.2's `dartaotruntime` on macOS arm64 is SIGKILLed by the rules' ELF AOT snapshots, and 3.14.2 is rules_dart's new default SDK. The prebuilt macOS scanner is used whatever the SDK.
  - **Fix: two settings**, `dart.toolchain(dart_version = "3.13.5")` and `--repo_env=RULES_DART_TOOLS=source` (F-0093, U-0006). After that, `test //...` passed 500 of 500 with no change to any BUILD file, template or test.
  - Gate 13's lists re-derived from the target's source: unchanged.
  - **Upstream re-tests:** U-0001 is still open at v0.44.0, and both candidates still hold at v0.49.0.
  - **Gates:** all TL merge gates pass, and the local `ci.sh` passes 13/13. e2e passes 24/24; the Bazel-built app boots on `mc-T-0093-engineer` (created and deleted by the task).

## Outcome
- **Changes:**
  - `MODULE.bazel`: the pins, plus the 3.13.5 SDK request.
  - `.bazelrc`: `RULES_DART_TOOLS=source`, the preset comment, a `DartKernelBig` cap in `budget16`.
  - `tool/checks/lib/no_generator_in_build.py`: comment only.
  - The patch-queue README.
  - The U-0001 repro ported (`repro/run_v044.sh`).
  - Docs: plan 06 §2.1 (rows 26 to 33) and §2.2 (T1 to T12); F-0093; draft U-0006; the upstream index; ADR-0020.
  - **No BUILD file, macro, `buildgen` template, brick, test or generated file changed.** The queue stays empty.

| AC | Evidence (`documents/evidence/T-0093/`) |
|---|---|
| T-0093-AC1 | Log above (`target.txt`, `releases.txt`); plan 06 §2.1 (every commit read: `delta.txt`, `bodies.txt`, `test-paths.txt`; both breaking commits are row 28) and the separate test list §2.2 |
| T-0093-AC2 | `T-0093-AC2_rules_fork.txt`: `check` and `status` pass on the new pins with an empty queue. With a clone of the monorepo, the commit and subdir are present and each URL's tag is its commit. No `.bazelrc.user` |
| T-0093-AC3 (a) | `T-0093-AC3_gates_a_c_compare.txt`: 500 test targets and 5,593 JUnit cases (every testlogs directory: 343 + 157) IDENTICAL to `8da1b00d`'s; 0 not ok |
| T-0093-AC3 (b) | `T-0093-AC3_gate_b_goldens.txt`: 0 golden or PNG files changed outside `documents/`; 18 golden targets pass |
| T-0093-AC3 (c) | `T-0093-AC3_gates_a_c_compare.txt`, `stock/`: for dev, e2e and perf, the decoded `AssetManifest` (77 keys) and the `FontManifest` are IDENTICAL to stock `fvm flutter build bundle`'s and to `8da1b00d`'s; `app_config.json` and the 87 bundled files are identical |
| T-0093-AC3 (d) | `gates/gen_check_all.log` (`tool/gen.sh --check --all` passes); `T-0093-AC3_gate_d_no_generator.md` (gate 13: no `l10n.yaml`, no generator target or action); `T-0093-AC3_gate13_derivation.txt` (the lists re-derived at the target) |
| T-0093-AC3 (e) | `gates/`: `mcgen_gates`, `wire`, `buildgen`, `checkall`, `lintall`, `fixtures`, `gencheck`, `pubspec_data` and `no_generator` exit 0; `ci-local/` 13/13 |
| T-0093-AC4 | `e2e/e2e-summary.md` (24/24 PASS on a private `mc-T-0093-engineer-<pid>`, deleted); `boot/boot.txt` and `boot/boot-dev.png` (the `--config=sim` app on `mc-T-0093-engineer` runs after 12 s and shows home with Inter and `env=dev`; deleted); `e2e/simctl-diff.txt` (IDENTICAL) |
| T-0093-AC5 | Pending: the TL pushes the branch for the CI run |
| T-0093-AC6 | ADR-0020's target line; plan 06 §2.1 and §2.2; F-0093; U-0006; the upstream index (U-0001 still open at v0.44.0, `upstream/u0001_run_v044.txt`; both candidates still hold, `upstream/candidates_at_target.txt`); `T-0093-AC6_action_counts.md` (before and after) |

- **Action counts** (aquery, configured graph; `T-0093-AC6_action_counts.md`):
  - `test //...`: 11,804 → 12,238. The change is +421 `DartOutlineStable` (new); `DartKernel` 934 → 937, `DartKernelLink` 504 → 506.
  - The app build: 1,657 → 1,971. That is +302 `DartOutlineStable`; `DartKernel` 315 → 317.
  - The same 71 first-party libraries compile in both test configurations, before and after.
- **For T-0094:** plan 06 §2.2 is the list of test-related changes, with their knobs. The per-action kernel list is `after/kernel-actions.part-*` (mnemonic, configuration, label).
- **Pending items for the TL:**
  - (1) Drop the two macOS settings when a release ships Mach-O snapshots (F-0093 says how to check).
  - (2) U-0006 to file with the others once Q-013 allows.
  - (3) `rules_dart-v0.44.0`'s `dart/dev.bazelrc` and closed outlines are T-0094's to try (plan 06 §2.2 T5 and T10).

# T-0093: Update the rules to the latest releases (plan 06, step M5)

| Field | Value |
|---|---|
| Status | In Progress |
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

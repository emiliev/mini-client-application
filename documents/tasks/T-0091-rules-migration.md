# T-0091: Move the rules pins to the latest releases (plan 06, steps M2 and M3)

| Field | Value |
|---|---|
| Status | In Progress (started 2026-12-04, before wave 5 by TL decision) |
| Owner | crew: Engineer (Opus, the T-0088 and T-0090 engineer) |
| Verification | ADR-0015 **exception (rules)**: `/code-review`, one fix round, a narrow Verifier (Opus), then the TL merge gates and a green CI run on the pushed branch |
| Branch | `fleet/T-0091-rules-migration` |
| Created | 2026-12-04 |
| Depends on | T-0090 (M1), T-0087 wave 5, T-0086 |
| Related | [plan 06](../plan/06-rules-migration.md) (delta, patch fate, spike, gates), [ADR-0020](../adr/0020-rules-monorepo-release-pins.md), ADR-0019 with Amendment 1, [Q-015](../open-questions.md#q-015), F-0082, F-0084, F-0089, P-134, P-136 |

## PO decision (2026-12-04)
"Complete wave 5, then bump rules to latest available version. Then stop and start working on the profiling."

## Target
**The latest releases when the task starts.** On 2026-12-04 they are `rules_dart-v0.38.0` and `rules_flutter-v0.42.0` (plan 06 was written against 0.36.0 and 0.41.0; its §1 says how to re-point). Upstream releases several times a day: fix the target at the start of the task, record the two tags and the commit in the task Log, and do not chase newer tags mid-task. Read the breaking commits between plan 06's target (`e82c860a`) and the new one first, and add them to the delta table.

## Scope
- **In (one branch, one revertable merge; plan 06 §5 M2):**
  1. `MODULE.bazel`: the two overrides in the form ADR-0020 chooses; `pub.project(lock = "//:pubspec.lock")`; no `cycle_breaks`; `use_repo` for the material fonts; queue patch `0004` out (upstream fixed the staging it fixed; store the patch in U-0003's folder with a neutral author line). Regenerate the lockfile.
  2. `.bazelrc`: the new consumer preset; the dead codegen worker caps out of `budget16`.
  3. Fonts and assets through pubspecs and `data` / `pubspec_srcs`: `mc_ds_theme`, `mc_fixtures_media`, both apps and `spike/hello`; the `:fonts` filegroup on the new MaterialIcons label; the Bazel-selected `app_config.json` (plan 06 delta row 5 and risk R3: prove it, or use a documented fallback).
  4. The `mc_config` runfiles path; any other test the package-directory change breaks.
  5. `tool/bazel/defs.bzl`, `mcgen buildgen` templates and the bricks to the new shape; regenerate, and `--check` **every** module (exemplars and the generated ones from T-0087's waves).
  6. No code generator may come back into the build: no `l10n.yaml`, no `dart_build_runner` target (ADR-0019). Prove it with `aquery`.
  7. Docs in the same branch (plan 06 §5.2 and M3): ADR-0020 → Accepted with the final target; ADR-0008 and plan 03's pin and queue parts marked superseded; `third_party/rules_patches/README.md`; U-0001 to U-0003 and the U-D drafts marked against the new version (re-test U-0001's repro; say fixed or still open); a finding with the migration gotchas.
- **Gates (plan 06 §5 M2, a to g), all required:**
  - the TL merge gates (`tool/checks/tl_merge_gates.sh`);
  - (a) the test-target set and every JUnit case name equal `origin/main`'s: no test lost, skipped or weakened;
  - (b) every golden passes with **no golden file changed**;
  - (c) the app's `AssetManifest` and `FontManifest` decode to the same entries as on `origin/main`, and `assets/app_config.json` per environment matches;
  - (d) `tool/gen.sh --check --all` passes and `aquery` shows no generator action;
  - (e) `mcgen` `gen --check`, `wire --check`, `buildgen --check`, `check --all`, `fixtures --check`;
  - (f) the iOS e2e suite on a task-owned simulator (`mc-T-0091-engineer`, created and deleted by the task), and the app boots from a `--config=sim` build;
  - (g) a green CI run on the pushed branch (the TL pushes it; ask when ready).
  - Byte identity of kernels and apps is **not** an oracle across this move: the kernel compiler changes.
- **Counts for campaign 2, no timings:** actions per mnemonic for B1 to B4 before and after, and the lockfile size.
- **Out:** timings and memory (campaign 2, T-0089, measures them after the merge, with F-0089's growth points as the "before"); new modules; the next upstream release after the target (plan 06 M5).

## Acceptance criteria
- **T-0091-AC1:** the target tags and commit are recorded; the delta table covers every breaking commit up to the target.
- **T-0091-AC2:** the build needs no `.bazelrc.user`; `rules_fork.sh check` and `status` pass on the new pins with an empty queue.
- **T-0091-AC3:** gates (a) to (e), with the evidence for each in `documents/evidence/T-0091/`; checks named `T-0091-AC3_*`.
- **T-0091-AC4:** gate (f): the e2e log and screenshots, `simctl list` before and after.
- **T-0091-AC5:** gate (g): the CI run id and result.
- **T-0091-AC6:** the docs of scope item 7, the finding, and the before/after action counts.

## Log
- 2026-12-04: Created (TL) on the PO's decision. It starts after wave 5 and T-0090.
- 2026-12-04 (Engineer): **target fixed** (TL: start now, before wave 5; do not chase newer tags).

  | Module | Release tag | Commit | Archive (`archive_override`) |
  |---|---|---|---|
  | `ai_rules_dart` | `rules_dart-v0.38.0` | `54e90085534562902d88a02af0ce07f019740198` | `rules_dart-v0.38.0.tar.gz`, `sha256-iIKjXYV51ZRqojJjNp2s8zlZZiXtVo/e2j0OAkpccig=`, `strip_prefix = "rules_dart-0.38.0"` |
  | `ai_rules_flutter` | `rules_flutter-v0.42.0` | `9330ed6eb02f9671da6d0de656fd20d92e2eb858` | `rules_flutter-v0.42.0.tar.gz`, `sha256-ccKLAvcuIqIkRV2CZHkNFS+HRTg7Czw/3RP3DEnXoiE=`, `strip_prefix = "rules_flutter-0.42.0"` |

  - Both are in `Mivr/ai_rules_dart` (subdirectories `rules_dart/` and `rules_flutter/`).
  - `rules_flutter-v0.42.0` is an ancestor of `rules_dart-v0.38.0`. The only `rules_flutter/` change between the two is `5a078233`, which is Android-only.
  - `rules_flutter-v0.42.0` declares an `ai_rules_dart` floor of 0.37.0. Upstream `main` (`ec6bcf42`) raises it to 0.38.0, so this pair is what upstream CI builds.
  - From plan 06's target `e82c860a` to this one: 13 commits, **0 breaking**. They are the kernel library-digest work, which folds plan 06 M5 in, and a worker that keeps a big module (`8212b12d`).
  - Branched from `origin/main` `cb301529`, which is the "before" for gates (a) and (c) and for the action counts.

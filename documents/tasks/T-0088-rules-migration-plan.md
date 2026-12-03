# T-0088: Plan the migration to the new `ai_rules_dart` / `ai_rules_flutter` versions

| Field | Value |
|---|---|
| Status | Done (merged 2026-12-03 `df0acacb`; documents only) |
| Owner | crew: Engineer (Opus, worktree); planning and a feasibility spike only |
| Verification | TL review of the plan; no merge gates beyond docs, because nothing in the build changes |
| Branch | `fleet/T-0088-rules-migration-plan` |
| Created | 2026-12-03 |
| Depends on | nothing; it must take ADR-0019 (T-0086) and patch `0004` (T-0084) into account |
| Related | ADR-0008 (pins and the patch queue); plan 03 KD1, KD2; `third_party/rules_patches/README.md` ("To move the pin"); F-0082, F-0084; U-0001 to U-0003, U-D-*; [Q-015](../open-questions.md#q-015) |

## PO request (2026-12-03)
"There's a new version of the flutter & dart rules. I want you to plan the migration to it." Plan only: nothing is migrated in this task.

## What the TL found on 2026-12-03
- Our pins: `ai_rules_dart` v0.28.3 (`e7163aab`) and `ai_rules_flutter` v0.30.2 (`876e263d`), Bazel 9.3.0, Flutter 3.47.7.
- On GitHub (`Mivr/ai_rules_dart`, `Mivr/ai_rules_flutter`) the newest **tags** are still v0.28.3 and v0.30.2. Neither module is in the Bazel Central Registry.
- `ai_rules_dart`'s default branch is at `dc5f2892`, ahead of v0.28.3 and untagged. `ai_rules_flutter`'s default branch is at our pin.
- Both repositories have a branch `claude/rules-dart-bump-release-zxq0l8`, which looks like a release in preparation.
- So the "new version" is either that upcoming release or the untagged `main`. **Q-015 asks the PO which one.** Until answered, plan against both: the release branch if it carries a version number, otherwise `main`.

## Scope
- **In:**
  1. **Establish the target.** Clone both upstream repositories into your scratch area (read-only use). Identify the candidate versions (tags, `main`, the bump branch, `MODULE.bazel` version fields, changelogs or release notes). State exactly which commits the plan targets.
  2. **Read the delta** from our pins to the target, for both repositories:
     - breaking changes in rule and macro APIs, attributes, providers, toolchains, module extensions and flags that our BUILD files, macros, `buildgen` templates, `.bazelrc` and `tool/` scripts use;
     - new minimum versions (Bazel, Flutter and Dart SDK, Xcode, rules_apple and rules_swift);
     - changes to analysis, staging, kernel compilation, codegen, tests and the iOS app rule;
     - anything that fixes or changes what F-0082 and F-0084 found (codegen inputs, worker pools, per-file staging, the `--batch` crash, exec-config tools). In particular: does upstream now stage external packages differently, and does patch `0004` still apply or become unnecessary?
  3. **Patch queue fate.** For each of `0001` to `0004`: applies cleanly, needs a rebase (what conflicts), obsolete, or dropped by ADR-0019 (`0001` to `0003` leave the queue in T-0086). Try it for real: `tool/rules_fork.sh` against the candidate pin in your worktree, without committing a pin change.
  4. **Feasibility spike** (in your worktree only, never committed to the build): move the pins, see how far `bazel build //...` and `bazel test //...` get, and list every failure with its cause and fix. Counts and errors only; no timings.
  5. **The plan,** `documents/plan/06-rules-migration.md`:
     - the target versions and why;
     - the ordered steps, each with its gate (the oracles: byte identity where expected, the test count, the lint result) and its rollback;
     - the order relative to T-0086 (committed generated code) and the mass generation waves, with a recommendation and the reason;
     - the effort per step, the risks ranked, and what to measure before and after (which campaign-2 cells);
     - which upstream drafts to re-test against the new version, and which become obsolete;
     - the task breakdown the TL can dispatch (ids left as `T-next`).
  6. **An ADR draft** for the pin move (`documents/adr/` draft, Status: Proposed), if the plan recommends it.
- **Out:** changing `MODULE.bazel`, the lockfile, the queue or any BUILD file on your branch. Only documents are committed.

## Acceptance criteria
- **T-0088-AC1:** the target commits are named, with the evidence for what "the new version" is.
- **T-0088-AC2:** a delta table: each breaking or relevant change, where it hits our tree (file or macro), and the fix.
- **T-0088-AC3:** the patch-queue table, with the real `rules_fork.sh` result per patch against the candidate.
- **T-0088-AC4:** the spike result: how far the build and tests get on the new pins, every failure listed with cause and fix. The spike changes are not committed; the tree builds unchanged afterwards.
- **T-0088-AC5:** `documents/plan/06-rules-migration.md` with steps, gates, rollback, order, effort, risks and the task breakdown; the ADR draft if recommended.

## Log
- 2026-12-03: Created and dispatched (TL).
- 2026-12-03 (Engineer):
  - Cloned both upstreams read-only, without credentials. **Found the new version:** `Mivr/ai_rules_dart` became a monorepo on 2026-11-23, and both modules are released there on prefixed tag lines. The newest releases are `rules_dart-v0.36.0` and `rules_flutter-v0.41.0`, both from commit `e82c860a`. The bump branches are stale (2026-11-16).
  - Merged `origin/main` `b3eca6eb`, which brings queue patch `0004` (TL message).
  - Patch replay: none of `0001` to `0004` applies on the target. `0004` is obsolete through upstream `529a3827`.
  - Spike on the pre-T-0086 tree:
    - 3 module fixes, 2 throwaway package edits and a throwaway iOS app;
    - 83 of 123 top-level targets build, and 41 of 42 tests pass;
    - the simulator `.ipa` builds;
    - the tree was then restored and checked (4 patches strict on the old pin; `build //...` 653 targets).
  - Wrote plan 06 and the ADR-0020 draft.

## Outcome
- **Status:** Done (planning task; nothing in the build changed). `git diff origin/main -- . ':!documents'` is empty, and there is no `.bazelrc.user`.
- **Deliverables:**
  - [plan 06](../plan/06-rules-migration.md);
  - [ADR-0020 (Proposed)](../adr/0020-rules-monorepo-release-pins.md), the next free number, which the TL may renumber;
  - evidence in [`documents/evidence/T-0088/`](../evidence/T-0088/).

| AC | Where | Evidence |
|---|---|---|
| T-0088-AC1 target named, with evidence | plan 06 §1 | `evidence/T-0088/target.txt` (tags with dates and commits, `release.json`, monorepo import commits, pairing check, both bump branches) |
| T-0088-AC2 delta table | plan 06 §2 (22 rows) | `evidence/T-0088/upstream-breaking-commits.txt` (the 34 breaking commit bodies) |
| T-0088-AC3 patch-queue table with real `rules_fork.sh` results | plan 06 §3 | `evidence/T-0088/patch-queue-replay.txt` (`rules_fork.sh check` as is; per-patch `git am` strict and `-3` on the target and the control on the old pin) |
| T-0088-AC4 spike result; tree builds unchanged afterwards | plan 06 §4 | `evidence/T-0088/spike-logs.txt` (errors and counts per step, two `aquery` summaries, the restore check), `evidence/T-0088/spike-changes.diff` |
| T-0088-AC5 plan and ADR draft | plan 06 §5 to §10; ADR-0020 | — |

- **Tests:** none added or changed (documents-only task); no test was deleted, skipped or weakened.
- **For the TL:**
  - **D1 is urgent for T-0086.** Upstream generates l10n in Bazel for any workspace member with an `l10n.yaml`, and drops the committed copies from `srcs`, with no opt-out (plan 06 §5.1).
  - Q-015 can probably be answered from the evidence. "The new version" is `rules_dart-v0.36.0` / `rules_flutter-v0.41.0`, so the PO only needs to confirm.
  - Pending items:
    - `--config=profile` fails on `main` with the `%workspace%` profile paths (2 errors, not a rules change);
    - `buildgen` could drop `language_version` and `package_name` after the migration.

## Merge (TL)
- 2026-12-03: the branch (`0706193a`) changes only `documents/`; the build files, lockfile and patch queue equal `origin/main`. Merged `--no-ff` as `df0acacb`. No personal paths in the plan, the ADR draft or the evidence.
- **TL review of the plan: accepted as the working plan.**
  - The target is `rules_dart-v0.36.0` and `rules_flutter-v0.41.0`. This corrects the TL's own Q-015 reading, which missed the prefixed tags.
  - **D1 is decided** as ADR-0019 Amendment 1: no `l10n.yaml` beside committed l10n output. T-0086 was told while in flight.
  - **D2** (pin form, ADR-0020) stays Proposed until the PO approves executing the migration.
  - The recommended order (T-0086, then the migration, then the T-0087 waves, then campaign 2 on the new rules) changes the order the PO gave, so it goes to the PO as a question.
- Follow-ups are filed as P-136.

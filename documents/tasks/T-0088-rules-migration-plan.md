# T-0088: Plan the migration to the new `ai_rules_dart` / `ai_rules_flutter` versions

| Field | Value |
|---|---|
| Status | In Progress |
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

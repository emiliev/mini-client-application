# ADR-0019: Generated code is committed; Bazel runs no code generators

- **Status:** Accepted (PO decision; implemented by T-0086, merged 2026-12-03 `429ee4f0`; the open design points are settled in T-0086's Outcome and Merge sections)
- **Date:** 2026-12-03
- **Deciders:** Product Owner (decision), Tech Lead (design)
- **Related:** T-0086; supersedes the codegen part of [ADR-0008](0008-bazel-with-ai-rules.md) (codegen shims as Bazel actions) and the "generated code is excluded" part of [ADR-0009](0009-exemplar-first-generation-and-loc.md)'s LOC metric; F-0082 (H1, H2, H4, H5); T-0027, T-0028, T-0029 (the shims this retires); T-0042 (`tool/ide_sync`); T-0080 (the analyze overlay)

## Context
Until now every code generator ran as a Bazel action: freezed, json_serializable, retrofit, injectable (shards plus aggregate), go_router_builder, gen-l10n and the BDD test generator. Three queue patches (`0001` to `0003`) add the shims the rules lack. Generated files never entered the repository.

The PO decided on 2026-12-03, in their words: "let's drop the code generation on CI and move build_runner generation into the project and commit it. I know it is pointless but I'd like to increase the code base and this is one of the ways."

Two facts from the first profiling campaign (F-0082) bear on this:
- Code generation is the largest single cost in the build: 20 to 62 % of spawn time in a clean build, 8 to 10 GiB of resident workers, and the cause of the over-rebuilding on body edits (H1, H4, H5).
- The generated code is about 35k lines today, about as much as the hand-written `source` LOC.

## Options considered
### Option A: keep codegen in Bazel (status quo)
- Pros: one source of truth; a stale generated file cannot exist; the rules' codegen path stays under test, which was part of the experiment.
- Cons: the cost above; three patches to carry across every rules upgrade.

### Option B: commit the generated code; Bazel compiles it as ordinary sources
- Pros: the code base grows by the generated lines (the PO's goal); the build loses its most expensive action family; patches `0001` to `0003` leave the queue, which makes the rules migration simpler; the IDE sees generated files without `tool/ide_sync`.
- Cons: generated files can go stale against their inputs; diffs and merges get noisier; the experiment no longer exercises the rules' codegen path, so F-0082's codegen findings become upstream-only material.

## Decision
**Option B.** Generated code is produced by a repository tool, committed, and built by Bazel as plain Dart sources. No Bazel action runs a code generator, in CI or locally.

- **Scope:** every generator: freezed, json_serializable, retrofit, injectable, go_router_builder, gen-l10n and the BDD test generator.
- **One way to generate:** a single entry point (`tool/gen.sh` or equivalent) runs the stock generators with the pinned SDK and writes the outputs next to their inputs. `mcgen gen` calls the same entry point for the modules it renders.
- **Staleness guard:** a `--check` mode regenerates and fails on any difference. It is a **TL merge gate and an engineer gate, not a CI gate**, because the PO wants no code generation in CI.
- **LOC:** committed generated code counts toward the code base size. `tool/loc` keeps reporting it as its own class, so hand-written and generated lines stay distinguishable.
- **Correctness of the switch:** the committed files must be byte-identical to what the Bazel codegen actions produced on the same tree, and the app and test outputs must be byte-identical before and after (the O4 oracle).

## Consequences
- **Positive:**
  - a larger code base;
  - a faster and lighter build;
  - a smaller patch queue;
  - generated code visible in review and in the IDE.
- **Negative / trade-offs:**
  - A generated file can be stale between a source edit and the next `--check`. The merge gate is the only guard.
  - Every feature change now carries generated diffs.
  - The rules' codegen path is no longer measured in this repository. U-0001 and U-0002 stay as upstream drafts with the evidence we have.
- **Open design points for T-0086:**
  - whether lint and format gates skip generated files or hold them to the same rules;
  - how `buildgen` and the BUILD macros name generated sources;
  - what replaces `tool/ide_sync`;
  - whether the T-0080 analyze overlay is still needed once `gen` writes real outputs.
- **Follow-ups:**
  - T-0086 implements this.
  - T-0083 (codegen inputs) and T-0085 (codegen worker memory) are closed as superseded for our build.
  - Profiling campaign 2 re-baselines after the switch.

## Amendment 1 (TL, 2026-12-03): no `l10n.yaml` beside committed l10n output
- **Why:** the rules release we plan to migrate to (`rules_flutter-v0.41.0`, plan 06 delta row 3) runs gen-l10n inside Bazel for any workspace member that has an `l10n.yaml`, drops committed copies of the outputs from `srcs`, and offers no opt-out. Keeping the file would put a generator back into the build.
- **Decision:** a package with committed gen-l10n output keeps no `l10n.yaml`. The generation tool passes the options as flags and reads them from a source the rules do not recognise (T-0086 chooses the form). The `mcgen` bricks emit no `l10n.yaml`.
- **Cost accepted:** a bare `fvm flutter gen-l10n` in a package no longer works without flags; the README points to the generation tool.
- This settles decision D1 of plan 06.

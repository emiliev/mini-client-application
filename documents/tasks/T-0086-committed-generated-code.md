# T-0086: Commit generated code; remove every code generator from the Bazel build (ADR-0019)

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015 **exception (build rules and codegen)**: `/code-review`, one fix round, a narrow Verifier (byte identity, staleness guard), then the TL merge gates |
| Branch | `fleet/T-0086-committed-generated-code` |
| Created | 2026-12-03 |
| Depends on | T-0084 (queue patch `0004`; merged or about to be) |
| Related | [ADR-0019](../adr/0019-committed-generated-code.md); F-0082; T-0027, T-0028, T-0029 (shims and patches `0001` to `0003`); T-0042 (`tool/ide_sync`); T-0074 (`buildgen`); T-0080 (analyze overlay); `tool/build_runner_overlay/` |

## PO decision (2026-12-03)
"Let's drop the code generation on CI and move build_runner generation into the project and commit it. I know it is pointless but I'd like to increase the code base and this is one of the ways." This task comes first; mass package generation and profiling campaign 2 follow it.

## Goal
After this task no Bazel action runs a code generator. Every generated file is committed next to its inputs and built as an ordinary source. The app and the tests behave exactly as before.

## Scope
- **In:**
  1. **One generation entry point**, `tool/gen.sh` (or a Dart or Python tool behind it): `tool/gen.sh <package dir>…`, `--all`, `--check`.
     - It runs the stock generators with the pinned SDK (FVM locally): freezed, json_serializable, retrofit, injectable, go_router_builder, gen-l10n and the BDD test generator.
     - It writes outputs next to their inputs, formatted the way the Bazel actions emitted them.
     - It is deterministic: two runs give identical bytes.
     - `--check` regenerates into a temporary location and fails naming every stale, missing or orphaned generated file.
     - Reuse what exists: `tool/build_runner_overlay/`, the T-0080 analyze overlay in `tool/mcgen/lib/src/analyze/`, `tool/bdd`, and the reference scripts from T-0027 and T-0028. Measure the time for `--all` and for one package, and make it parallel if `--all` is slow.
  2. **Commit the generated files for all 69 packages.** They must be **byte-identical to what the Bazel codegen actions produce on `origin/main`**. Compare file by file, and explain every difference before accepting it.
  3. **Switch the build.**
     - The BUILD macros and `buildgen` list generated files as sources; every codegen target, `_stage` library and shim dependency goes.
     - Remove queue patches `0001` to `0003` and their `MODULE.bazel` lines; keep `0004`. `tool/rules_fork.sh check` must pass. Renumber only if the tooling requires it.
     - Keep the upstream drafts `U-D-retrofit`, `U-D-injectable` and `U-D-bdd`: mark them "no longer in our queue (ADR-0019)", and store each patch file inside its draft folder.
     - `mcgen`: `gen` writes generated outputs through the same entry point; the archetype emitters, `wire` and `buildgen` templates match the new BUILD shape; every `--check` still passes for the 11 modules.
     - Retire `tool/ide_sync`, or reduce it to what is still needed. Update the README "Developing" section.
  4. **Lint, format and analysis policy for generated files.** Decide and document it: generated files are excluded from the format gate and from lint, or held to them. Follow what `mc_analysis` already excludes. `mc_arch_check`, `tool/loc` (a "generated, committed" class) and the provenance check must still give sensible results.
  5. **Gates.**
     - `tool/gen.sh --check` joins the TL merge gates and the engineer DoD (propose the `protocol.md` and `CLAUDE.md` wording in the task file; the TL edits those).
     - It does **not** join `tool/ci/ci.sh`: the PO wants no code generation in CI. Remove from CI whatever only existed for codegen.
  6. **Prove the switch (KD-1).**
     - **Byte identity:** first-party outputs of B1 (`build --config=sim //app/mini_client:mini_client_ios`), B2 (device `App.framework`), B3 (`test //...`) and B4 (lint) against `origin/main`. Use `tool/perf/staging_ab.py` or `oracles.py`. Explain any difference.
     - **Tests:** `test --lockfile_mode=error //...` passes with the same test count as before, and name any target that disappears and why.
     - **No generator left:** `aquery` shows no `DartCodegen`, `DartAggregateCodegen`, `DartSqlCodegen`, l10n or BDD generator mnemonic.
     - **Staleness guard works:** edit a freezed model, an ARB file, a route, an injectable constructor, a retrofit API and a `.feature` file without regenerating; `--check` fails naming each stale file; after `tool/gen.sh` it passes.
     - **Counts, before and after** (no timings; the Mac may be on battery): actions per mnemonic for B1 to B4, and the committed generated LOC per generator.
- **Out:** timings and memory (profiling campaign 2 measures them after this lands), new packages (T-0087), the rules migration (T-0088; it only plans).

## Acceptance criteria
- **T-0086-AC1:** `tool/gen.sh` exists with `--all` and `--check`; it is deterministic; unit or script tests named `T-0086-AC1_*` cover a stale file, a missing file and an orphan.
- **T-0086-AC2:** the generated files are committed for every package and are byte-identical to the Bazel codegen outputs on `origin/main`, with the comparison log in the evidence.
- **T-0086-AC3:** no generator mnemonic remains in the action graph; patches `0001` to `0003` are out of the queue; `rules_fork.sh check` passes; the build needs no `.bazelrc.user`.
- **T-0086-AC4:** byte identity of first-party outputs for B1 to B4 against `origin/main`; the same tests pass.
- **T-0086-AC5:** `mcgen`: `gen --check` for all 11 modules, `wire --check`, `buildgen --check`, `check --all` and `spec lint --all` pass; a throwaway probe module generates, builds and tests under the new shape.
- **T-0086-AC6:** the staleness check catches each of the six seeded edits.
- **T-0086-AC7:** the gates pass (tests, lint, arch, sim build, format, `T-0065-AC5_gates.sh`, `tool/perf` unit tests, `tool/ci/ci.sh` locally); the before/after action counts and generated LOC are in a finding `F-0086-*.md`; the README, `tool/README.md` and the three upstream drafts are updated.

## Log
- 2026-12-03: Created and dispatched (TL) on the PO's decision (ADR-0019).

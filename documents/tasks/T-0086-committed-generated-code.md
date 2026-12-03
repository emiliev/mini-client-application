# T-0086: Commit generated code; remove every code generator from the Bazel build (ADR-0019)

| Field | Value |
|---|---|
| Status | Done (merged 2026-12-03 `429ee4f0`; Verifier FAIL on one defect, fixed and reproduced by the TL) |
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
- 2026-12-03 (Engineer, Opus): branch from `origin/main` `39f22329`, fast-forwarded to `b3eca6eb` when T-0084 merged (queue patch `0004`); every baseline is `b3eca6eb`.
  - `tool/gen.sh` (Dart package `tool/gen`): stock build_runner in an overlay per package (main and injectable toolchains), `flutter gen-l10n` with flags, the BDD generator moved from patch 0003. 188 of 189 outputs byte-identical to the Bazel actions on the first run; the exception is `paged_state.freezed.dart` (F-0086 §3).
  - TL decision mid-task (from T-0088): no `l10n.yaml` in a package; the gen-l10n options moved to `l10n.gen.yaml` (12 packages, 7 bricks).
  - Committed the 189 files with the Bazel bytes (`988fcfda`); switched the build layer by layer (utility, spike, features through `mcgen buildgen`, wiring, app), `test //...` green with every test a cache hit; removed patches `0001` to `0003`; reduced `tool/ide_sync`; proved B1 to B4 (F-0086 §2); then took `tool/gen.sh`'s own `paged_state.freezed.dart` (`b1edff25`).
  - mcgen: `gen` runs `tool/gen.sh`; buildgen, the wiring emitter and the skeleton bricks emit the new shape; manifests regenerated; 420 mcgen tests, every `--check`, the LD probe.
  - tool/loc counts committed generated code as its own class; the format gate skips it.
- 2026-12-03 (Engineer, review round from TL `/code-review` of `origin/main...4602d902`):
  1. `tool/gen.sh` deletes, or reports as `ORPHAN`, only a provably generated file (the generated header, a `part` directive naming it, a sibling `.feature`, the package's `l10n.gen.yaml`); anything else matching a pattern is `UNOWNED`: write mode refuses and `--check` fails, naming it, and neither deletes it. Tests `T-0086-AC1_unowned: ...` (a hand-written `test/feature` test, an l10n look-alike, a `.g.dart` no part names) and `T-0086-AC1_provably_generated`.
  2. The suite main's setup is the BUILD file's `mc_bdd_tests(setup = ...)` (copied into `--check`'s tree): any path under `test/feature/`, `void`, `Future<void>` or `FutureOr<void>`; without a BUILD file, the one file under `test/feature/` defining it. buildgen accepts the same signatures. Tests `T-0086-AC1_setup_declared`, `_setup_found`, `_setup_none`, `_setup_mismatch`, `_setup_check`.
  3. `mcgen gen` runs `tool/gen.sh` for every non-ejected module of the call, clean or not. Test `T-0086-AC1_codegen_rerun` (`tool/mcgen/test/codegen_test.dart`; fails on the old `cli.dart`).
  4. The root resolution is refreshed (`dart pub get --offline`, about 0.5 s) when the root `pubspec.yaml`/`pubspec.lock` or any member `pubspec.yaml` is newer than it, and then marked fresh (pub leaves an unchanged file untouched). `--all` stays at about 86 s. Test `T-0086-AC1_stale_root_config`.
  5. A generator output the patterns reject is a `GenError` naming it. Test `T-0086-AC1_rejected_output` (`tool/gen/test/rejected_output_test.dart`, the real injectable toolchain, `@InjectableInit` in `lib/src/app/`).
  6. `mc_bdd_tests` fails unless `name == "bdd_test"`, every feature is directly under `test/feature/` and `setup` is under `test/feature/`; the `main_dir` logic is gone.
  7. `tool/checks/T-0065-AC5_gates.sh` resolves, analyses and tests `tool/gen` (local only, not CI), and reports a `MODULE.bazel.lock` that changed with the patch queue as expected (PASS with a note) rather than drift.
  8. The nested links in `U-D-retrofit` and `U-D-bdd` are repaired.
  9. The SC, SR, FW, DB, ST and IX probe scripts got the same `tool/gen.sh` and `--check` steps as LD; all seven probes run (`documents/evidence/T-0086/probes/`, script `scripts/run_probes.sh`).
- 2026-12-03 (Engineer, Verifier round on `75ee6307`, report `documents/evidence/T-0086/verifier/verification-report.md`, merged as `de1336a7`):
  - **D1 (the FAIL).** gen-l10n owns only what it writes: `<stem>.dart` and `<stem>_<language>.dart` for the languages of the package's ARB files (`l10nOwnership`, `tool/gen/lib/src/workspace.dart`); a `<stem>_<language>.dart` of a removed ARB is still an orphan when it has gen-l10n's exact shape. Everything else there is `UNOWNED`, never deleted. Tests `T-0086-AC1_unowned_l10n_ownership`, `_unowned_l10n_verifier_repro` (the Verifier's case: `store_home_l10n_ext.dart`, `--check` and write mode, one package and `--all`), `_unowned_l10n_orphan`, `_unowned_l10n_lookalike` (`tool/gen/test/verifier_round_test.dart`); on the real tree `scripts/d1_repro.sh` → `T-0086-AC1_d1_repro.log` (4 runs: exit 1, `UNOWNED`, file kept).
  - **D3.** Levels are computed over the whole workspace (`dependencies`, plus `dev_dependencies` that close no cycle, in a fixed order; this closes the filed dev-dependency nit), then filtered to the packages with work. Tests `T-0086-AC1_levels_chain`, `_levels_dev`.
  - **D2.** `--check` lists every file the advised regeneration deletes; `tool/README.md` says the header marks a file as the tool's. Test `T-0086-AC1_check_names_deletions`.
  - **Lock.** Write runs take `.dart_tool/mc_gen.lock` (a dead owner's lock is taken over); a small change. Test `T-0086-AC1_lock_dead_owner`.
  - **D4.** F-0086 §2 records the Verifier's handoff-commit numbers.
  - The new tests do not compile against the old `tool/gen` (new API: `l10nOwnership`, `devDeps`, `levels(all, work)`); `T-0086-AC1_unowned_l10n_verifier_repro` asserts the behaviour the Verifier reproduced as broken.
  - Gates: `tool/gen` 44 tests, `tool/gen.sh --check --all` ok, `T-0065-AC5_gates.sh` PASS, the seven probes and `test --lockfile_mode=error //...` re-run (evidence below).

## Outcome

Done; handed off for `/code-review` and the narrow Verifier (ADR-0015 exception: build rules and codegen).

### AC → evidence

| AC | Evidence (all at the handoff commit; files under `documents/evidence/T-0086/`) |
|---|---|
| T-0086-AC1 | `tool/gen.sh`, `tool/gen/` (`bin/gen.dart`, `lib/src/{gen,workspace,build_runner,l10n}.dart`, `lib/src/bdd/`). Tests in `tool/gen/test/gen_test.dart`: `T-0086-AC1_stale`, `T-0086-AC1_missing`, `T-0086-AC1_orphan` (the comparison), `T-0086-AC1_deterministic` (generate; a second run writes nothing; `--check` passes), `T-0086-AC1_stale_missing_orphan` (end to end through `runGen --check`: one of each named, nothing written, a regeneration fixes all three), `T-0086-AC1_stale_input` (an edited `.feature`). `cd tool/gen && fvm dart test`: 36 pass (review round: `T-0086-AC1_unowned` ×3, `_provably_generated`, `_setup_*` ×5, `_stale_root_config`, `_rejected_output`; `tool/mcgen/test/codegen_test.dart` `T-0086-AC1_codegen_rerun`). On the repo the second `--all` wrote 0 files; `T-0086-AC1_check_all.log` (`GEN_CHECK ok packages=78`) |
| T-0086-AC2 | `T-0086-AC2_committed_vs_bazel.txt` (189 EQUAL: the files committed in `988fcfda` against the Bazel outputs of `b3eca6eb`, collected by `scripts/collect_ref.py`, compared by `scripts/cmp_ref.py`); `T-0086-AC2_gen_sh_vs_bazel.txt` (`tool/gen.sh --all`: 188 EQUAL, 1 DIFFER); `T-0086-AC2_paged_state_bazel_vs_gen.diff.txt` and F-0086 §3 explain the one difference; `bazel-codegen-outputs-base.txt` lists every codegen output of the base graph |
| T-0086-AC3 | `T-0086-AC7_action_counts.md`: "Generator mnemonics left after: none" for B1 to B4. `MODULE.bazel` queues only `0004`; `tool/rules_fork.sh check` passes (`T-0086-AC7_ci_local.md`, gate 1). No `.bazelrc.user`; `test --lockfile_mode=error //...` passes |
| T-0086-AC4 | `T-0086-AC4_o4_B1-B4.json` and `.txt` (16,850 compared, 31 differ, 0 only after; every base-only file classified by `scripts/o4_explain.py`), `T-0086-AC4_manifest_{base,after}.json.gz`, `T-0086-AC4_runs.txt`; F-0086 §2 explains the 31. Tests 247/247 before and after, same targets |
| T-0086-AC5 | `T-0086-AC5_mcgen_checks.txt` (script `scripts/ac5_checks.sh`): `gen --check` for the 11 modules, `wire --check`, `buildgen --check`, `check --all`, `spec lint --all` all exit 0. `T-0086-AC5_ld_probe.md`: the throwaway `zz_ld_probe` generates, passes `tool/gen.sh --check`, lints and passes its four test targets under Bazel. `cd tool/mcgen && fvm dart test`: 420 pass |
| T-0086-AC6 | `T-0086-AC6_seeded_edits.log` (script `scripts/ac6_seeded.sh`): the six edits make `--check --all` fail naming 7 stale files, each edit's output among them; after `tool/gen.sh` on the two packages it passes; the tree is restored |
| T-0086-AC7 | `T-0086-AC7_gates.md`; finding [F-0086](../findings/F-0086-committed-generated-code.md) (counts and LOC); README "Developing", `tool/README.md`, `tool/loc/README.md`, the three upstream drafts. tool/loc tests `T-0086-AC7 committed generated files pass --strict, listed`, `T-0086-AC7 a fallback listing some files counts each file once`, `T-0086-AC7 l10n.gen.yaml configures the l10n rule as l10n.yaml did` |

### Design decisions (ADR-0019's open points)
1. **Lint and format.** Generated files are held to neither. `mc_analysis` already excludes them from analysis (the BDD suite mains carry `ignore_for_file: type=lint`), and the format gate skips `MC_GENERATED_DART` in the package trees; `tool/gen.sh --check` guards them instead. rules_dart's own format check has no per-file opt-out, and gen-l10n output and the suite mains are not formatter-stable (they are the Bazel bytes), so the 12 libraries with gen-l10n output and every `bdd_test` are tagged `no-dart-format`. Their hand-written files stay under the repo format gate.
2. **Naming in BUILD files.** Generated sources are not named: a library is `glob(["lib/**/*.dart"])`, which picks up the committed parts and libraries. `MC_GENERATED_DART` (`//tool/bazel:defs.bzl`) stays as the one list of generated paths, used only where a glob must leave them out (the R4/R15 purity and architecture lists). A hand region that named a codegen target now names the file (`trivia_quiz`'s `_engine`).
3. **`tool/ide_sync`.** Reduced to what `flutter run` still needs: the config asset (`--env`), the Xcode scaffolding and `pub get`; `--clean` removes them. `--watch`, `--link` and package arguments are gone and exit 2 pointing at `tool/gen.sh`. `tool/e2e/prepare_pub_project.sh` no longer runs Bazel.
4. **The T-0080 analyze overlay is kept.** It analyses rendered code before it is written, works for `--out` and for modules that are not workspace members, and needs no generator for injectable and gen-l10n. It now treats every committed generated file as generated. Its replacement is proposed below.
5. **gen-l10n configuration** is `l10n.gen.yaml` per package (TL decision), passed as flags with `--no-format --no-synthetic-package`. A bare `fvm flutter gen-l10n` needs the flags (README "Developing").
6. **The BDD suite main** keeps the retired rule's header naming `@@//<pkg>:bdd_test_main` (byte identity); one `tool/gen.sh --all` can drop it later.

### BUILD shape for new modules (T-0087)
- No codegen rule: `dart_codegen`, `injectable_package`, `flutter_gen_l10n`, `bdd_*` and `_stage*` are gone (their loads no longer exist).
- The library: `flutter_library(name = <pkg>, srcs = glob(["lib/**/*.dart"]), ...)`; with gen-l10n output, `tags = ["no-dart-format"]`. Deps are what the hand-written files import plus the runtimes generated code uses without an import in the source (`get_it` with injectable, `json_annotation` with a DTO, `flutter_localizations` and `intl` with gen-l10n). `mcgen buildgen` writes exactly this for features and generated wiring groups; the two skeleton bricks match it.
- BDD: `mc_bdd_tests(name = "bdd_test", features = glob(["test/feature/*.feature"]), steps = glob(["test/feature/step/**/*.dart", "test/feature/util/*.dart"]), setup = "test/feature/util/<x>_env.dart", ...)`; it fails at load time if a feature has no committed `<stem>_test.dart`.
- gen-l10n options in `l10n.gen.yaml` (never `l10n.yaml`), and an `arbs` filegroup for `//tool/l10n_check`.
- Order: `mcgen gen` (it runs `tool/gen.sh`), `mcgen wire`, `mcgen buildgen`, then `tool/gen.sh <dir>` again (wire's flow scope can change the injectable config); commit the generated files with the module.

### Test integrity
- No Bazel test target was removed: 247 before and after.
- Removed non-test targets: `//tool/bdd:scaffold` (now `tool/gen.sh --scaffold`); `spike/bdd_sample/test/negative` (two `manual` negative `bdd_feature_test` targets; missing and shadowed steps are covered by `tool/gen/test/gen_test.dart` "a missing step fails generation, naming it" and the moved `bdd_generator_test.dart`); `spike/di_sample`'s two `manual` negative `injectable_config` targets (they tested the retired shim); every `_stage*` and codegen target.
- Tests changed because the rule they encoded changed (ADR-0019); each now asserts the new rule:
  - `tool/mcgen/test/buildgen_test.dart` "comments above a statement ... are prose": the planted comment moved from `_stage` (gone) to `_PURE_SRCS`.
  - `tool/mcgen/test/route_spec_test.dart` T-0079-AC2 and `section_detail_review_test.dart` T-0072-AC3: assert the glob and no `dart_codegen` instead of the `_ROUTES` / `_FREEZED` entries.
  - `tool/loc/test/loc_test.dart`: four T-0015-AC2 tests (generated files now counted; the generated root adds only uncommitted files) and the T-0015-AC5 git ls-files test (asserts the committed list instead of D7 failures); the two D7 tests ("committed generated files fail", "a fallback listing only some files still fails the rest") became `T-0086-AC7` tests of the new rule.
- Moved, not changed: `bdd_generator_test.dart` (15 tests) from patch 0003 to `tool/gen/test/`.
- No `// ignore:` added (the moved generator's eight `implementation_imports` ignores were dropped; `tool/gen` enables no lint that needs them). No golden updated.
- Historical per-task check scripts that drove the retired Bazel codegen or `tool/ide_sync`'s sync are left as they were and no longer run: T-0014-AC7, T-0025-AC4, T-0027-AC1 to AC4, T-0028-AC1 to AC4, T-0029-AC1 to AC5, T-0032-AC6 (4 scripts), T-0041-AC7 (4), T-0042-AC1 to AC5 and the AC5 script tests, T-0046-AC7 (4), T-0048-AC7 (4), T-0056-AC8 (5), T-0063-AC7 (5), T-0064-AC7 (5). All seven archetype probes (LD, SC, SR, FW, DB, ST, IX) were updated and pass (review round); the wire and group probes were not re-run.
- `T-0065-AC5_gates.sh` passes; since the review round it also gates `tool/gen` and reports a `MODULE.bazel.lock` that changed together with the patch queue as expected (removing patches `0001` to `0003` drops the generator pub deps of rules_dart's `dart/ext`). `pubspec.lock` is unchanged.

### Proposed wording (the TL edits these)
- `CLAUDE.md`, Verification, merge-gate sentence: "... runs the merge gates on the merge result: build, `test --lockfile_mode=error //...`, lint, `mc_arch_check`, `rules_fork.sh check`, the format gate, **`tool/gen.sh --check --all`**, and a 20-run uncached flake check on new targets." Under Toolchain: "Generated code is committed (ADR-0019). After changing a generator input (a freezed/json/retrofit/injectable/go_router source, an ARB, a `.feature`, a step file name) run `tool/gen.sh <package dir>` and commit the result; never edit a generated file by hand. CI does not run it."
- `documents/fleet/protocol.md`, Definition of Done, after the `tool/verify.sh` item: "- [ ] `tool/gen.sh --check --all` passes (ADR-0019: no stale, missing or orphaned generated file). It is a TL merge gate and an engineer gate, not a CI gate." In the sequence diagram's merge-gate list, add `gen --check`.

### Follow-ups (for `pending-work.md`)
- Replace the T-0080 analyze overlay by "`tool/gen.sh` on the rendered modules, then `dart analyze` in place" once modules are workspace members when `mcgen gen` runs.
- Retire or rewrite the historical codegen check scripts listed above; add a `tool/gen.sh` step to the wire and group probes.
- `third_party/rules_patches/README.md` still describes stacking on `dart/ext/pubspec.lock`; nothing in the queue touches it now.

## Merge (TL)
- 2026-12-03: `/code-review` (medium) on `origin/main...4602d902` found 5 important issues, all in `tool/gen`:
  - it deleted hand-written files whose names match the generated patterns;
  - the BDD setup was guessed instead of read from the BUILD file;
  - `mcgen gen` skipped codegen after an earlier failure;
  - a stale root `package_config`;
  - generator outputs outside the patterns were dropped silently.

  One fix round (`75ee6307`) fixed these plus four smaller items; all seven archetype probes were re-run.
- **Narrow Verifier: FAIL** (`de1336a7`, `documents/evidence/T-0086/verifier/verification-report.md`) on one defect, D1: a hand-written `lib/src/l10n/<stem>_*.dart` was still treated as generated and deleted in write mode.
  - Everything else passed with the Verifier's own builds:
    - no generator is left in B1, B3 or B4;
    - 188 of 189 committed files are byte-identical to main's Bazel outputs, and `paged_state.freezed.dart` is semantically equivalent;
    - with that file swapped back, 20,097 first-party files were compared and no kernel, app binary or test result differs;
    - all staleness edits were caught;
    - 247/247 pass uncached with the same target set;
    - `ci.sh` runs no generator.
- The fix (`4748bf6f`):
  - gen-l10n owns only `<stem>.dart` and `<stem>_<language>.dart` for the package's ARB languages;
  - ordering is computed over the whole workspace, including dev dependencies (D3);
  - `--check` names what a regeneration deletes (D2);
  - write runs take a lock.
- **Re-verification by the TL instead of a second Verifier run** (recorded as a deviation; the defect was narrow): on the merge candidate, a hand-written `feature/store/store_home/lib/src/l10n/store_home_l10n_ext.dart` gives `UNOWNED` and exit 1 in `--check` and in write mode, and the file stays on disk. A second `tool/gen.sh --all` writes nothing.
- Integrity checks passed:
  - the queue holds only `0004`;
  - `pubspec.lock` is unchanged, and `MODULE.bazel.lock` changed with the queue, as expected;
  - no `l10n.yaml` is left (19 `l10n.gen.yaml`);
  - `ci.sh` runs no generator;
  - no Bazel test target was removed; the three `tool/loc` tests that asserted "committed generated code fails" were replaced, as declared.
- The TL merged `--no-ff` (`429ee4f0`). Gates on the merge result:
  - `rules_fork.sh check` and `tool/gen.sh --check --all` (78 packages) pass;
  - 247/247 with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `T-0065-AC5_gates.sh` passes (mcgen 421 tests, `tool/gen` 44), and `tool/perf` unit tests pass;
  - `wire`, `buildgen`, `check --all`, `spec lint --all` and `gen --check` for 11 modules are clean;
  - the tree is clean.
- TL edits at merge: the three retired patch files under `documents/upstream/U-D-*/` got a neutral author line. `CLAUDE.md` and `protocol.md` now carry the `tool/gen.sh --check --all` gate (engineer and merge gate, not CI).
- ADR-0019's open design points are settled as the Outcome describes: generated files are exempt from lint and format and guarded by `--check`; libraries glob their sources; `tool/ide_sync` is reduced; the analyze overlay stays for now; l10n options live in `l10n.gen.yaml`.
- Follow-ups: P-138.

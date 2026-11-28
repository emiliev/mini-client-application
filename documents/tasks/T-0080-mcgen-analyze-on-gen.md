# T-0080: `mcgen gen` analyses what it generates (P-129)

| Field | Value |
|---|---|
| Status | In Review |
| Owner | crew: Engineer (Sonnet), reusing the T-0072/T-0077 engineer |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates |
| Branch | `fleet/T-0080-mcgen-analyze-on-gen` |
| Created | 2026-11-28 |
| Depends on | T-0065 to T-0077 (core, archetypes, wire/buildgen) |
| Related | P-129: every archetype review found specs that lint accepts but that don't compile; F-0072 to F-0078 |

## Goal
Batch specs will reach generator paths no review has seen. Give a lint gap a safety net. After rendering, `mcgen gen` (and `mcgen new`, if present) runs the analyzer with `mc_analysis` over each generated module's managed and newly written files. Any error is reported against the module and its spec path, and gen exits non-zero. The full Bazel build is no longer the first place a bad spec shows up.

## Scope
- **In:**
  - An `--analyze` step in `gen`. It is **on by default for non-exemplar modules**. Exemplars stay `--check` only, because they are hand code.
  - It uses the pinned SDK's `dart analyze` (already used by the mcgen tests), run on a temp overlay or the package dir. It needs the root `package_config` (see the T-0065 notes on `pub get`).
  - Errors map to the module and the spec: name the generated file and line, and point to the spec role if one can be inferred (best-effort mapping table per emitter file).
  - `--no-analyze` exists for speed when the caller runs analysis itself (e.g. the probe scripts).
  - Measure the per-module cost and keep it reasonable, in the order of seconds. Batch several modules into one analyzer run.
  - **Regression corpus:** turn every "lint accepts, doesn't compile" spec from the T-0072 to T-0078 reviews into a test. Where lint now catches the case, the test proves lint catches it. Also add a few deliberately unlinted ones, by weakening lint in a test double, to prove the analyze step catches them.
- **Out:** running Bazel from mcgen.

## Acceptance criteria
- **T-0080-AC1:** a spec that lints clean but generates a compile error makes `gen` exit non-zero. The message names the module, the file and line, and (where mapped) the spec role. Test this with at least 3 archetypes.
- **T-0080-AC2:** every existing probe and exemplar still passes. `--check` is unchanged for exemplars, and the probe scripts are green with analyze on or explicitly off.
- **T-0080-AC3:** the regression corpus is in place, with timing numbers in the finding.
- **T-0080-AC4:** gates pass: `T-0065-AC5_gates.sh`, every `--check`, `wire`/`buildgen --check`, `check --all`, and `test --lockfile_mode=error //...`. The lockfiles are unchanged, and every cited test exists. Write a short finding.

## Log
- 2026-11-28: Created and dispatched (TL).
- 2026-11-28: Built `tool/mcgen/lib/src/analyze/` and the `gen` step (on by default, `--no-analyze`, not under `--check`, exemplars/ejected skipped). Corpus and tests written; gates run on the merge of origin/main (T-0078, T-0079). Finding: [F-0080](../findings/F-0080-mcgen-analyze-on-gen.md).

## Outcome
| AC | Evidence |
|---|---|
| T-0080-AC1 | Three archetypes, lint switched off by `UnlintedArchetype`: `analyze_sc_test.dart` (`T-0080-AC1 section_detail: a navigator without requestSignIn ...`: `undefined_method` in `ticket_favourite_bloc.dart:<line>`, `[spec: options...]`), `analyze_st_test.dart` (`T-0080-AC1 settings: ...` x2: `missing_required_argument` in the flow; `undefined_getter` on the l10n class), `analyze_fw_test.dart` (`T-0080-AC1 form_wizard: ...`: `generator_failed` on the flow state file). Each message names module, file, line, spec role, then the module's spec. Lint-on counterparts in each file. |
| T-0080-AC2 | All 6 probe scripts exit 0 with analysis on (ld 24 s, sc 114 s, sr 47 s, fw 134 s, db 104 s, st 18 s; `T-0077-AC3_st_probe.sh` made executable). Fixtures of every archetype, incl. `zz_ix_timed`/`zz_ix_untimed`, analyse clean. `analyze_sc_test.dart`: `T-0080-AC2 --no-analyze skips the analysis`, `T-0080-AC2 gen --check does not analyse unless asked ...`. `gen --check` on all 11 modules exit 0 ([mcgen_checks.log](../evidence/T-0080/mcgen_checks.log)). |
| T-0080-AC3 | `corpus_test.dart`: 7 `T-0080-AC3 corpus: lint catches ...` cases (T-0072, T-0075, T-0077), plus the unlinted cases above, `roleOf` and gen-l10n stand-in unit tests. Timings in F-0080: unchanged 3-4 s, changed 14-17 s, new module 16-35 s, first run 35-43 s. |
| T-0080-AC4 | [T-0065-AC5_gates.md](../evidence/T-0080/T-0065-AC5_gates.md) (420 mcgen tests, analyze clean, format gate, lockfiles equal origin/main); `mcgen_checks.log` (11 `gen --check`, `wire --check` 75 files, `buildgen --check` 18 files, `check --all`, `spec lint --all`, all 0); `T-0080-test.log` (247 of 247, `--lockfile_mode=error`), `T-0080-lint.log`, `T-0080-arch.log`, `T-0080-rules_fork.log`, `T-0080-lockfiles.log`. F-0080 written. No test deleted, skipped or weakened. |

Not done: a 20-run flake check of new targets (no Bazel targets added; the mcgen tests are not Bazel targets). The analyze tests run 20-30 s each (generators), within the 407-test suite of about 3.5 min.

### Review round (2026-11-28)
All in `tool/mcgen/test/analyze_review_test.dart` unless noted: (1) gen-l10n stand-in parameters follow gen-l10n (`T-0080-AC1 the gen-l10n stand-in follows gen-l10n`, 3 tests; `corpus_test.dart` assertion corrected); (2) a failed dependency generator is reported against the dependency (`T-0080-AC1 a failed dependency generator`, 2 tests); (3) the lock holds its pid, a dead owner is taken over, a live one is waited for with a note, other errors are rethrown (`T-0080-AC1 the analysis lock`, 3 tests); (4) `gen --check --analyze` is refused, exit 64 (`T-0080-AC2 gen --check and --analyze ...`); (5) wording by severity, the lint gate runs `--fatal-infos` (`T-0080-AC1 the message follows the severity`, 2 tests); (6) the stamp digests the dependencies' sources (`T-0080-AC3 the generator stamp reads the dependencies`); the AC2 test claiming exemplar coverage was renamed, and an exemplar case added (`T-0080-AC2 an exemplar is never analysed`). Gates re-run: mcgen 420 tests, every `--check`, `test //...` 247 of 247; all 13 fixtures analyse clean (`fixture_sweep.log`); probes not re-run (no Bazel-exercised code changed). Bazel shut down.

## Merge (TL)
- 2026-11-28: `/code-review` (medium) on `origin/main...27499554` found 6 important issues and 4 nits. All 6 were fixed in one round (`ad43bcae`):
  - the gen-l10n stand-in's parameter order. The TL checked it against the pinned SDK's `flutter_tools/lib/src/localizations/gen_l10n_types.dart` `_inferPlaceholders`: declared order, then undeclared sorted by name;
  - per-dependency generator failures;
  - a pid lock with takeover;
  - `--check --analyze` refused;
  - wording by severity (the `dart_analyze` aspect runs with `--fatal-infos`);
  - a dependency digest in the stamp.

  The AC2 test name was corrected and an exemplar test added. The remaining nits are filed as P-131.
- Integrity checks passed: no test was deleted or weakened, no `// ignore:` added, the lockfiles and BUILD files are unchanged. The new analyze tests carry `skip: skip` only when the repo root has no `pub get`. In CI the format gate (gate 5) runs `pub get` at the root before gate 6, so they run there.
- The TL merged `--no-ff` (`e7c74188`). Gates on the merge result:
  - `rules_fork check`, 247/247, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `wire`, `buildgen`, `check --all` and `spec lint --all` are clean, and `gen --check` is clean on all 11 modules;
  - `T-0065-AC5_gates.sh` passes with 420 mcgen tests;
  - the tree is clean.
- **On the first gate run, 4 analyze tests failed in the TL worktree**: the root `.dart_tool/package_config.json` predated T-0079's workspace changes, so `build_runner` in the overlay could not resolve. After `dart pub get --offline` at the root they all pass. The tool reported it as `dependency_generator_failed` instead of "run pub get" (P-131 a).
- The mcgen suite now takes about 2.5 min locally, up from 34 s, because of the generator runs. That adds to CI gate 6 (P-131 e).

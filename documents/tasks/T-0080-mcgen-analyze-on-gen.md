# T-0080: `mcgen gen` analyses what it generates (P-129)

| Field | Value |
|---|---|
| Status | In Progress |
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

# T-0078: `mcgen` interactive (IX) archetype: `trivia_quiz` regenerates byte for byte

| Field | Value |
|---|---|
| Status | Done (merged 2026-11-28 `fe640ffb`) |
| Owner | crew: Engineer (Sonnet), reusing the T-0073 engineer |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates |
| Branch | `fleet/T-0078-mcgen-interactive` |
| Created | 2026-11-28 |
| Depends on | T-0065, T-0069 (ADR-0017), T-0074 (ADR-0018), T-0064 (the IX exemplar, ADR-0014: pure-Dart engine in `domain/engine/`, injected monotonic clock) |
| Related | plan 02 P2-05–P2-07; F-0064; F-0069, F-0072–F-0076 |

## Goal
Add the IX archetype. `trivia_quiz` must round-trip. It is the only IX module, so **the probes carry the generalisation proof**, and they must use a different engine and different rules.

## Scope
- **In:**
  - `emit/feature_interactive/` and `bricks/feature_interactive_*`.
  - The spec (`exemplar: true`) and keep markers.
- **Template coverage:**
  - setup, play and results pages;
  - the engine boundary: a pure-Dart `domain/engine/`, kept owned or behind keep regions, with the clock and ticker injected;
  - pause on lifecycle or cover;
  - outer-route guard;
  - painters, which stay owned;
  - the results POST pinned with the session epoch;
  - a Scenario Outline driven by rule examples (R6).
- **Lint:** covers every role. Escape with `dartString`.
- **No BUILD or `flow_scope`.** The pubspec carries the root-import packages.
- **Probes:** gen → wire → buildgen. `wire` doesn't route IX yet, so it must warn only.
- **Parallel work:** T-0077 (ST archetype) and T-0079 (wire routing) are running. Own your own `emit/` and `bricks/` subtrees, plus one line in `archetypes.dart`.
- **Out:** behaviour changes.

## Acceptance criteria
- **T-0078-AC1:** `gen trivia_quiz --check` exits 0. A one-field change exits 1 and names the file.
- **T-0078-AC2:** `trivia_quiz` is unchanged. Its Bazel tests and the app tests pass, and its diff is markers, spec and manifest only.
- **T-0078-AC3:**
  - Two throwaway IX probes generate, analyse clean and pass BDD (including a Scenario Outline) under Bazel:
    - a timed probe;
    - an untimed one with a different engine.
  - Lint-rejection tests cover every role.
- **T-0078-AC4:**
  - Gates: `test --lockfile_mode=error //...`, lint, the format gate, `T-0065-AC5_gates.sh`.
  - Every existing `--check` and `check --all` is clean.
  - The lockfiles are unchanged.
  - Every cited test exists.
  - A short finding with the hand share.

## Log
- 2026-11-28: Created and dispatched (TL), as part of the fourth wave.
- 2026-11-28 (Engineer, Sonnet): Done on `fleet/T-0078-mcgen-interactive`.
  - **Archetype** `interactive` (`lib/src/emit/feature_interactive/`, brick `feature_interactive_package`). It renders the play bloc (engine boundary, pauses, quit, hint, analytics hooks), the results bloc (the post pinned to the session epoch, sign-in, retry, play again), the flow, the navigator, the barrel, the ids, DI, the ARBs, the pubspec and the features. `timed: false` drops the clock, the ticker and the pauses.
  - **`trivia_quiz`:** a spec (`exemplar: true`) and a manifest. Its diff against `main` is the spec, the manifest and the two marker lines of the keep region `results.open`.
  - **Owned, not rendered:** the engine, the domain, the setup bloc, the pages, the widgets, the painters, the flow state, the env, every step (as a stub) and the tests. `test/feature/trivia_quiz_scoring.feature` is owned too: its Examples tables are unpadded (a test matches them by regex), which a generated table cannot be.
  - **ADR-0018:** no `BUILD.bazel` and no `flow_scope.dart` are emitted. The pubspec carries the root-import packages.
  - **Lint** covers every role (`files`, `names`, `play`, `results`, `view`, `request`, `ids`), the identifier and path syntax of every value written into Dart, the hook trio, the hint pair, the untimed round's roles, and `requestSignIn()`. Nothing in a template writes a spec string inside a Dart literal, so no `dartString` is needed.
  - **Probes** `zz_ix_timed` (flat scoring with a quick bonus, no hint) and `zz_ix_untimed` (no clock, one point per correct answer): `tool/mcgen/tool/T-0078-AC3_ix_probe.sh` runs gen, wire, buildgen, an idempotent `--check`, `build --config=lint` and an uncached `test`.
  - **Pitfalls and hand share:** [F-0078](../findings/F-0078-mcgen-interactive.md).
  - **Tests:** nothing deleted or weakened. `tool/mcgen/test/interactive_test.dart` is new (50 tests).

## Outcome
**Status: In Verification.** `mcgen gen trivia_quiz --check` exits 0: 19 managed files equal the exemplar byte for byte, and 52 owned files (51 step stubs and the scoring feature) are checked to exist. Two throwaway probes with other engines and rules generate, analyse clean and pass their BDD under Bazel, including a rule-driven Scenario Outline: 11 of 11 for the timed one and 8 of 8 for the untimed one.

| AC | Evidence |
|---|---|
| T-0078-AC1 | `tool/mcgen/test/interactive_test.dart`:<br>- `T-0078-AC1 mcgen gen trivia_quiz --check exits 0 against the exemplar`<br>- `T-0078-AC1 the round-trip golden: compareToExemplar finds the render identical to the real exemplar`<br>- `T-0078-AC1 a changed spec field makes --check exit 1 and name the file` (`trivia_quiz_de.arb`, `trivia_play_state.dart`)<br>- `T-0078-AC1 an edit inside the keep region keeps --check green; an edit outside one fails it`<br>- `T-0078-AC1 gen writes only the manifest into an exemplar, and the committed manifest is the one it writes` |
| T-0078-AC2 | - [T-0078-AC2_bazel_test_after.log](../evidence/T-0078/T-0078-AC2_bazel_test_after.log): `test --nocache_test_results` on `trivia_quiz` and `//app/...`, 44 of 44<br>- [T-0078-AC2_exemplar_diff.txt](../evidence/T-0078/T-0078-AC2_exemplar_diff.txt): two marker lines, the spec and the manifest<br>- `T-0078-AC2 the only keep region is the results open handler, and the engine, the pages and the env are owned, not rendered`<br>- `wire --check` and `buildgen --check` are still up to date |
| T-0078-AC3 | - [T-0078-AC3_ix_probe.md](../evidence/T-0078/T-0078-AC3_ix_probe.md): both probes pass gen, wire, buildgen, `--check`, lint and an uncached test<br>- `interactive_test.dart`:<br>&nbsp;&nbsp;- `T-0078-AC3 $module lints clean and renders the same bytes in two roots` (both probes)<br>&nbsp;&nbsp;- `T-0078-AC3 the timed probe has a ticker, pauses and a countdown clock; the untimed one has none of them`<br>&nbsp;&nbsp;- `T-0078-AC3 each probe has a Scenario Outline driven by its rule's examples, with rows that differ between the engines`<br>&nbsp;&nbsp;- `T-0078-AC3 gen emits no BUILD.bazel and no flow_scope.dart (ADR-0018)`<br>&nbsp;&nbsp;- `T-0078-AC3 a step no template knows is written once, as a failing owned stub`<br>&nbsp;&nbsp;- `T-0078-AC3 a prose slot no template uses fails gen, naming it`<br>&nbsp;&nbsp;- one rejection test per role: `T-0078-AC3 options.<section>.<role> is required` (28 roles in `files`, `names`, `play` and `results`)<br>&nbsp;&nbsp;- `T-0078-AC3 the untimed probe needs no ticker or clock, and rejects them`<br>&nbsp;&nbsp;- `T-0078-AC3 lint names the other mistakes a spec can make`<br>&nbsp;&nbsp;- `T-0078-AC3 a hint needs both its keys and the flags file`<br>&nbsp;&nbsp;- `T-0078-AC3 a missing de string is a lint error, not pseudo text` |
| T-0078-AC4 | - [gate_test_all.log](../evidence/T-0078/gate_test_all.log): `test --lockfile_mode=error //...`<br>- [gate_lint.log](../evidence/T-0078/gate_lint.log): `build --config=lint //...`<br>- [gate_arch.log](../evidence/T-0078/gate_arch.log): `mc_arch_check`<br>- [T-0065-AC5_gates.md](../evidence/T-0078/T-0065-AC5_gates.md): the format gate, mcgen analyze and tests, lockfiles unchanged<br>- `T-0078-AC4 every other exemplar still round-trips` (`check --all`)<br>- [F-0078](../findings/F-0078-mcgen-interactive.md) |

- **Hand share** (tool/loc): source 1,917 hand of 2,593, test 2,120 of 2,120, overall 4,037 of 4,713 (86 %). An interactive feature is its engine; the shared behaviour is the template.
- **Keep regions:** `results.open`, the only one. Debounce-like logic, the pauses, the quit flow, the session epoch and the open guard are all template.
- **Follow-ups (for `pending-work.md`):**
  - a skeleton for the engine, the pages and the env (P2-09's widget DSL);
  - buildgen deriving the `engine_srcs.txt` lane, so the engine-purity check can become a template;
  - `wire` routing for an IX flow (T-0079).

## Review round (ADR-0015's single fix round)
- 2026-11-28 (Engineer): `/code-review` found 4 important issues, each a spec that lint accepted and that generated code which would not compile.
  1. `requestSignIn` must take no argument and answer `Future<bool>`.
  2. A navigator method with several arguments gets distinct parameter names (`id`, `id2`, ...).
  3. `results.open` cannot be `start`, `save`, `retry` or `playAgain`.
  4. A request field cannot be named `navigator`, `clock`, `nextSeed`, `seed`, `key`, `linked` (nor `build`, `hashCode`, `runtimeType`, `toString`).
  - **Nits fixed:** a `<<word>>` in a prose slot or a snippet is text, not a template variable; `ids[].type`, `request[].type`, `view[].type`, `hint_flags_type` and `server_type` are checked for type syntax; the duplicate `paused` diagnostic is gone.
  - **Accepted by the TL:** the 86 % hand share, the owned scoring feature and architecture test, and the probes reusing `trivia_quiz`'s hand domain.
  - **Tests:** `T-0078-AC3 requestSignIn takes no argument and answers a Future<bool>`, `T-0078-AC3 the open method cannot be named like a results event, and a request field cannot be named like a flow member`, `T-0078-AC3 a type that is not a Dart type is a lint error`, `T-0078-AC3 a navigator method with several arguments gets distinct parameter names`, `T-0078-AC3 a <<word>> in a prose slot or a snippet is text, not a template variable`.

## Merge (TL)
- 2026-11-28: the review round (`c791f8c9`) fixed all 4 important issues and the 3 nits: the `requestSignIn` signature, multi-argument parameter names, the reserved `results.open` and request field names, and type-syntax checks. Integrity checks passed: no deleted, skipped or `// ignore:` tests, and the lockfiles are unchanged.
- The TL merged `--no-ff` (`fe640ffb`). Gates on the merge result:
  - `rules_fork check`, 247/247 tests with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance all pass;
  - `T-0065-AC5_gates.sh` passes, with 378 mcgen tests;
  - `wire`, `buildgen` and `check --all` are up to date;
  - `spec lint --all` is clean, and `gen --check` is up to date on all 11 feature modules;
  - the tree is clean.
- There are no new Bazel targets, so no flake check was run. **All 7 feature archetypes are now templated.**

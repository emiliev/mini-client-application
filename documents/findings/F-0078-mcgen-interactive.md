# F-0078: The interactive (IX) archetype: what is a template, what is the engine's, and how two probes carry the proof

- **Date:** 2026-11-28
- **Author:** crew: Engineer (T-0078)
- **Type:** Design record / Lesson
- **Related:** T-0078, P2-07, ADR-0014, ADR-0017, ADR-0018, F-0064, F-0073, F-0074, F-0075, F-0076

## Summary
`mcgen gen trivia_quiz --check` exits 0. The `interactive` archetype renders 71 files for `trivia_quiz`: 19 managed files equal the exemplar byte for byte, and 52 owned files (51 step stubs and the scoring feature) are checked only to exist. Every other `--check`, `check --all`, `wire --check` and `buildgen --check` is still up to date.

- **Rendered (managed):**
  - the play bloc, its events and its state (with the play view);
  - the results bloc, its events and its state;
  - the flow, the navigator, the barrel, the ids and the DI initializer;
  - the ARBs, `l10n.yaml`, `pubspec.yaml` and the `.feature` files (but the scoring one, see §4.1).
- **Hand-written (owned):**
  - the engine (`domain/engine/`), the ticker, the domain (API, DTOs, mapper, models, repository), the seeds, the analytics vocabulary and the flags;
  - the flow state, the setup bloc, the three pages, their widgets and the painters;
  - the test env, the contract, flow-scope, architecture, painter and unit tests, and every step (as an owned failing stub).
- **Not rendered, by ADR-0018:** `BUILD.bazel` and `lib/src/di/flow_scope.dart`. The pubspec carries the root-import packages (`dio`, `mc_di`, `mc_monitoring`, `mc_session`, `mc_feature_flags` when there is a hint).
- **One keep region, comment-only:** `results.open` in the results bloc, around the call that hands an item over. The exemplar's diff is these two marker lines, the spec and the manifest.
- **Spec:** the core spec (navigator, l10n, BDD) plus `options`: `prefix`, `timed`, `ids`, `request`, `files`, `names`, `play`, `view`, `results`, `tests`, `prose`. The exemplar spec has 20 prose slots.

## 1. Hand share (tool/loc on the committed manifest)
| Module | source hand / scaffold | test hand / scaffold | overall hand |
|---|---|---|---|
| `trivia_quiz` | 1,917 / 676 | 2,120 / 0 | 4,037 of 4,713 (86 %) |

This is the highest share of any archetype (LD 18 %, SR 54 to 65 %, DB 64 %), and it is meant. An interactive feature is its engine (ADR-0014): the rules, the scoring, the painters and what the question looks like are what make a module that module. What the archetype takes off the engineer is the part every round shares and gets wrong in the same ways (§2). All 2,120 test lines are hand-written: every step reads the env, the fixtures and the page's keys, and the architecture test checks the engine's purity against a BUILD lane (`engine_srcs.txt`) that only `trivia_quiz`'s hand region defines.

## 2. What the template owns
- **The play bloc** is the engine boundary. The bloc keeps time and the engine judges (a timed round: a `QuestionClock` on an injected `Ticker`, a periodic timer redrawing the countdown and a one-shot one ending the question at its limit exactly).
  - **Pauses.** The clock runs only while someone can play: the app in the background, another screen or a popup covering the round, and the quit dialog each pause it, and it resumes where it stopped. The page feeds `foreground` and `shown` events.
  - **Quit asks first.** A round in progress opens the confirm dialog (paused), Cancel resumes, Confirm leaves. With no round yet it leaves at once. A linked flow completes, an unlinked one goes back to the setup page.
  - **A round that loads after the player left is dropped:** no engine, no analytics, no timers.
  - **The hint** (`play.hint_offered`) is read once per round, and refused while paused.
  - **Analytics hooks** are three snippets of the spec (`on_started`, `on_answered`, `on_finished`), all or none.
- **The results bloc** posts the round pinned to the session epoch. Every await is a session boundary (F-0040 fact 21): an answer for another epoch than its post's is dropped and the page offers to save for the session now current. Also: sign-in for a signed-out player, Retry, play again, one open per tap, and the server's score over the engine's, with a mismatch reported once.
- **The flow** reads the navigator, the clock (timed), a seed source and the request fields once, is keyed by them, provides the ticker and the seeds, tracks its three pages as screens, and leaves the route when a linked round ends.
- **An untimed round** (`timed: false`) has none of the clock, the ticker, the pauses, the foreground and shown events, the timers or `close()`.

## 3. The contract between the template and the engine
A managed file calls these names; the module (or a probe) provides them. `options.names`, `options.files` and the `play` and `results` snippets say which:

| What | Used as |
|---|---|
| the engine class | `Engine(round)`, `.phase`, `.question`, `.index`, `.total`, `.isLast`, `.revealed`, `.score`, `.correct`, `.answers`, `.round`, `.next()`, and `.answer(...)` (a spec snippet gives its arguments) |
| a timed engine | `.remainingMs(elapsed)`, `.timeOut()` |
| a hint | `.canUseHint`, `.useHint()`, `.hiddenChoices` |
| the phase enum | `asking`, `revealed`, `finished` |
| the flow state (owned) | `linked`, `round` and `result` fields, with `copyWith` |
| the repository (owned) | the fetch method of `play.fetch`, and `submit(<results.submit>, epoch: epoch)` |
| the analytics file (owned) | the three screen constants of `options.names` |

`options.view` lists the play view's fields with the expression `_view()` reads each from, so the view is the engine's own shape: the timed probe has `remainingMs` and `paused`, the untimed one neither.

## 4. Pitfalls (each cost a round)
1. **An unpadded Examples table cannot be generated.** `trivia_quiz_scoring.feature`'s tables are unpadded, and a test (`outline_matches_contract_test`) matches them by regex with exactly one space before each `|`, so padding them would break it. The generator pads every column. The feature is therefore listed under `owned:`, and keeps its Scenario Outlines out of the round-trip. The probes carry the Outline proof (§5).
2. **A part file must not write its own `part of`.** The template writes it by hand here (the text path has no IR to do it), once per part file.
3. **A multi-line spec snippet needs its own indentation and no trailing comma.** `play.fetch_args` ends with a comma in the exemplar; the template adds none. `dart format` keeps a trailing comma written in a snippet, which is how the exemplar's argument lists stay split.
4. **`dart format` outdents the end marker** that closes a `case`, as in F-0069; both sides agree because the render is formatted too.
5. **YAML plain scalars and flow maps.** A text with `,` in a flow map (`text: {en: ..., de: ...}`) must be quoted, or the map splits at the comma. The converter that wrote the exemplar's strings quotes any text with a comma, a `: ` or a ` #`.
6. **A test data table in a step** (`| 'key' | 'json' |` under a step line) is not an Examples table: it goes into the step list, indented two more spaces.
7. **A rule's examples need an `expect` column** (`rules[].examples[]`, schema), so a scoring outline calls its score column `expect`.
8. **A probe's sign-in matters.** "Play again" from a signed-out results page does not reload the round in the harness; the probes' play-again scenarios sign in first, as `trivia_quiz`'s own does.
9. **A role is only a role once lint says so.** Every `names`, `files`, `play`, `results` and `view` key the emitters read is checked, as are the identifier, path and type syntax of every value that reaches Dart text (including `ids[].type`, `request[].type`, `view[].type`, `hint_flags_type` and `server_type`), so no spec string needs `dartString` escaping: nothing in an IX template writes a spec string inside a Dart string literal. An analytics hook is all three snippets or none, a hint is both its keys and the flags file, and an untimed round rejects the ticker and clock roles.
10. **Review round: four specs lint used to accept that generated code which did not compile.**
    - `requestSignIn` must take no argument and answer `Future<bool>`.
    - A navigator method with several arguments gets `id`, `id2`, ... as parameter names.
    - `results.open` names the open event, so it cannot be `start`, `save`, `retry` or `playAgain`.
    - A request field cannot be named like a flow member (`navigator`, `clock`, `nextSeed`, `seed`, `key`, `linked`, `build`, ...).
11. **A `<<word>>` in a prose slot or a snippet is text.** Spec text is stored with its `<<` hidden from the template pass and put back when a file is written, so `<<Bloc>>` in a doc comment is not read as a variable.

## 5. The probes (the generalisation proof)
`trivia_quiz` is the only IX module, so two throwaway probes carry the proof. Their spec and owned files live in `tool/mcgen/test/fixtures/zz_ix_timed` and `zz_ix_untimed` (owned files stored as `*.fixture`). `tool/mcgen/tool/T-0078-AC3_ix_probe.sh` copies each to `feature/zz_probe/`, runs `mcgen gen`, `wire`, `buildgen`, an idempotent `gen --check`, `build --config=lint` and an uncached `test`, and deletes them again. See [T-0078-AC3_ix_probe.md](../evidence/T-0078/T-0078-AC3_ix_probe.md).

| | `zz_ix_timed` | `zz_ix_untimed` |
|---|---|---|
| Engine | `RuleEngine`: 100 flat, +50 in the first quarter of the time, no streak points, no hint | `StepEngine`: 1 point per correct answer, no clock, no limit, no timeout |
| Template | ticker, clock, pauses, countdown | none of them; no `close()` |
| Pages | `trivia_quiz`'s, with the hint block removed | its own play page (no countdown, no lifecycle), the others copied |
| Scoring outline | 6 rule rows (a quarter-bonus edge at 4999 and 5000 ms, a timeout at 20000 ms) | 5 rule rows (a late answer still counts) |
| Result | 11 of 11 BDD scenarios | 8 of 8 BDD scenarios |

Both build with `mc_analysis` clean, and `mcgen wire` exits 0 on both (it does not route an IX flow yet). What they prove is that the **managed** files depend on the spec and the engine's contract, not on `trivia_quiz`'s engine: the blocs, the flow, the navigator, the ids, the strings and the pubspec of an engine with other rules, other scoring and no clock, all work against pages and a test env that never saw those rules. What they do not prove is that the hand-written domain generalises (it is `trivia_quiz`'s, copied under another module name), nor that two unrelated *domains* fit the contract.

## 6. Not done, and why
- **No skeleton** (a first write of the engine, pages and env, as SR has). The shapes of an engine and its pages are the P2-09 widget DSL.
- **No step templates.** The steps of a round read the env's fixtures and the page's keys, which differ per module. They are owned stubs, so a new module's BDD can use `mc_test_steps`' shared steps and its own.
- **The architecture test is owned.** Its engine-purity check (ADR-0014: no Flutter, no timers, no clock, integer arithmetic only) reads `engine_srcs.txt`, a BUILD lane buildgen only knows from `trivia_quiz`'s hand region. A generated IX module has the barrel and R15 checks only; making the purity check a template needs buildgen to derive that lane (follow-up).
- **`wire` does not route IX.** The flow's constructor (a clock, a seed source) has no route shape yet; that is T-0079's area.

## Evidence
- `T-0078-AC1 *`, `T-0078-AC2 *`, `T-0078-AC3 *` and `T-0078-AC4 *` in `tool/mcgen/test/interactive_test.dart`.
- The probes under Bazel: [T-0078-AC3_ix_probe.md](../evidence/T-0078/T-0078-AC3_ix_probe.md).
- The exemplar's diff against `main`: [T-0078-AC2_exemplar_diff.txt](../evidence/T-0078/T-0078-AC2_exemplar_diff.txt).
- Hand share: `fvm dart run tool/loc/bin/loc.dart . --json out.json`, module `trivia_quiz`.

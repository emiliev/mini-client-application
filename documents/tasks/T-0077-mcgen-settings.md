# T-0077: `mcgen` settings (ST) archetype: `settings_appearance` and `settings_home` regenerate byte for byte

| Field | Value |
|---|---|
| Status | Done (merged 2026-11-28 `025daa39`; review-first and merge gates per ADR-0015) |
| Owner | crew: Engineer (Sonnet), reusing the T-0072 engineer |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates |
| Branch | `fleet/T-0077-mcgen-settings` |
| Created | 2026-11-28 |
| Depends on | T-0065, T-0069 (ADR-0017), T-0074 (wire/buildgen, ADR-0018: archetypes don't write BUILD or `flow_scope`), T-0063 (ST exemplar, ADR-0013), T-0070 (`settings_home`) |
| Related | plan 02 P2-05–P2-07; F-0063, F-0070; F-0069, F-0072–F-0076 (lint must cover every role; escape with `dartString`; probe = gen → wire → buildgen) |

## Goal
Add the ST archetype. `settings_appearance` (choices bound to app-wide state, sync status) and `settings_home` (an index with account and About rows) must both round-trip.

## Scope
- **In:**
  - `emit/feature_settings/` and `bricks/feature_settings_*`;
  - specs (`exemplar: true`) and keep markers;
  - a skeleton for new ST modules;
  - lint covering every role, with `dartString` for escaping.
- **No BUILD or `flow_scope`** (ADR-0018). The pubspec carries the root-import packages.
- **Probes** run gen → wire → buildgen. `wire` doesn't route ST yet, so it must only warn.
- **Parallel work:** T-0078 (IX archetype) and T-0079 (wire routing) are running at the same time. Own your `emit/` and `bricks/` subtrees, plus one line in `archetypes.dart`.
- **Out:** behaviour changes.

## Acceptance criteria
- **T-0077-AC1:** both `gen --check` runs exit 0. A one-field change exits 1 and names the file.
- **T-0077-AC2:** both features are unchanged: Bazel and app tests green, and diffs contain only markers, specs and manifests.
- **T-0077-AC3:**
  - Two throwaway ST probes generate, analyse clean and pass BDD under Bazel: a choices page, and an index page.
  - Lint-rejection tests cover every role.
- **T-0077-AC4:**
  - Gates: `test --lockfile_mode=error //...`, lint, format gate, `T-0065-AC5_gates.sh`.
  - Every existing `gen --check`, `wire --check`, `buildgen --check` and `check --all` is clean.
  - Lockfiles unchanged, and every cited test exists.
  - A short finding, with the hand share.

## Log
- 2026-11-28: Created and dispatched (TL), as part of the fourth wave.
- 2026-11-28 (Engineer, Sonnet): done on `fleet/T-0077-mcgen-settings`.
  - **The archetype** `settings`: `lib/src/emit/feature_settings/` (model and lint, flow, package, tests, step templates, skeleton) and the brick `feature_settings_package`. The model is the core spec plus `options`: `prefix`, `analytics_file`, `body_key`, `open_step`, `flow_state`, `pages`, `spacing`, `skeleton`, `tests`, `prose`.
  - **Managed:** the barrel, DI, navigator, flow state, flow, spacing extension, ARBs, `l10n.yaml`, `pubspec.yaml`, the `.feature` files and 9 step files (open, sign-in, session, scroll). No `BUILD.bazel` or `flow_scope.dart` (ADR-0018).
  - **Owned:** the analytics file, blocs, pages and widgets, domain, test env, architecture, contract, flow-scope and unit tests, and the steps about each page's own controls.
  - **Skeleton** (new modules): a `choices` page over the app-wide appearance, or an `index` of rows that call navigator methods, with their steps and env.
  - **Specs:** `settings_appearance/mcgen.yaml` (541 lines) and `settings_home/mcgen.yaml` (388), both `exemplar: true`, plus the manifests. Both round-trip. No keep region.
  - **Probes:** `tool/mcgen/test/fixtures/zz_st_choices` and `zz_st_index`, and `tool/mcgen/tool/T-0077-AC3_st_probe.sh` (gen, wire, buildgen, lint build, uncached test).
  - **Lint** rejects each role the emitters read; Dart strings come from `dartString`.
  - **Shared code:** only `archetypes.dart` (one import, one line). No change to `emit/common`.
  - **Finding:** F-0077. **No test changed or removed.**
  - **Hand share** (tool/loc): `settings_appearance` 1,239 of 1,402 lines (88.4 %), `settings_home` 1,040 of 1,187 (87.6 %).

## Outcome
**Status: In Verification.** `mcgen gen settings_appearance --check` and `mcgen gen settings_home --check` exit 0; every other `gen --check`, `wire --check`, `buildgen --check` and `check --all` is clean. 22 and 21 files are compared byte for byte, and 15 and 10 are owned. Two throwaway ST modules generate from a spec alone, go through wire and buildgen, analyse clean and pass 4 and 3 BDD scenarios plus their architecture tests under Bazel.

| AC | Evidence |
|---|---|
| T-0077-AC1 | `tool/mcgen/test/settings_test.dart`:<br>- `T-0077-AC1 mcgen gen $name --check exits 0 against the merged exemplar` (both modules)<br>- `T-0077-AC1 $name: compareToExemplar finds the render identical to the real exemplar`<br>- `T-0077-AC1 $name: gen writes only the manifest, and the committed manifest is the one it writes`<br>- `T-0077-AC1 a changed ARB string makes --check exit 1 and name the file (settings_appearance)`<br>- `T-0077-AC1 a changed spacing gap names the spacing file (settings_home)`<br>- `T-0077-AC1 a changed page condition names the flow (settings_appearance)` |
| T-0077-AC2 | - [T-0077-AC2_bazel_test_after.log](../evidence/T-0077/T-0077-AC2_bazel_test_after.log): `test --nocache_test_results //feature/settings/... //app/...`, 46/46<br>- [T-0077-AC2_exemplar_diff.txt](../evidence/T-0077/T-0077-AC2_exemplar_diff.txt): the diff against `origin/main` is two specs and two manifests<br>- `T-0077-AC2 both exemplars are ejected exemplars with no keep region, and their hand-written files are owned globs` |
| T-0077-AC3 | - [T-0077-AC3_st_probe.md](../evidence/T-0077/T-0077-AC3_st_probe.md): gen, wire, buildgen, idempotent `--check`, `build --config=lint` and `test --nocache_test_results` PASS for both probes<br>- `settings_test.dart`:<br>&nbsp;&nbsp;- `T-0077-AC3 $fixture lints clean and renders the same bytes in two roots` and `... is its own module, not an exemplar with names swapped` (both fixtures)<br>&nbsp;&nbsp;- `T-0077-AC3 the choices module: only its choices are written, over the app-wide appearance`<br>&nbsp;&nbsp;- `T-0077-AC3 the index module: a row, an event, a navigator call and a step each`<br>&nbsp;&nbsp;- `T-0077-AC3 a step no template knows is written once, as a failing stub`<br>&nbsp;&nbsp;- `T-0077-AC3 a prose slot no template uses fails gen, naming it`<br>&nbsp;&nbsp;- `T-0077-AC3 a string with a quote and a backslash is escaped in the ARBs and the steps`<br>- The rejection tests, one per role: `T-0077-AC3 prefix: missing, or not a class prefix`, `T-0077-AC3 analytics_file: a snake_case .dart name`, `T-0077-AC3 body_key: missing, or not a camelCase name`, `T-0077-AC3 open_step: words only`, `T-0077-AC3 flow_state: a name, once, and at least one field`, `T-0077-AC3 pages: at least one, a name, a class, a file, no twins, a condition that is a bool field of the state`, `T-0077-AC3 spacing: a class and a camelCase gap`, `T-0077-AC3 navigator: no argument, and the skeleton expects nothing back from a row`, `T-0077-AC3 skeleton: a kind, known choices, one page and the screen it tracks`, `T-0077-AC3 skeleton rows: a navigator method of their own, once, with a key`, `T-0077-AC3 strings: the ones the skeleton reads, in every locale, and a template locale that is a real one`, `T-0077-AC3 an unknown option and a missing navigator, bdd and description are named` |
| T-0077-AC4 | - [gate_test_all.log](../evidence/T-0077/gate_test_all.log): `test --lockfile_mode=error //...` 247/247<br>- [gate_lint.log](../evidence/T-0077/gate_lint.log): lint PASS<br>- [gate_arch.log](../evidence/T-0077/gate_arch.log): `mc_arch_check` OK<br>- [gate_rules_fork.log](../evidence/T-0077/gate_rules_fork.log): `rules_fork.sh check` OK<br>- [T-0065-AC5_gates.md](../evidence/T-0077/T-0077-AC4_gates.md): the format gate (0 changed), mcgen analyze, 313 mcgen tests, lockfiles unchanged<br>- `gen --check` for all 10 spec'd modules, `wire --check` (16 files), `buildgen --check` (11 BUILD files) and `check --all` (10 modules): clean<br>- [F-0077](../findings/F-0077-mcgen-settings.md) |

- **Hand share:** 88 %: see F-0077 section 1 for why (a settings page's bloc and widgets are its port, not a shape).
- **Follow-ups (for `pending-work.md`):** see F-0077 "Implications".

## Review round (Engineer)
`/code-review` found 8 important issues, all specs that lint clean and then generate code that does not compile or steps that silently fail. Each is fixed with a test in `tool/mcgen/test/settings_test.dart` (`T-0077-AC3 review round: ...`); the probes still pass (`T-0077-AC3_st_probe.md`).
1. A flow state field that is not nullable needs a `default` (lint). Test: `T-0077-AC3 a flow state field that is not nullable needs a default`.
2. A sign-in step needs `requestSignIn` on the navigator (lint); the unused `needsSignIn` constant is gone (`signInSteps` in the model is the one list). Test: `T-0077-AC3 a sign-in step needs requestSignIn on the navigator`.
3. A declared `requestSignIn` must be `requestSignIn() -> bool`. Test: `T-0077-AC3 requestSignIn must be `requestSignIn() -> bool``.
4. An index row gets both its `time` and its `times` step. Test: `T-0077-AC3 an index row gets both its `time` and its `times` step, not a stub`.
5. A skeleton choice listed twice is rejected; 6. rows collide on their Pascal form (`foo_bar`, `fooBar`) and two pages may not share a `screen` constant; 7. a widget named `Page` is rejected. Test: `T-0077-AC3 a choice twice, rows that collide in Pascal case, two pages with one screen constant, and a widget named Page`.
8. Owned files are never read for the pubspec: `Out.texts` skips them, and the skeleton's packages are fixed by its kind (`skeletonPackages`); a package a module's own files use is the spec's `deps`. Tests: `T-0077-AC3 $fixture: the pubspec lists what the skeleton imports, and a hand edit of an owned file does not change it` (both fixtures; it also checks every package the skeleton imports is a dependency) and `T-0077-AC3 a package a module's own files use is the spec's `deps``.
- **Nits:** a `step.<name>.params` slot that the template cannot use now fails gen (`T-0077-AC3 a params slot the template cannot use fails gen, naming it`); the en_XA error is at `l10n.locales` (`T-0077-AC3 the pseudo-locale as the template locale is an error at l10n.locales`); the gate evidence is `T-0077-AC4_gates.md`.
- **Gates at the review-round HEAD:** 323 mcgen tests, format gate 0 changed, lockfiles unchanged, `test --lockfile_mode=error //...` 247/247, every `gen --check`, `wire --check`, `buildgen --check` and `check --all` clean. `origin/main` had not moved.

## Merge (TL)
- 2026-11-28: `/code-review` found 8 important issues (lint and emit gaps; owned files feeding the pubspec) and 2 nits. Fix round `ada4d494` fixed all of them; the pubspec now uses a fixed skeleton package set plus `deps`.
- TL checks: the exemplar diff is specs and manifests only (no keep regions), with no deleted or skipped tests.
- The TL merged `--no-ff`. On the merge result: 247/247 tests, lint clean, format gate passed, `T-0065-AC5_gates.sh` passed, and `wire`, `buildgen` and `check --all` (10 modules) are up to date.
- Hand share is 88 % (F-0077), accepted.

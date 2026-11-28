# F-0077: The settings (ST) archetype: a small managed share, an honest hand share, and two probes from a skeleton

- **Date:** 2026-11-28
- **Author:** crew: Engineer (T-0077)
- **Type:** Design record / Lesson
- **Related:** T-0077, P2-05, ADR-0018, ADR-0017, ADR-0016, ADR-0015, ADR-0013, F-0063, F-0070, F-0072, F-0074

## Summary
`mcgen gen settings_appearance --check` and `mcgen gen settings_home --check` exit 0. The `settings` archetype renders 37 and 31 files. 22 and 21 of them equal the exemplar byte for byte, and the other 15 and 10 are owned step stubs, checked only to exist. Every other `--check`, `wire --check`, `buildgen --check` and `check --all` is still clean.

- **Hand share is high: 88 %.** `tool/loc` on the committed manifests:
  - `settings_appearance`: source 582 of 660 hand, tests 657 of 742, overall 1,239 of 1,402 (88.4 %);
  - `settings_home`: source 517 of 582, tests 523 of 605, overall 1,040 of 1,187 (87.6 %).

  That is the highest of any archetype (LD 18 %, SC 61 %, DB 64 %). It is not a mistake. See section 1.
- **Keep regions: none.** Everything an ST feature does with its port is a bloc body in an owned file, and a keep region around a whole bloc would be the bloc.
- **Two throwaway modules** (`zz_st_choices`, `zz_st_index`) are specs only: the archetype's skeleton writes the rest. Both generate, go through `mcgen wire` and `mcgen buildgen`, analyse clean under `mc_analysis` and pass their BDD (4 and 3 scenarios) and architecture tests under Bazel ([T-0077-AC3_st_probe.md](../evidence/T-0077/T-0077-AC3_st_probe.md)).
- **Spec:** the core spec (navigator, l10n, BDD) plus `options`: `prefix`, `analytics_file`, `body_key`, `open_step`, `flow_state`, `pages`, `spacing`, `skeleton`, `tests`, `prose`. 11 prose slots per exemplar.

## 1. Why the hand share is 88 %
The two exemplars share a shape and almost no behaviour. What is the same:
- the barrel, the DI initializer and the navigator contract;
- the flow (an observer, the pages, which one is conditional) and its state;
- the spacing extension (ADR-0013: gaps follow the app's density);
- the ARBs, `l10n.yaml`, `pubspec.yaml`, the `.feature` files;
- nine step files: the sign-in steps, the session ending, the scroll and the open step.

What differs, and is therefore owned:
- **the bloc.** `appearance_bloc` follows `AppearanceSettings`, applies a change at once and tracks it; `settings_home_bloc` follows the session and the config, ends a session and reads a profile. They share `McBloc` and a navigator, and nothing else.
- **the pages and widgets**, **the domain** (an account reader, an about model, the tracked-settings vocabulary), **the test env** and the contract, flow-scope, architecture and unit tests.

A template for those would be a spec language for what a page does with its port (P2-09's widget model plus a port model), and two exemplars cannot reproduce that. The managed share is what is true of every settings page; the rest is the page.

## 2. What is managed, and what a new module gets
| Managed (rendered, compared byte for byte) | Owned (written once, checked to exist) |
|---|---|
| barrel, DI initializer, navigator, flow state, flow, spacing extension | analytics file (screen names, settings vocabulary), blocs, pages, widgets, domain |
| ARBs, `l10n.yaml`, `pubspec.yaml`, `.feature` files | test env, architecture, contract, flow-scope and unit tests |
| `I open ...`, sign-in (5), session ends, scroll steps | steps about the page's own controls (stubs) |

No `BUILD.bazel` and no `lib/src/di/flow_scope.dart` (ADR-0018): `mcgen wire` derives the root imports from the source, and `mcgen buildgen` the BUILD file. The pubspec carries the packages the root imports name: the archetype adds `mc_di` and `mc_monitoring` (the analytics observer), and the spec's `deps` the ports a page reads (`mc_appearance`, `mc_session`, ...).

**The skeleton** (`options.skeleton`, new modules only) writes the owned files once, so a probe is a spec alone:
- `kind: choices`: a page of choices over the app-wide appearance (`mc_appearance`): a theme mode, a density, a reduce-motion switch, each applied at once, with steps to choose and to read them (`I choose the density`, `the density is`, `the app uses the density`);
- `kind: index`: rows, each calling one navigator method, with a step per row (`<phrase> {n} time`).

It has no sync status, no save-failure banner and no account row: those are what the exemplars add by hand. The choices skeleton knows one port, the appearance's, because that is the one app-wide state port there is.

## 3. Lint covers every role
Each option the emitters read has a rejection test (`T-0077-AC3 lint rejects what each role reads`): `prefix`, `analytics_file`, `body_key`, `open_step`, `flow_state` (a name, once, at least one field), `pages` (at least one, a camelCase screen, a class, a file, no twins, a first page that is always shown, a condition that names a bool field of the state), `spacing`, the navigator (no arguments), the skeleton (a kind, known choices, rows or choices but not both, one page, the screen it tracks, a row's navigator method, no row twice) and the strings it reads, in every locale. Every Dart string literal the archetype writes comes from `dartString` (`T-0077-AC3 a string with a quote and a backslash is escaped ...`).

## 4. Pitfalls (each cost a round)
1. **`tpl` and Dart generics.** `McBloc<<<Event>>, <<State>>>` works only if the closing run is `>>>`; one `>` fewer is a parse error in the formatter, not in the template.
2. **A shared scratch directory.** Another engineer's script replaced `arb2yaml.py` with a same-named one that takes a different argument. Keep per-task scripts in a subdirectory of their own.
3. **The first page is the root.** A `when:` on it would make a flow with no page; lint refuses it.
4. **A one-page flow's observer comment says "page"**, not "pages are screens" (`flow.observer_comment`, defaulting from the page count). The exemplars differ by that word.
5. **Spacing doc comments differ by a few words** (`group` or `section`, "and row"): two prose slots, not a template change.
6. **A step's parameter list as the author broke it.** `appearance`'s `the app was asked to sign in {n} times` has a trailing comma that the formatter keeps; `step.<name>.params` carries it.
7. **An env that includes the sign-in half only when the navigator has `requestSignIn`**: `zz_st_index`'s first analysis failed on an unused `flutter_test` import and an unused `Completer`.
8. **The step names of a hyphen.** `the app-wide density is` is the file `the_appwide_density_is`; the skeleton's step is `the app uses the density`.

## 4a. Review round: what a batch of settings specs hit
Eight specs that lint clean and then broke: a non-nullable flow state field with no default; a sign-in step with no `requestSignIn` (and a `requestSignIn` that does not return `bool`); `{2} times` of an index row being a stub; a choice listed twice; rows that collide as `foo_bar` and `fooBar`; two pages with one screen constant; a widget named `Page`; and a pubspec that followed the text of owned skeleton files.
- **The last one is a rule:** nothing generated may depend on a file the module owns. `Out.texts` skips owned files, and the skeleton's packages are a fixed set per kind, checked against what it imports. A package the module's own files add later is the spec's `deps`.
- **A slot a template cannot use is an error**, like a prose slot nobody reads (`step.<name>.params`).

## 5. Not done, and why
- **`mcgen wire` does not route ST modules**: it warns and lists them unwired (T-0079 owns routing). The probes only run `wire` for the flow scope.
- **No flow-scope or contract test in the skeleton**: they read the port the page uses, so a new module writes them.
- **A sync status, a banner and an About page in the skeleton**: that is the exemplar's hand code, and a second `choices` module would copy it.

## Evidence
- `T-0077-AC1 *`, `T-0077-AC2 *`, `T-0077-AC3 *` in `tool/mcgen/test/settings_test.dart`; the whole suite is 313 mcgen tests ([T-0065-AC5_gates.md](../evidence/T-0077/T-0077-AC4_gates.md)).
- The exemplars are unchanged: 46 of 46 Bazel tests uncached for `//feature/settings/...` and `//app/...` ([T-0077-AC2_bazel_test_after.log](../evidence/T-0077/T-0077-AC2_bazel_test_after.log)); the diff is two specs and two manifests ([T-0077-AC2_exemplar_diff.txt](../evidence/T-0077/T-0077-AC2_exemplar_diff.txt)).
- Gates: [gate_test_all.log](../evidence/T-0077/gate_test_all.log) (247/247), [gate_lint.log](../evidence/T-0077/gate_lint.log), [gate_arch.log](../evidence/T-0077/gate_arch.log), [gate_rules_fork.log](../evidence/T-0077/gate_rules_fork.log).
- Hand share: `fvm dart run tool/loc/bin/loc.dart . --json out.json`, modules `settings_appearance` and `settings_home`.

## Implications / actions
- **For the TL (pending work):** wire routing for ST (T-0079); the SC and ST hand shares both wait on P2-09's widget model; a `choices` skeleton for ports other than the appearance needs a port model.
- **Prose slots are checked both ways**, as in the other archetypes: gen refuses a slot no template asks for.

# T-0087: Mass-generate packages: catalogue, `mcgen spec synth`, and the first waves

| Field | Value |
|---|---|
| Status | Done: waves 1 to 5 merged (73 generated modules; **144 packages, 84 features, 500 tests**). Generation stopped by the PO on 2026-12-04; the remaining catalogue is in P-140 and P-142 |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates |
| Branch | `fleet/T-0087-mass-package-generation` |
| Created | 2026-12-03 |
| Depends on | T-0065 to T-0080 (the generator); **the generated waves need T-0086** (the new BUILD shape and `tool/gen.sh`) |
| Related | plan 01 §6 (the 169-module catalogue); plan 02 KD2, §3 (shape profiles), §7 (batches), P2-09, P2-12; ADR-0009, ADR-0016 to ADR-0019; F-0069 to F-0080 |

## PO decision (2026-12-03)
"Fastly generate a lot of new packages, related to the project, and keep profiling Bazel." Speed and package count come first. Generated features may be plainer than the exemplars.

## Goal
Go from 69 packages to the catalogue's size quickly. One command turns a catalogue entry into a spec, and one more turns the spec into a module that builds and passes its tests.

## Scope
- **In, part 1 (tooling; start now, independent of T-0086):**
  1. **`catalogue.yaml`.** Transcribe plan 01 §6.4 (169 modules: id, path, layer, purpose, dependencies, generators, archetype and size) into a machine-readable file, with a test that it matches the plan table and the packages that already exist.
  2. **`mcgen spec synth <module>… | --group <domain group>`** (P2-09, lite). From a catalogue entry, the archetype's shape profile and a seed, write a complete `mcgen.yaml` that lints clean:
     - entities, fields, endpoints, screens, routes, l10n strings, BDD scenarios with examples;
     - names that come from the Marvel domain vocabulary of the catalogue's purpose text, never placeholder names;
     - deterministic for a given seed.

     The six feature archetypes (LD, SC, SR, FW, DB, ST) come first. IX needs an engine per module, so synthesise its spec skeleton and list those modules as needing hand work.
  3. **Fixtures for new domains.** Synthesised specs need mocked endpoints. Generate the fixture data and route manifest per domain (`utility/mc_fixtures_<domain>`): extend the existing fixture packages, or create the missing ones in the catalogue (`mc_fixtures_events`, `mc_fixtures_community`).
  4. **A wave driver:** a script that, for a list of modules, runs synth → `gen` (with analysis) → `wire` → `buildgen` → `tool/gen.sh` → build and test, and reports per module: generated, analysed, built, tests passed, LOC by class.
  5. **Prove part 1 on today's `main`**, before T-0086 lands: synthesise one module per archetype in a throwaway copy, and show that each lints, generates, analyses, builds and passes its generated tests.
- **In, part 2 (after T-0086 merges; the TL will tell you):**
  6. **Wave 1:** the remaining `universe` group features (characters, teams, locations: 13 modules) as the pilot. Record what breaks.
  7. **Waves 2+:** the remaining groups, one wave per domain group, each a separate commit series so the TL can merge wave by wave. Target for this task: at least 60 new feature modules, all building and passing their generated tests. Stop and report if a wave reveals a generator bug that needs design, rather than patching specs by hand.
- **Quality bar (lean, ADR-0015):**
  - every generated module builds, passes `spec lint`, the analyzer and its generated tests;
  - the app still builds and boots; every new flow is reachable from the catalogue screen;
  - no hand polish beyond what a module needs to compile and pass;
  - hand-written depth is not a goal of this task.
- **Out:** the utilities that are missing from the catalogue (list them for a follow-up), IX engines, the S4 synthetic workspaces (`mcgen synth`).

## Acceptance criteria
- **T-0087-AC1:** `catalogue.yaml` matches plan 01 §6.4 and the tree (test named `T-0087-AC1 …`).
- **T-0087-AC2:** `spec synth` is deterministic per seed, and its output lints clean for the six archetypes (tests named `T-0087-AC2 …`, one per archetype).
- **T-0087-AC3:** the part 1 proof: one synthesised module per archetype generates, analyses, builds and passes its tests in a throwaway copy; the log is in the evidence.
- **T-0087-AC4:** wave 1 is on the branch: every module builds and passes; `wire --check`, `buildgen --check`, `check --all`, `gen --check` and `tool/gen.sh --check` pass; the app builds for the simulator.
- **T-0087-AC5:** at least 60 new feature modules in total, with a per-wave table (modules, LOC by class, test targets, failures and their causes).
- **T-0087-AC6:** the gates pass on each wave; a finding `F-0087-*.md` records the generator bugs found, the hand work each archetype still needs, and the LOC and package totals.

## Log
- 2026-12-03: Created and dispatched (TL). Part 1 starts now; part 2 waits for T-0086.
- 2026-12-03 (Engineer, part 1):
  - **Catalogue:** `tool/mcgen/catalogue.yaml` transcribes plan 01 §6.4 (172 rows) with `tree` renames, `extras`, the groups and their wiring groups, and `resources`. `T-0087-AC1 *` passes. `tool/mcgen/mcgen.yaml` `wire.domains` gains every domain of §6.2 whose group has another name.
  - **`mcgen fixtures`:** the resources become mocked domains in their fixture packages, and the hand-written packages adopt them. On this branch there are six resources (teams, locations, creators, tickets, events, reviews), and `mc_fixtures_events` and `mc_fixtures_community` are generated whole.
  - **`mcgen spec synth`:** LD, SC, SR, FW, DB (with its owned first writes) and ST in full; IX as a skeleton. `T-0087-AC2 *` passes.
  - **The wave driver** `tool/mcgen/tool/wave.sh` and the proof `tool/mcgen/tool/T-0087-AC3_synth_probe.sh` (T-0087-AC3).
  - **AC3 proof** ([evidence](../evidence/T-0087/T-0087-AC3_synth_probe.md)): 6 modules (one per archetype) lint clean and pass 18 of 18 test targets. The sim app builds and 41 of 41 `//app/...` tests pass. One analysis action fails: `wire`'s `discovery_wiring:generated_routes_test` has an `unnecessary_import` with a form/wizard flow (F-0087 §3.11). The `--check` steps are clean.
  - **Generator bugs** (not patched: the emitters and `wire` are T-0086's) are in F-0087 §3:
    - the DB import order blocks 4 DB features;
    - `wire`'s FW route test blocks the FW waves;
    - `catalogue_test` fails with two unwired settings flows;
    - `wire` does not route ST or IX.
  - **Test changes, none weakened:**
    - `cli_test`'s "not built yet" map drops `spec synth`, which now exists;
    - the fixture-set tests of characters, comics and editorial expect the generated sets after their own;
    - the identity snapshot `favourite_invalid_kind.json` is regenerated, because its message lists the new kinds.
- 2026-12-03 (Engineer, review round): every finding of the part 1 review has a test in `tool/mcgen/test/t0087_review_test.dart` that failed before its fix.
  - A1 to A8: `catalogue list`, `wave.sh --plan` and the archetype-based IX state, the SR query, FW fields, LD image, synth write order, fixture orphans and DB `min_pure`.
  - B9 to B11 (in T-0086's area, kept small):
    - `wire`: the FW route test's import, settings routes, unique unwired notes;
    - the dashboard emitter: import order.
  - The AC3 probe now includes both settings kinds and exits 0. 7 modules lint clean, with 20 of 20 test targets; the sim app builds; 41 of 41 `//app/...` tests pass; every `--check` is clean.
  - One existing test expectation changed: `wire_test`'s ejected-module note now names the module.
- 2026-12-03 (Engineer, on T-0086): merged `origin/main` (`6de62ee4`) with no conflict; `wave.sh` follows ADR-0019's order and records the tree's size; `tool/gen` is a catalogue extra. The AC3 probe exits 0 on the new shape. All gates are green, and the 20-run flake check on the new targets passes (F-0087 §7).
- 2026-12-03 (Engineer, wave 4: account):
  - **Part A (P-139 a):** `tool/gen.sh --check --since <ref>` checks the changed packages and their dependents, and falls back to all packages on a change to the generation. Tests: `T-0087-AC4_since_*` in `tool/gen/test/since_test.dart`. `wave.sh` uses it with `--base` and runs `--check --all` once, at the end. Timings: [since_timings.md](../evidence/T-0087/since_timings.md), F-0087 §12.
  - **Part B:** 10 modules generated and wired in `account_wiring` next to the exemplars, all green ([wave4_account.md](../evidence/T-0087/wave4_account.md)). The group has no IX modules.
  - **Not generated:** the six form wizards, a generator design question (F-0087 §12).
    - `auth_sign_up`, `auth_password_reset` and `onboarding_welcome` must be reachable signed out, but every FW routes under the guarded `/me/**`.
    - `auth_reauth`, `profile_edit` and `onboarding_preferences` are not creates.
  - **One generator fix, with a test:** the settings skeleton's import order (`T-0087-AC2 ST: …`).
  - **Test changes, none weakened:**
    - the identity and platform set tests take the generated sets; the provider contract tests compare only the hand-written sets with `routes.json`;
    - the identity `favourite_invalid_kind` snapshot lists `avatar`.
- 2026-12-04 (Engineer, wave 5: commerce and discovery, the last generation wave):
  - **The wave 4 review fix:** `--since` runs `git diff --no-renames`. Test: `T-0087-AC4_since_rename`.
  - **20 modules generated and green** (F-0087 §13):
    - commerce, 10 ([wave5a_commerce.md](../evidence/T-0087/wave5a_commerce.md));
    - discovery, 10 ([wave5b_discovery.md](../evidence/T-0087/wave5b_discovery.md)).

    The step logs are in `wave5a_logs/` and `wave5b_logs/`. `store_home` and `discovery_search` are untouched.
  - **Not generated:** `store_cart` (an edit, so P-140) and `community_polls` (IX).
  - **The pause:** the WIP commit of 2026-12-03 was replaced. The branch was reset to before it (it was never pushed), and the commerce wave was rerun after the fixes below. The failing log that led to the second fix is in `wave5a_store_checkout_bdd_test.log`.
  - **Two generator fixes, each with a test that failed before it:**
    - `spec synth` refuses a resource whose entity clashes with an imported name (`Order`, from injectable), so the resource is `purchases`;
    - FW synth refuses a create example that is already a record title ("Holiday haul").
  - **`wave.sh --logs DIR`** keeps the step logs.
  - **Test changes, none weakened:**
    - the commerce set test takes the generated sets, and its section and scenario checks cover only the hand-written sets;
    - the identity `favourite_invalid_kind` snapshot lists the new kinds;
    - the LD no-image review test edits `help_glossary`'s new hint instead of adding one.
  - **Gates:** `tl_merge_gates.sh` is green ([wave5_merge_gates.txt](../evidence/T-0087/wave5_merge_gates.txt)), with 500/500 tests and a clean tree. It ran its generated-code check `--since HEAD`, because `--check --all` had passed on the same tree at the end of the discovery wave (918 s).
  - **Flake check:** 98 of 98 new and affected targets pass 20 uncached runs each ([wave5_flake_20.log](../evidence/T-0087/wave5_flake_20.log)).
  - **For T-0092's tag:** no new test runs the analyze step or `tool/gen.sh`. The new mcgen tests call `synthesise` only, and `T-0087-AC4_since_rename` runs `runGen` on a BDD-only temp checkout, as the other `since_test` tests do.
  - **After merging `origin/main` (`cb301529`: T-0090, T-0092):** `tl_merge_gates.sh` is green again on the merge ([wave5_merge_gates_after_origin.txt](../evidence/T-0087/wave5_merge_gates_after_origin.txt)).
  - **T-0092's tag check** (`T-0092-AC1_generators_tag.sh`) failed here, but not because of this branch:
    - its first check, the untagged suite with an empty pub cache, passes: 481 tests, the new ones included;
    - its second check reads `dart test --reporter json` with `2>&1`, so when the parallel analyze tests contend for the analysis lock, mcgen's stderr notice ("waiting for another analysis …") lands in the JSON stream and the parser stops (`JSONDecodeError`). It depends on timing; I did not change the script and did not retry it. Reported to the TL for T-0092.

## Merge of part 1 (TL)
- 2026-12-03: `/code-review` (medium) on `origin/main...4f381260` found 8 important issues, in `wave.sh`, the SR, FW and LD synthesisers, `spec synth`'s write order, the fixtures cleanup and the dashboard bound. The engineer had also found three generator bugs that would have blocked the waves:
  - an `unnecessary_import` in a wiring group's route test for form/wizard flows;
  - the dashboard import order;
  - `wire` not routing settings flows.

  One fix round (`1b49787b`) fixed all eleven; the nits are P-137.
- The merge was held until T-0086 landed, so the tooling adapted once. The rebase (`d8345c27`) had no conflicts; `wave.sh` follows the ADR-0019 order (gen, wire, buildgen, `tool/gen.sh`, then the checks).
- Integrity checks passed: no test removed, no `// ignore:`, the lockfiles and the patch queue unchanged, no `l10n.yaml`.
- The TL merged `--no-ff` (`4787e11f`). Gates on the merge result:
  - `rules_fork.sh check` and `tool/gen.sh --check --all` pass;
  - 249/249 with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `T-0065-AC5_gates.sh` passes (mcgen 472 tests, `tool/gen` 44), and `tool/perf` unit tests pass;
  - `wire`, `buildgen`, `check --all`, `spec lint --all`, `gen --check` and `fixtures --check` are clean;
  - the tree is clean.
- The engineer's 20-run uncached flake check on the 2 new and 4 changed test targets passed.
- The catalogue lists **89 unbuilt features**: LD 31, SC 19, FW 12, IX 9, DB 6, SR 6, ST 6.
- Part 2 starts with wave 1 (the `universe` group), per the PO's stated order. The rules migration (plan 06) stays a plan until the PO decides.
- 2026-12-03 (Engineer, wave 1 universe): 9 modules generated, lint clean, and passing (30 targets); 4 IX skipped; the gates are green; the flake check passes 32 of 32 targets over 20 runs (F-0087 §8).

## Merge of wave 1 (TL)
- 2026-12-03: wave 1 (`ffea5630`) adds 9 universe modules: `characters_powers`, `characters_appearances`, `characters_timeline`, `teams_list`, `teams_details`, `teams_roster`, `teams_builder`, `locations_list` and `locations_details`. The 4 IX modules were skipped by design.
- `/code-review` (low) on `origin/main...ffea5630`: no findings.
- Integrity checks passed:
  - no test removed;
  - `// ignore` comments appear only in generated files;
  - the lockfiles and the patch queue are unchanged;
  - no `l10n.yaml`.

  The one changed existing test (`route_spec_test.dart`, the T-0079 join test) now brings the repo's generated universe flows into its root and still asserts that a joining flow leaves no trace when removed.
- The TL merged `--no-ff` (`1f88f278`). Gates on the merge result:
  - `rules_fork.sh check` and `tool/gen.sh --check --all` (89 packages) pass;
  - **280/280** with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `T-0065-AC5_gates.sh` and `tool/perf` unit tests pass;
  - `wire`, `buildgen`, `check --all`, `spec lint --all`, `gen --check` and `fixtures --check` are clean;
  - the tree is clean.
- The engineer's 20-run uncached flake check on 32 new and affected targets passed.
- Tree after wave 1: 80 packages, 20 features. Source: 37,276 hand and 10,304 scaffold. Tests: 62,145 hand and 5,739 scaffold. About 47,500 lines are committed generated code. Each generated module adds about 480 to 625 scaffold source lines, 265 to 445 scaffold test lines and about 1,260 generated lines.
- 2026-12-03 (Engineer, wave 2 publishing): 20 modules generated, lint clean, and passing (63 targets); 1 IX skipped; two small fixes (DB section wire names in synth; catalogue_test scrolls to each tile); the gates are green (352 of 352); the flake check passes 77 of 77 targets over 20 runs (F-0087 §9).
- 2026-12-03 (Engineer, wave 2 review): wire's navigator skeletons are working defaults (sign-in through the app, targets, labelled placeholder), with a per-group T-0087-AC4 intent test; `wire --refresh-owned`; the SC favourite guards a failing navigator; waves 1 and 2 regenerated; the gates are green (352 of 352); the flake check passes 28 of 28 targets over 20 runs; the LOC gap is wave 2's fixtures commit (F-0087 §10).

## Merge of wave 2 (TL)
- 2026-12-03: wave 2 (`1ff60e77`) adds all 20 non-interactive `publishing` modules; `comics_reader` (IX) is skipped. The engineer fixed two things on the way:
  - `spec synth` used the camel-case name of a two-word dashboard section where the emitted code uses snake case (`series_progress` failed 4 of 5 scenarios);
  - the hand-written `catalogue_test` assumed every entry fits on one screen.
- `/code-review` (low) found one class of defect, also present in wave 1 on `main`: `wire`'s navigator skeletons shipped as stubs in live routes. `requestSignIn()` threw `UnimplementedError` and `open*` intents had empty bodies. The reviewer read the app, the wiring group and one module; the other 19 modules come from the same templates and were not read.
- Fix round (`b4a06686`), in the generator:
  - `requestSignIn` calls the app's sign-in flow;
  - `open<X>(id)` pushes the generated details route for that id type, else an existing route, else the placeholder labelled with the intent;
  - every group's generated route test calls every intent and checks that the router moved (`T-0087-AC4 …`);
  - `mcgen wire --refresh-owned` rewrites a navigator only when its hash still matches wire's first write; the 29 navigators of both waves were regenerated;
  - the SC favourite toggle guards a failing sign-in (the exemplars are kept byte for byte).
- TL spot check: no `UnimplementedError` and no empty body is left in `app/wiring/*/lib/src/navigators/`; the exemplar navigators and modules are unchanged.
- Integrity checks passed: no test removed or skipped; the lockfiles and the patch queue unchanged; no `l10n.yaml`.
- The TL merged `--no-ff` (`54ada186`). Gates on the merge result:
  - `rules_fork.sh check` and `tool/gen.sh --check --all` pass;
  - **352/352** with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `T-0065-AC5_gates.sh` and `tool/perf` unit tests pass;
  - `wire`, `buildgen`, `check --all`, `spec lint --all`, `gen --check` and `fixtures --check` are clean;
  - the tree is clean.
- The engineer's flake checks (77 targets for the wave, 28 for the fix round, 20 uncached runs each) passed.
- Tree after wave 2: 100 packages, 40 features. Source: 43,119 hand and 22,417 scaffold. Tests: 62,533 hand and 13,786 scaffold. About 72,300 lines are committed generated code.
- **LOC note:** `tool/loc` counts `mcgen fixtures` output as hand-written (no manifest); 4,382 of the hand lines are generated fixture domains. Use each wave's "after" figure for the growth series. Filed in P-139.
- 2026-12-03 (Engineer, wave 3 chronicle and library): 14 modules generated, lint clean, and passing; 3 IX skipped; tool/loc counts mcgen fixtures output as generated.fixtures; wave reports carry step times; two small generator fixes (DB owned imports, intent-test dart:async); the gates are green (403 of 403); the flake check passes 65 of 65 targets over 20 runs (F-0087 §11).

## Merge of wave 3 (TL)
- 2026-12-03: wave 3 (`2400a683`) adds 14 modules:
  - 7 in `chronicle`: `events_list`, `events_details`, `events_search`, `events_chronology`, `events_participants`, `news_feed`, `news_article`;
  - 7 in `library`: `library_favourites`, `library_reading_lists`, `library_collections`, `library_collection_stats`, `library_history`, `offline_downloads`, `insights_reading_stats`.

  Skipped (IX): `events_crossover_map`, `trivia_daily`, `timelines_explorer`.
- Also in the wave:
  - `tool/loc` has a class for `mcgen fixtures` output (P-139 b done);
  - `wave.sh` records per-step wall-clock times;
  - events and news lists open their details modules.
- Two generator fixes with tests: the import order in the dashboard's owned files, and an unused `dart:async` in a group's intent test.
- `/code-review` (low): no findings.
- Integrity checks passed: no stub navigators, no test removed or skipped, the lockfiles and patch queue unchanged, no `l10n.yaml`. The two changed `tool/loc` expectations only gain the new `fixtures` key.
- The TL merged `--no-ff` (`3179805c`). Gates on the merge result:
  - `rules_fork.sh check` and `tool/gen.sh --check --all` (616 s) pass;
  - **403/403** with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `T-0065-AC5_gates.sh`, the `tool/perf` unit tests and the `tool/loc` tests pass;
  - `wire`, `buildgen`, `check --all`, `spec lint --all`, `gen --check` and `fixtures --check` are clean;
  - the tree is clean.
- The engineer's 20-run uncached flake check on 65 targets passed.
- Tree after wave 3, with the corrected LOC classes: 114 packages, 54 features. Source: 33,646 hand and 30,290 scaffold. Tests: 64,450 hand and 19,363 scaffold. About 104,000 lines are committed generated code, 15,340 of them generated fixtures.
- Wave step times (14 modules, shared machine): gen with analysis 160 s, `tool/gen.sh` 87 s, `--check` on the wave 206 s, `--check --all` 620 s.

## Merge of wave 4 (TL)
- 2026-12-03: wave 4 (`d135696c`) adds 10 `account` modules: `profile_overview`, `profile_avatar_picker`, `profile_achievements`, `settings_accessibility`, `settings_notifications`, `settings_language`, `settings_privacy`, `developer_menu`, `developer_feature_flags` and `developer_network_inspector`. The three exemplars are untouched.
- **Six form flows were not generated, by design** (the engineer stopped, as instructed):
  - `auth_sign_up`, `auth_password_reset` and `onboarding_welcome` must be reachable signed out, but `wire` routes every form wizard under `/me/<module>` behind the sign-in guard, and the skeleton stops without a session;
  - `auth_reauth`, `profile_edit` and `onboarding_preferences` are a confirm step or an edit of an existing record, and the archetype only creates a new record.

  The archetype needs a "no session" option and an "edit one record" mode. Filed as P-140.
- Part A: `tool/gen.sh --check --since <ref>` checks the changed packages plus their dependents and falls back to everything on a tool, toolchain or lock change. Timings on a busy machine: nothing changed 4 s; one feature 101 s (4 packages); a fixture package 415 s (51); `mc_prelude` 561 s (91); `--all` 619 s (123).
- One generator fix with a test: the settings skeleton's import order (the third emitter with this bug).
- `/code-review` (low): one important finding. `--check --since` runs `git diff --name-only` with rename detection, so the package a file moved **out of** is never selected. It does not gate this merge (the merge gate runs `--check --all`); the fix (`--no-renames`, with a test) is the first step of wave 5.
- Integrity checks passed:
  - no stub navigators, no test removed or skipped;
  - the lockfiles and patch queue unchanged; no `l10n.yaml`;
  - the two `provider_contract_test`s now compare the hand-written sets with the hand-written manifest; the generated sets have their own manifest and `fixtures --check`.
- The TL merged `--no-ff` (`8985358a`). Gates on the merge result:
  - `rules_fork.sh check` and `tool/gen.sh --check --all` (665 s) pass;
  - **429/429** with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - `T-0065-AC5_gates.sh`, the `tool/perf` unit tests and the `tool/loc` tests pass;
  - `wire`, `buildgen`, `check --all`, `spec lint --all`, `gen --check` and `fixtures --check` are clean;
  - the tree is clean.
- The engineer's 20-run uncached flake check on 39 targets passed.
- Noted for the PO or a later task: the developer menu, feature flags and network inspector are public routes in every build, with no debug-only gate (P-140).

## Merge of wave 5 (TL), and the end of the task
- 2026-12-04: wave 5 (`b7b1e5d1`) adds 20 modules:
  - 10 in `commerce`: `store_catalog`, `store_product_details`, `store_checkout`, `store_orders`, `store_order_details`, `store_promotions`, `community_reviews`, `community_review_compose`, `community_comments`, `community_leaderboard`;
  - 10 in `discovery`: `discovery_home`, `discovery_explore`, `discovery_trending`, `discovery_recommendations`, `notifications_inbox`, `notifications_details`, `help_center`, `help_contact`, `help_glossary`, `system_status`.

  Not generated: `store_cart` (edits an existing record, P-140) and `community_polls` (IX). The exemplars `store_home` and `discovery_search` are untouched.
- The wave 4 review fix is in (`--check --since` uses `--no-renames`).
- Two generator fixes with tests: `spec synth` refuses a resource whose class name an imported library already uses (`Order` against injectable's `@Order`), and a form example that the fixture data already contains.
- `/code-review` (low): one unconfirmed nit (`wave.sh --copy --logs` with a relative directory). The reviewer read the tool changes and sampled the generated modules.
- Integrity checks passed: no stub navigators, no test removed or skipped, the lockfiles and patch queue unchanged, no `l10n.yaml`.
- The TL merged `--no-ff` (`19eec4f3`). `tool/checks/tl_merge_gates.sh` on the merge result: every gate passes, with `tool/gen.sh --check --all` (868 s) and **500/500** tests; the tree is clean.
- The engineer's 20-run uncached flake check on 98 targets passed.
- **Final tree:** 144 packages, 84 features (11 hand-built exemplars, 73 generated). Source: 36,827 hand and 44,704 scaffold. Tests: 66,597 hand and 29,296 scaffold. Committed generated code is about 140,000 lines, 23,157 of them generated fixtures.
- **Not built, by the PO's decision to stop generating:**
  - 8 form flows that the archetype cannot express: P-140's six, plus `store_cart`, and `help_contact` if it must work signed out;
  - 13 interactive modules that need hand-written engines.
- Limits of the generated modules, filed as P-142:
  - every section-detail page has a favourite toggle, whatever it shows;
  - the generated orders list and notifications inbox read public routes, outside the sign-in guard.

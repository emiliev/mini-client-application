# F-0087: Mass generation from the catalogue: `spec synth`, generated fixtures, and what still blocks which modules

- **Date:** 2026-12-03
- **Author:** crew: Engineer (T-0087)
- **Type:** Design record / Lesson
- **Related:** T-0087, plan 01 §6.4, plan 02 KD2, KD10, §3, P2-09, P2-12; ADR-0009, ADR-0015 to ADR-0019; F-0069, F-0072 to F-0080
- **Status:** part 1 (tooling and the proof). Part 2 (the waves, after T-0086) adds the per-wave table, the LOC and package totals.

## Summary
- **`tool/mcgen/catalogue.yaml`** is plan 01 §6.4 as data: 172 rows (169 modules and 3 tooling packages), every column, plus a `tree` path where the repo renamed a module (`auth_signin`, `tool/loc`, `tool/mcgen`), the packages the plan does not list (`extras`), the domain groups and their wiring groups. `test/catalogue_test.dart` (T-0087-AC1) compares it with the plan's table cell by cell and with the tree.
- **Resources.** The catalogue also lists backend collections (`resources`): nouns in English and German, a title field, two word lists whose pairs are the record titles, an image field, typed fields with their value ranges, a favourite kind, and an optional create request. One entry feeds both sides:
  - `mcgen fixtures` turns it into a mocked domain in its fixture package;
  - `mcgen spec synth` writes the DTOs, steps and scenario examples of every feature over it.

  So a feature and its fixture agree by construction, and a scenario asserts titles written in its spec that the fixture's data table holds (plan 02 C8).
- **`mcgen spec synth <module>… | --group <group>`** writes a complete `mcgen.yaml` for LD, SC, SR, FW, DB and ST features, and a spec skeleton for IX. Each archetype's synthesiser is the shape of that archetype's probe (`tool/mcgen/test/fixtures/zz_*`), which the archetype's templates and skeleton cover without a hand-written file. DB has no skeleton (F-0076 §5), so its synthesiser writes the owned first writes too.
- **Proof (T-0087-AC3):** in a throwaway copy, one synthesised module per archetype (LD, SC, SR, FW, DB, and both ST kinds) generates, analyses, lints clean and passes its tests (20 of 20 targets). The sim app builds, and 41 of 41 `//app/...` tests pass, `catalogue_test` opening every new flow included. The IX skeleton is reported as hand work. Every `--check` step is clean, and the script exits 0 ([evidence](../evidence/T-0087/T-0087-AC3_synth_probe.md)).

## 1. What a synthesised spec is, per archetype
| Archetype | Module (proof) | Spec | Scenarios | What is real | What is plain |
|---|---|---|---|---|---|
| LD | `teams_list` | 170 lines | 8 (one outline) | paging, preview, hand-over, Retry, empty, German | one action, no filter, no preview section |
| SC | `teams_details` | 139 lines | 6 or 7 | load by id, not found, Retry, the favourite (sign-in, cancel, two pages), German | no hand-over, no related section, no cover |
| SR | `creators_search` | 195 lines | 8 | prefix search, paging, a sort facet, recent searches, double tap, Retry | one facet (sort) |
| FW | `help_contact` | 214 lines | 8 | one step per text field and a review, one POST pinned to the session, server refusal back to step 1, double tap, session ended | text fields only (the skeleton's limit, F-0075 §5) |
| DB | `profile_overview` | 188 lines + 12 owned files | 5 | independent sections, a failing section and its Retry, a tap's hand-over and its analytics, an empty section, German | list sections only: no session section, no detail page, no flag |
| ST | `settings_privacy`, `settings_accessibility` | 80 and 83 lines | 3 | an index whose rows hand over, or the app-wide appearance's choices | no sync status, no About (F-0077 §5) |
| IX | `characters_compare` | 97 lines | 1 | every role the templates read, named after the module | the engine and its pages are hand work |

- **Names** come from the module (`TeamsList`, l10n keys `teamsList…`), the resource's nouns (`Team`, `TeamId`, `TeamDto`, `TeamEmblemDto`), and the catalogue's title hints. Strings are English and German from the nouns; `en_XA` is pseudo-translated by gen.
- **The seed** varies what a module may vary without changing what it is: the records the scenarios tap, the page size (LD, SR), optional scenarios and strings. The default seed is the module's own stream of the global seed, so re-synthesising without `--seed` is byte-identical (`T-0087-AC2 *`).

## 2. Generated fixtures (`mcgen fixtures`)
- **Per resource:** `utility/<package>/lib/src/generated/<resource>.dart`. It holds a record class, the records as a `const` table (64 to 192 records), the list handler (paged, `<title>StartsWith`, `orderBy`), the detail handler (404 `<item>_not_found`), the create handler when there is one (401, 400 per field, 400 `duplicate_<title>`, 201 `{id}`), the domain with its scenarios (`<name>.empty`, `<name>.server_error`), and its fixture sets.
- **Per package:** `lib/src/generated/generated.dart` (exports, and `<short>GeneratedFixtureSets`) and `fixtures/generated_routes.json`.
- **A hand-written package takes them in, idempotently** (`adopt.dart`; `--check` reports a missing piece):
  - its barrel exports `generated.dart`;
  - its `<short>FixtureSets` spreads the generated sets, so one map per package still registers everything;
  - `CONTRACT.md` gets a generated section between markers, so "every set is documented" holds;
  - `mc_fixtures_identity` accepts the generated favourite kinds.
- **A catalogue fixture package the tree lacks is generated whole:** pubspec, BUILD, barrel, fixture sets, CONTRACT.md and `test/generated_domains_test.dart`. This made `mc_fixtures_events` (U42) and `mc_fixtures_community` (U46). A generated package's pubspec starts with `# Generated by \`mcgen fixtures\``.
- **Never over a hand-written route.** The router refuses a duplicate or an ambiguous route at run time. `mcgen fixtures` therefore reads every hand-written `fixtures/routes.json` and fails when a resource would serve one of them (`T-0087 fixtures: a resource never takes a route …`). This is why `series` cannot simply be a resource: `GET /v1/series/:id` belongs to `mc_fixtures_comics`.
- **No backend seed reaches generated data.** Values come from a hash of the resource, the record and the field, so the data table is the contract.

## 3. Generator bugs and limits found
Items 1, 4, 10 and 11 were fixed in the review round (TL, at T-0087's part 1 review), each with a test in `tool/mcgen/test/t0087_review_test.dart`; the rest are handled in `spec synth` or are limits.
1. **DB templates misorder the module's own imports** when the module name sorts before `mc_` (`directives_ordering` in `di_initializer.dart` and `<prefix>_section_bloc.dart`). The exemplar and the probes (`store_home`, `zz_db_*`) all sort after `mc_`, so nothing caught it. It blocks 4 of the 6 unbuilt DB features: `library_collection_stats`, `discovery_home`, `discovery_explore` and `insights_reading_stats`. **Fixed (review round):** `sortPackageImports` (`emit/feature_dashboard/text.dart`) sorts each run of package imports, multi-line ones included, in `_di` (`flow.dart`), `_base` and `_detailBloc` (`blocs.dart`). `store_home` still round-trips byte for byte.
2. **The DB pubspec template writes `description:` unquoted.** A description with `: ` is then a YAML error in the module's pubspec. `spec synth` writes no `: ` or ` #` in any description.
3. **The FW skeleton derives the fixture package from the fixture-set name.** `<p>.<set>` means `package:mc_fixtures_<p>` and `<p>FixtureSets`. Generated sets are therefore named `<package short>.<resource>` (`editorial.tickets`), and the package map includes them.
4. **`wire` routes no settings and no interactive flow** (F-0074 §4, F-0077 §5). A synthesised ST module builds and passes its tests, but `/catalogue` lists it as not wired and cannot open it. The quality bar "every new flow is reachable from the catalogue screen" holds for LD, SC, SR, FW and DB only, until `wire` routes settings. **Fixed (review round):** `wire` routes a settings flow as a plain route built from its navigator, as it routes dashboards (`routedArchetypes` and `WiredFlow` in `wire/groups.dart`); both settings modules open from `/catalogue`. IX stays unrouted.
5. **An SR results page must fill the screen.** If it does not, the paging kit loads the next page by itself, and "scrolling loads the next page once" counts 2 requests. The synthesiser picks a two-letter query that several first words share and a page of 20 or 24, so the query matches more records than a page holds.
6. **`gen` analyses only managed files and the files it wrote** (F-0080). The DB owned first writes come from `spec synth`, so `gen` does not analyse them. `spec synth` formats them, and the wave's `bazel build --config=lint` checks them.
7. **An LD outline taps a record of the first row.** A later record is off screen and the tap misses.
8. **The DB step `the sections are {..}` splits its argument on commas**, so a section label has none (`spec synth` refuses one).
9. **The analysis in a copy of the tree** needs `.dart_tool/package_graph.json` as well as `package_config.json` (`canAnalyze`); without it, `gen` silently skips the analysis.
10. **`//app/mini_client:catalogue_test` fails with two unwired flows of one archetype.** It finds an unwired entry's reason with `find.text(reason)` and `findsOneWidget`, and two settings modules share the reason (`not wired: wire cannot route a "settings" flow yet ...`). In a copy with `settings_accessibility` and `settings_privacy`, the test failed for both; every wired flow opened. **Fixed (review round):** an unwired entry's note names its module (`<module> is not wired: <reason>`, `wire/app.dart`), so notes are unique.
11. **`wire`'s generated route test of a hand-written group fails the lint gate when the group has a form/wizard flow.** `app/wiring/discovery_wiring/test/generated_routes_test.dart` imports both the barrel and `src/routes/discovery_generated_routes.dart`, and the analyzer reports `unnecessary_import` (an info, which `--fatal-infos` fails). The universe and publishing groups (LD, SC, SR) do not have the problem. In the AC3 copy, all 41 `//app/...` tests pass and the sim app builds; only this analysis action fails. Every one of the 12 FW features joins a hand-written group (catalogue `wiring_groups`), **Fixed (review round):** with the barrel imported (a result flow), the test no longer imports the routes library (`emitFlowExtras` in `wire/groups.dart`).

## 4. What each archetype still needs by hand
- **LD, SC, SR, FW, ST:** nothing for a synthesised module: the archetype's templates and skeleton write every file.
- **DB:** nothing for list sections: `spec synth` writes the owned domain (plain models over `Dio`, no JSON codegen), the section frame, one carousel widget per section, the test env and the hand-over step. A session section, a detail page or a flag would need the store exemplar's hand code.
- **IX:** the engine, the domain, the setup bloc, the pages and painters, the test env and every step (F-0078). `spec synth` writes the spec skeleton and lists that work.

## 5. Which catalogue features cannot be synthesised yet, and why
Of 100 features, 11 are built; 89 are not.

| Archetype | Unbuilt | Synthesisable once their resource and hints are in the catalogue | Blocked |
|---|---|---|---|
| LD | 31 | 31 | none; `comics_list` and `series_*` need resource paths that avoid the comics fixture's routes (`/v1/comics`, `/v1/series/:id`), or the hand-written comics domain as an `existing` resource (not built yet) |
| SC | 19 | 19 | none (each needs a `favourite_kind`) |
| SR | 6 | 6 | none (each resource needs first words that share a two-letter start, §3.5) |
| FW | 12 | 12 | none for text-only forms; a choice, a picked list or edit mode is hand work (F-0075 §5) |
| DB | 6 | 6 | none since the review round (§3.1) |
| ST | 6 | 6 | none since the review round (§3.4) |
| IX | 9 | 0 | the engine (§4) |

**Missing utilities.** `mc_cache`, `mc_offline`, `mc_ds_markup` and `mc_design_system` (U12, U13, U36, U37) are not built. No synthesised module depends on them, so the features that should use them (`offline_downloads`, `library_collections`, `news_article`, `help_center`, `help_glossary`) are synthesised plainer, without them.

## Evidence
- `T-0087-AC1 *` in `tool/mcgen/test/catalogue_test.dart`.
- `T-0087-AC2 *` in `tool/mcgen/test/spec_synth_test.dart`.
- `T-0087 fixtures: *` in `tool/mcgen/test/fixtures_gen_test.dart`.
- `generated_domains_test` in `utility/mc_fixtures_events` and `utility/mc_fixtures_community`.
- [T-0087-AC3_synth_probe.md](../evidence/T-0087/T-0087-AC3_synth_probe.md): the wave driver in a throwaway copy.

## 6. Review round (TL, part 1)
- `mcgen catalogue list [--group <g>] [--unbuilt]` lists the features as `<module> <archetype> <tree path>`, so the wave driver no longer reads `catalogue.yaml` with a regex. That regex missed the `tree:` renames, and `--group account` planned `auth_sign_in`.
- `wave.sh --plan` lists what a wave would do and writes nothing. An IX module is hand work by its archetype, also when its spec exists from an earlier run.
- `spec synth` refuses, with a `SynthError`:
  - an SR resource with no two-letter first token (the query never holds a space);
  - FW `synth.fields` that leave out a create field;
  - an LD resource with no image.

  It formats the owned files before writing anything, writes the spec last, and exits 1 on a formatter or file failure.
- The DB `min_pure` is the pure-file count less one (`dbPureFiles`: 4 × N + 7).
- `mcgen fixtures` deletes, and `--check` reports, the generated files no resource renders any more.

## 7. On top of T-0086 (committed generated code, ADR-0019)
- **The merge with T-0086 had no conflict.** The three generator fixes of §3 (route-test import, dashboard import order, settings routes) survive it, and T-0086's BUILD shape is kept. Nothing T-0087 writes needed converting:
  - The fixture packages have no generator input. Their generated domains are hand-shaped Dart under `lib/src/generated/` (no `.g.dart`, `.freezed.dart` or `lib/src/l10n/` names), so `tool/gen.sh` never takes them for its outputs. `tool/gen.sh --check --all` is clean on 80 packages.
  - The two generated packages already have T-0086's utility shape (`glob(["lib/**/*.dart"])`, no codegen rule).
  - Synthesised modules get T-0086's shape from the archetypes' bricks and buildgen: `l10n.gen.yaml`, `mc_bdd_tests`, committed outputs.
- **The wave's order** is ADR-0019's: `mcgen gen` (which runs `tool/gen.sh` on each module it writes), `wire`, `buildgen`, then `tool/gen.sh` on the modules and every wiring group, because `wire` rewrites their routes and DI. It ends with `tool/gen.sh --check` on those packages and `--check --all` once.
- **What made synthesis harder:** nothing in the spec synth. Three smaller points:
  - `tool/loc` reports generated LOC only as tree totals, not per module, so the wave report gives it per tree.
  - The catalogue test had to learn the new `tool/gen` package (an `extras` row).
  - Each new module now costs the generators once in `gen`'s analysis overlay and once more in `tool/gen.sh` (counts of steps, not times).
- **Proof on the new shape (T-0087-AC3):**
  - 7 modules lint clean and pass 20 of 20 targets;
  - the sim app builds, and 41 of 41 `//app/...` tests pass;
  - `tool/gen.sh --check` passes on the 14 changed packages and `--check --all` on the tree;
  - the tree after the wave has 78 packages ([evidence](../evidence/T-0087/T-0087-AC3_synth_probe.md)).
- **Flake check:** the new and changed fixture test targets pass 20 uncached runs each ([T-0087-flake_20.log](../evidence/T-0087/T-0087-flake_20.log)).
- **The baseline the waves start from** (TL, clean builds on this Mac after T-0086):

  | Build | After T-0086 | Before |
  |---|---|---|
  | sim app | 43.9 s, 4.1 GiB | 74.1 s, 13.9 GiB |
  | test build | 116 s, 10.9 GiB | 157 s, 21.2 GiB |

  `wave.sh` records each wave's package count and LOC by class (`tool/loc`), so profiling campaign 2 can relate them.

## 8. Wave 1: universe
- **9 of 13 modules generated** ([report](../evidence/T-0087/wave1_universe.md)): characters_powers, characters_appearances, characters_timeline, teams_list, teams_details, teams_roster, teams_builder, locations_list and locations_details. All lint clean and pass their tests (30 targets). The 4 interactive features (characters_relationships, characters_gallery, characters_compare, locations_map) are skipped: their engines are hand work.
- **New resources:** powers, moments and appearances (`mc_fixtures_characters`), plus a create request on teams.
- **The tree, before and after (tool/loc):**
  - packages: 71 → 80;
  - source: scaffold 5,133 → 10,304, hand 36,798 → 37,276;
  - test scaffold: 2,269 → 5,739;
  - generated: freezed +7,293, l10n +1,263, BDD +1,002, retrofit +894, injectable +476, json +218, go_router +216.
- **The generator got nothing wrong.** One test had to change: the T-0079 join test assumed the repo's universe group had no generated flows. Its root now brings the repo's generated universe flows along, and its barrel check matches the probe's route among them.
- **Flake check:** 32 of 32 new targets pass 20 uncached runs each ([wave1_flake_20.log](../evidence/T-0087/wave1_flake_20.log)).
- **Growth point 1** (TL, clean builds, three repeats each, AC power, the same harness), going from 71 to 80 packages:

  | Build | Time | Peak memory |
  |---|---|---|
  | sim app | 43.9 → 45.2 s | flat, 4.0 GiB |
  | device framework | 17.4 → 18.5 s | flat, 2.2 GiB |
  | test build | 116.4 → 117.0 s | flat, 10.9 GiB |
  | lint | 61.5 → 71.2 s | flat, 10.3 GiB |

## 9. Wave 2: publishing
- **All 20 non-interactive modules generated**: comics ×7, series ×5, creators ×4, stories ×4. Each lints clean and passes its tests (63 targets). `comics_reader` (IX) is skipped.
- **Reports:**
  - [the generation run](../evidence/T-0087/wave2_publishing.md): the tree before and after, and its two failures, since fixed;
  - [the verification run on the committed tree](../evidence/T-0087/wave2_publishing_verify.md): every step passes.
- **New resources:** issues, releases, comic_filters (with a create request), runs, stories and arcs, all in `mc_fixtures_comics`.
  - "Series" is the resource `runs`, because `GET /v1/series/:id` belongs to the hand-written comics domain (§2).
  - The SR resources have three first words with a common start, so a query matches 36 records.
- **The tree (tool/loc):**
  - packages: 80 → 100 (features 20 → 40);
  - source: scaffold 10,304 → 22,417, hand 41,660 → 43,119;
  - test scaffold: 5,739 → 13,786;
  - generated: freezed +15,982, l10n +2,930, BDD +2,332, retrofit +1,612, injectable +1,049, go_router +477, json +442.
- **What the generator got wrong (both fixed, small and local):**
  1. **A two-word DB section** (`continueReading`) is `continue_reading` in the managed analytics enum and in the section keys. The synthesised scenarios and test env named it in camel case, so `series_progress`'s steps found no section. `spec synth` now uses the wire name. Test: `T-0087-AC2 DB: a two-word section is named by its wire name …`.
  2. **`//app/mini_client:catalogue_test` assumed every entry fits on one screen.** With 29 entries the lazy list builds only those near the screen, so the off-screen tiles were missing. Each test now scrolls to its tile first (`showTile`); nothing it asserts changed.
- **Flake check:** 77 of 77 new and affected targets pass 20 uncached runs each ([wave2_flake_20.log](../evidence/T-0087/wave2_flake_20.log)).

## 10. Wave 2 review: navigators that work without hand work
- **The defect:** `wire` wrote navigator skeletons once, for a human to fill in: `requestSignIn` threw, and `open*` had empty bodies. Mass-generated modules are never filled in, so they shipped as stubs in live routes. A signed-out user's favourite tap ended in an exception, and taps on list rows did nothing.
- **The fix in `wire`** (`wire/groups.dart`; `mc_session` dependency in `wire/wire.dart`):
  - `requestSignIn` calls `requestAppSignIn` with the `SessionReader` from DI, as the hand-written navigators do. The purpose is favourites for SC and appearance sync for ST.
  - `open<X>(<X>Id)` pushes the location of a routed section-detail flow that opens by that id, preferring a `*_details` module (`intentTargets`). Otherwise it pushes an `AppLocations` route. Otherwise it pushes the placeholder labelled with the intent's name (`AppLocations.placeholder(id, label:)`, a new optional query parameter of the app's placeholder route).
  - A navigator never has an empty body or a throw.
  - Each wiring group's generated route test calls every intent of every generated navigator and checks where the router went (`T-0087-AC4 every intent of <module>'s navigator pushes a route`).
- **Regeneration:** `mcgen wire --refresh-owned` rewrites an owned skeleton whose hash is still its first write's, and records the new hash. An edited one is left alone. All 29 generated navigator files of waves 1 and 2 were unedited and rewritten; the hand-written navigators of the exemplar groups are untouched.
- **Targets:**
  - `teams_list` opens `teams_details`, `creators_*` open `creators_details`, `series_*` open `series_details` (resource `runs`), and `stories_*` open `stories_details`.
  - `comics_list`, `comics_search`, `series_issues` and `creators_bibliography` (resource `issues`) open `comics_cast`, the first SC module over issues, rather than the exemplar `comics_details`. The exemplar reads the hand-written comics domain, whose ids are not the generated issues' ids, so it would show "not found".
  - Releases, arcs, appearances and every argument-less settings row open the labelled placeholder. So does `locations_list`, when no details module is wired with it.
- **The SC favourite** of a generated module catches a failing `requestSignIn` (`_signIn`): it reports it with `addError`, which `McBloc.onError` sends to monitoring, and counts it as not signed in, so the toggle never stays in `signingIn`. The exemplars have the same unguarded call. Their hand-written navigators never throw (`requestAppSignIn` answers false when it cannot show the screen), so they are kept byte for byte through a `guard` flag that is off for exemplars.
- **LOC series:** wave 1 ended at source hand 37,276, and wave 2 started at 41,660. Both are right.
  - The +4,384 lines are the six generated fixture domains of wave 2's catalogue commit (`mc_fixtures_comics` 2,405 → 6,787 hand), plus 2 lines of the identity favourite kinds. The wave driver measures "before" when it starts, after that commit.
  - Measured with `tool/loc` on `ffea5630`, `2f49ecff` and `a5324682`.
  - Wave 1's "before" (36,798) is likewise after its own fixtures commit.
  - **For the growth series, use the "after" of each wave:** after wave 1 37,276, after wave 2 43,119.
  - `tool/loc` counts `mcgen fixtures` output as hand-written, because it has no manifest. Follow-up: a manifest, or a generated class for it.

## 11. Wave 3: chronicle and library
- **Growth point 2** (TL, clean builds, three repeats each, AC power, quiet machine), going from 71 to 80 to 100 packages:

  | Build | Time | Peak memory |
  |---|---|---|
  | sim app | 43.9 → 45.2 → 50.8 s | 4.1 → 4.0 → 4.0 GiB |
  | device framework | 17.4 → 18.5 → 19.8 s | |
  | tests | 116.4 → 117.0 → 143.9 s | 10.9 GiB throughout |
  | lint | 61.5 → 71.2 → 90.2 s | about 10.4 GiB throughout |

  Lint and the capped test build grow about linearly with the package count, the app builds much more slowly, and memory stays flat.
- **14 modules generated, all green.** Chronicle has 7: events ×5, news ×2; `events_crossover_map`, `trivia_daily` and `timelines_explorer` (IX) are skipped. Library has 7: library ×5, offline ×1, insights ×1.
- **Reports:**
  - [wave3a_chronicle.md](../evidence/T-0087/wave3a_chronicle.md);
  - [wave3b_library.md](../evidence/T-0087/wave3b_library.md), the first run, with the two failures below;
  - [wave3b_library_rerun.md](../evidence/T-0087/wave3b_library_rerun.md);
  - [wave3_verify.md](../evidence/T-0087/wave3_verify.md): all 14 modules on the committed tree, every step passing, with the wall-clock time of each step.
- **New resources:** articles in `mc_fixtures_editorial`; favourites, shelves, volumes, visits and downloads in `mc_fixtures_library`. Both packages now depend on `mc_media` for the records' images (pubspec and BUILD). The events resource got first words with a common start, for the search.
- **Intent targets (P-139 d):**
  - every events list and search opens `events_details`, and `news_feed` opens `news_article`;
  - the library lists have no details modules, so they open the labelled placeholder.
- **tool/loc (P-139 b):** a file whose first line is the `mcgen fixtures` header counts as generated (`generated.fixtures`), not as hand-written source. Test: `T-0087 a file with the mcgen fixtures header …` in `tool/loc/test/loc_test.dart`.
- **The tree, before and after wave 3** (`tool/loc` with the new class; "before" is `origin/main` `241eaadc`):

  | class | before | after |
  |---|---|---|
  | packages | 100 (40 features) | 114 (54 features) |
  | source hand / scaffold | 31,867 / 22,505 | 33,646 / 30,290 |
  | test hand / scaffold | 63,344 / 13,786 | 64,450 / 19,363 |
  | generated freezed | 41,484 | 52,313 |
  | generated BDD | 14,523 | 16,171 |
  | generated fixtures | 11,626 | 15,340 |
  | generated l10n | 7,667 | 9,614 |
  | generated retrofit | 3,695 | 4,686 |
  | generated injectable | 2,329 | 3,086 |
  | generated json | 1,441 | 1,738 |
  | generated go_router | 1,200 | 1,526 |

  With the new class, the source hand-written number at `origin/main` is 31,867, against 43,119 counted the old way after wave 2. The difference is the generated fixtures, plus their generated tests, which now count as generated.
- **Where a wave spends its time** (wall clock, not a quiet machine; the 14-module verification run):

  | step | seconds |
  |---|---|
  | `spec synth` | 13 |
  | `gen` with analysis | 160 |
  | `wire` | 2 |
  | `buildgen` | 2 |
  | `tool/gen.sh` on 21 packages | 87 |
  | Bazel lint, tests, sim app, `//app/...` | 13 (warm cache) |
  | `tool/gen.sh --check` on the wave's packages | 206 |
  | `tool/gen.sh --check --all` | 620 |

  In the generation runs, `gen` took 137 to 138 s and `tool/gen.sh` 147 s for 7 modules, and `--check --all` took 568 to 624 s. The checks of committed generated code dominate a wave.
- **What the generator got wrong (fixed, small and local):**
  1. **The DB owned first writes** (from `spec synth`) imported the module after the `mc_*` packages when its name sorts before `mc_` (`library_collection_stats`, `insights_reading_stats`). This is the same bug the managed templates had in §3.1. The owned writes are now sorted too. Test: `T-0087-AC2 DB: the owned first writes …`.
  2. **The generated intent test** imported `dart:async` in a group whose navigators only open things (`library_wiring`), and `unawaited` was unused there. Test: `T-0087-AC4 a group whose generated navigators only open things …`.
- **Flake check:** 65 of 65 new and affected targets pass 20 uncached runs each ([wave3_flake_20.log](../evidence/T-0087/wave3_flake_20.log)).

## 12. Wave 4: account, and `tool/gen.sh --check --since` (P-139 a)
- **Growth point 3** (TL, clean builds, three repeats each, AC power, quiet machine), going from 71 to 80 to 100 to 114 packages:

  | Build | Time | Peak memory |
  |---|---|---|
  | sim app | 43.9 → 45.2 → 50.8 → 55.0 s | 4.1 GiB, unchanged |
  | device framework | 17.4 → 18.5 → 19.8 → 21.1 s | 2.3 GiB, unchanged |
  | tests | 116.4 → 117.0 → 143.9 → 145.1 s | 10.6 GiB, unchanged |
  | lint | 61.5 → 71.2 → 90.2 → 98.6 s | 10.7 GiB, unchanged |

  From 100 to 114 packages, lint grows by about 0.6 s per package, the sim app by about 0.3 s, and tests hardly change. Memory stays flat.
- **`tool/gen.sh --check --since <ref>`:**
  - It checks the packages with a file changed since `<ref>` (committed, staged, unstaged or untracked), and every package that depends on them through `dependencies` or `dev_dependencies`, transitively.
  - A change to `tool/gen.sh`, `tool/gen/`, `tool/build_runner_overlay/`, `pubspec.lock` or `.fvmrc` checks every package.
  - A bad ref is a usage error, with exit code 2.
  - It is in `tool/gen/lib/src/since.dart`, with the tests `T-0087-AC4_since_*` in `tool/gen/test/since_test.dart`.
  - `wave.sh` uses it during a wave, with `--base`, by default the merge base with `origin/main`. It runs `--check --all` once, at the end.
- **What `--since` costs** on the 114-package tree (123 workspace members; [since_timings.md](../evidence/T-0087/since_timings.md)):

  | case | time | packages |
  |---|---|---|
  | nothing changed | 4 s | 0 |
  | one feature changed | 101 s | 4 |
  | a fixture package | 415 s | 51 |
  | `mc_prelude` | 561 s | 91 |
  | `--check --all` | 619 s | 123 |

  - **The fixed cost is about 90 s.** Even for 4 packages, the check pays for the overlay's `pub get`, the analysis and the build_runner start-up.
  - **Most packages depend on a fixture package.** A wave that adds a resource touches one, so `--since` saves little in a wave: about a third of the time. It saves most when a single feature is regenerated.
  - **This wave paid in full.** Its base is before part A, which changed `tool/gen` itself, so `--since` fell back to all 133 packages (667 s, then `--all` 678 s). The next wave's base includes part A.
- **10 modules generated, all green:**
  - profile ×3: `profile_overview` DB, `profile_avatar_picker` SC, `profile_achievements` LD;
  - settings ×4 ST: `settings_accessibility` (choices), `settings_notifications`, `settings_language` and `settings_privacy` (index);
  - developer ×3: `developer_menu` and `developer_feature_flags` ST index, `developer_network_inspector` LD.

  The group has no IX modules. The hand-built `auth_signin`, `settings_home` and `settings_appearance` are untouched, and the generated flows are wired next to them in `account_wiring`.

  Report: [wave4_account.md](../evidence/T-0087/wave4_account.md).
- **The tree, before and after the wave's modules** (`tool/loc`; "before" includes the wave's fixtures commit):

  | class | before | after |
  |---|---|---|
  | packages | 114 (54 features) | 124 (64 features) |
  | source hand / scaffold | 33,652 / 30,290 | 34,752 / 33,525 |
  | test hand / scaffold | 64,461 / 19,363 | 65,180 / 21,666 |
  | generated freezed | 52,313 | 55,276 |
  | generated fixtures | 17,083 | 17,083 |
  | generated l10n | 9,614 | 10,794 |
  | generated BDD | 16,171 | 16,893 |

  Most of the 1,100 hand-written source lines are `profile_overview`'s DB owned first writes (486).
- **Wave step times** (10 modules, shared machine): `gen` with analysis 124 s, `tool/gen.sh` on 17 packages 117 s, Bazel 27 s (warm cache), `--check --since` 667 s (a fallback to all), `--check --all` 678 s.
- **New resources:** achievements and avatars in `mc_fixtures_identity` (avatar is a new favourite kind, so the `favourite_invalid_kind` snapshot lists it), and requests in `mc_fixtures_platform`. Both packages now depend on `mc_media` (pubspec and BUILD).
- **Not generated: the six form wizards.** This is a design question for the generator, not a module fix.
  1. **Signed-out flows behind the guard:** `auth_sign_up`, `auth_password_reset` and `onboarding_welcome`.
     - `wire` routes every form wizard under `/me/<module>` (`RouteModel.needsSession` is `archetype == 'form_wizard'`, `tool/mcgen/lib/src/wire/groups.dart`).
     - `SignInGuard.isProtectedLocation` protects `/me/**`.
     - The FW skeleton ends at once, with no result, when there is no session.
     - So a signed-out user is sent to sign in before they can sign up or reset a password, and the flow could not run even if routed elsewhere.
     - Needed: a spec-level "session: none" for FW (routing outside `/me`, and a skeleton whose POST goes without a bearer), or a separate "anonymous form" archetype. The backend's create routes are all `POST /v1/me/<resource>` too.
  2. **Not a create:** `auth_reauth` (confirm the password of the signed-in user), `profile_edit` (edit the existing profile) and `onboarding_preferences` (set the existing preferences, `PATCH /v1/me/preferences`).
     - The FW archetype makes one new record of a resource, with one POST.
     - Feeding these through it would invent a resource with `create` that the product does not have.
     - Needed: an "edit one record" form (GET, then PATCH) and a "confirm" step.
- **Settings rows and the details of lists open labelled placeholders.** The index rows (`openLatency`, `openEnglish`, …), the achievements, and the inspector's requests have no target module. The dashboard's sections open `teams_details`, `locations_details` and `creators_details`. The avatar picker and the achievements ask the app to sign in.
- **What the generator got wrong (fixed, small and local):** the settings skeleton's owned first writes (bloc and page) imported the module after the `mc_*` packages when its name sorts before `mc_` (`developer_menu`, `developer_feature_flags`). This is the bug of §3.1 and §11 again, in a third emitter. The owned Dart writes are now sorted (`sortPackageImports`). Test: `T-0087-AC2 ST: the skeleton of a module whose name sorts before mc_ …` in `tool/mcgen/test/t0087_review_test.dart`.
- **A gotcha, not a bug:** after removing generated modules from the tree, run `fvm flutter pub get --offline` at the root before the mcgen suite. Until then, the stale `package_config.json` still lists the removed modules, and four `analyze_*_test` cases fail.
- **Gates on HEAD:**
  - Bazel: **429/429** with `--lockfile_mode=error`; `build --config=lint //...`, `mc_arch_check` and `rules_fork.sh check` pass.
  - `T-0065-AC5_gates.sh` passes: the format gate, mcgen 482 tests, tool/gen 52 tests, and the lockfiles unchanged. The `tool/loc` tests pass.
  - mcgen: `check --all`, `spec lint --all` (64 specs), `wire`, `buildgen`, `fixtures` and `gen --check --all` are clean.
- **Flake check:** 39 of 39 new and affected targets pass 20 uncached runs each ([wave4_flake_20.log](../evidence/T-0087/wave4_flake_20.log)).

## 13. Wave 5: commerce and discovery (the last generation wave)
- **Growth point 4** (TL, partial: the Mac lost power): at 124 packages the sim app's clean build is 58.4 s, with a 4.1 GiB peak, and the null build 0.30 s. The other builds were not measured at that size.
- **The wave 4 review fix:** `--since` runs `git diff --no-renames`. With rename detection, a file moved from package A to package B was listed only under B, so A was never checked. Test: `T-0087-AC4_since_rename` in `tool/gen/test/since_test.dart`. It failed before the fix.
- **20 modules generated, all green:**
  - **Commerce, 10** ([wave5a_commerce.md](../evidence/T-0087/wave5a_commerce.md), with its step logs in `wave5a_logs/`):
    - store ×6: `store_catalog`, `store_orders` and `store_promotions` LD; `store_product_details` and `store_order_details` SC; `store_checkout` FW;
    - community ×4: `community_reviews`, `community_comments` and `community_leaderboard` LD; `community_review_compose` FW.
  - **Discovery, 10** ([wave5b_discovery.md](../evidence/T-0087/wave5b_discovery.md), with its step logs in `wave5b_logs/`):
    - `discovery_home` and `discovery_explore` DB; `discovery_trending` and `discovery_recommendations` LD;
    - `notifications_inbox` LD and `notifications_details` SC;
    - `help_center` SR, `help_contact` FW and `help_glossary` LD;
    - `system_status` SC.
  - The hand-built `store_home` and `discovery_search` are untouched, and the generated flows are wired next to them.
- **Not generated:**
  - `store_cart` edits the existing cart, so it goes on the P-140 list.
  - `community_polls` is IX.
  - `help_contact` is generated as a signed-in form, like the TL's examples. A reader who cannot sign in cannot reach it; if support must take that case, it belongs with the signed-out forms of P-140.
- **New resources:**
  - commerce: products, purchases (with create) and promotions;
  - community: comments and leaders;
  - identity: alerts (not `notifications`, so the class cannot clash with Flutter's `Notification`);
  - editorial: topics and terms;
  - platform: services.

  Products, purchases, alerts and services are new favourite kinds.
- **Navigation (intent targets, P-139 d):**
  - `store_catalog` opens `store_product_details`, `store_orders` opens `store_order_details` and `notifications_inbox` opens `notifications_details`;
  - `discovery_home` opens `events_details`, `news_article` and `comics_cast`; `discovery_trending` opens `comics_cast`; `discovery_recommendations` opens `series_details`;
  - promotions, reviews, comments, leaders, topics and terms have no details module, so they open the labelled placeholder.
  - Issues open `comics_cast` because it is the only section-detail flow over issues; the hand-built comic page takes another id type.
- **The tree:** before wave 5 (wave 4 merged): 124 packages (64 features), source 34,755 hand / 33,525 scaffold, tests 65,186 hand / 21,666 scaffold, generated fixtures 17,083, generated freezed 55,276. After it, 144 packages (84 features):

  | class | after commerce | after discovery |
  |---|---|---|
  | packages | 134 (74 features) | 144 (84 features) |
  | source hand / scaffold | 35,309 / 38,946 | 36,827 / 44,704 |
  | test hand / scaffold | 65,675 / 25,581 | 66,597 / 29,296 |
  | generated freezed | 62,027 | 68,973 |
  | generated fixtures | 23,157 | 23,157 |
  | generated l10n | 12,290 | 13,801 |
  | generated BDD | 18,152 | 19,355 |

  The hand-written source grows mainly through the DB owned first writes (about 485 lines a dashboard).
- **Wave step times** (shared machine, on battery):

  | step | commerce | discovery |
  |---|---|---|
  | `gen` with analysis | 282 s | 170 s |
  | `tool/gen.sh` on 17 packages | 237 s | 155 s |
  | Bazel lint, tests, sim app, `//app/...` | 20 s | 76 s |
  | `--check --since` | 805 s (111 of 143 packages) | 196 s (20 of 153) |
  | `--check --all` | 1,060 s | 918 s |

  - **The two `--since` runs differ by base.** The commerce base (`6c1d52ca`) is before the wave's fixtures, and most features depend on a fixture package. The discovery base is the end of the commerce series, after those fixtures, so only discovery's own packages and their dependents were checked.
  - **Commerce's Bazel steps were mostly cached.** Its lint and app steps (2 s each) hit the cache from the morning's diagnosis run of the same output.
- **What the generator got wrong (fixed, small and local, each with a test that failed before the fix):**
  1. **A clash with an imported name.** The `orders` resource gave an `Order` entity, and injectable's `@Order` made an `ambiguous_import` in every bloc and repository of `store_orders` and `store_order_details`. `spec synth` now refuses such a resource and names the library (`tool/mcgen/lib/src/spec_synth/imported_names.dart`: injectable, bloc, flutter_bloc, freezed_annotation, json_annotation, retrofit and Flutter's one-word classes). The resource is now `purchases`. The analysis after `gen` is still the backstop for a name the list misses. Tests: `T-0087-AC2 a resource whose entity is a name the generated files import (order)` and `(banner)`.
  2. **A form example that is already a record.** `store_checkout`'s example reference, "Holiday haul", was one of the purchases the words make ("Holiday" × "haul"). The backend refused it as a duplicate, so the submit scenarios never completed (MC-store_checkout-04 and -05; [log](../evidence/T-0087/wave5a_store_checkout_bdd_test.log)). FW synth now refuses such an example, and the example is "Gift for Ada". Tests:
     - `T-0087-AC2 FW: a create example that is already a record title is a SynthError`;
     - `T-0087-AC2 every hinted catalogue module synthesises: no entity clash, no taken create example`, which synthesises every hinted module of the real catalogue.
- **Limits of the archetypes, not fixed:**
  - **Every section-detail page has a favourite toggle** (the SC archetype requires a `favourite_kind`). So orders, notifications and services can be favourited, which a product owner may not want.
  - **The generated lists are public.** `store_orders` and `notifications_inbox` read `GET /v1/purchases` and `GET /v1/alerts`, not a per-user `/v1/me/…` route, and are not behind the guard.
- **`wave.sh --logs DIR`** copies every step's log there when the wave ends, even when the run is stopped. Without it, a run stopped for the pause on 2026-12-03 lost the logs of its failing tests.
- **Gates on HEAD** (`tool/checks/tl_merge_gates.sh`, [wave5_merge_gates.txt](../evidence/T-0087/wave5_merge_gates.txt)): every gate passes, with **500/500** tests and a clean tree. The generated-code check ran `--since HEAD`, because `--check --all` had passed on the same tree at the end of the discovery wave.
- **Flake check:** 98 of 98 new and affected targets pass 20 uncached runs each ([wave5_flake_20.log](../evidence/T-0087/wave5_flake_20.log)).

# T-0079: `mcgen wire` owns the hand-written groups (route specs) and routes FW/DB flows (P-128 a, e)

| Field | Value |
|---|---|
| Status | Done (merged 2026-11-28 `97457ebf`) |
| Owner | crew: Engineer (**Opus**, reusing the T-0074 engineer) |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates. Navigation/auth routes are touched, but `--check` byte-equality and the existing route tests are the guard, so no Verifier. |
| Branch | `fleet/T-0079-mcgen-route-specs` |
| Created | 2026-11-28 |
| Depends on | T-0074 (`wire`, `buildgen`, ADR-0018), T-0075/T-0076 (FW and DB archetypes) |
| Related | P-128 (a) and (e); plan 02 §2.8; F-0074; F-0049 (`nestUnderHome`), F-0066 (guard), F-0048/F-0054 (`AppFlows` result routes) |

## Goal
Phase E batches mostly add features to **existing** groups (`universe`, `publishing`, `commerce`, …). Today those 7 wiring groups are hand-written, so `wire` can't extend them. This task closes that gap.

## Scope
- **In:**
  - **A `route:` spec section, with an ADR-0018 amendment.** It covers:
    - the route path and parameters;
    - nesting (under home, or under a parent such as `/characters/:id`);
    - typed `extra`;
    - the result route (`AppFlows`);
    - the protected prefix for the guard;
    - `AppLocations` naming.
  - **Route specs for every exemplar and hand-built module** in the 7 hand-written groups, so `wire --check` regenerates those groups' route libraries, `RouteTargets` and `AppLocations` entries byte for byte, or as close as possible.
    - Navigator implementations stay owned.
    - Any file that can't regenerate is documented with the reason.
    - Any normalisation of hand-written files must not change behaviour: the app tests, route tests and drift tests stay green unchanged.
  - **FW and DB flows get routed** (P-128(e)):
    - FW as `AppFlows` result routes;
    - DB as plain routes.

    The catalogue opens them.
- **Out:** spec synthesis, batches.

## Acceptance criteria
- **T-0079-AC1:**
  - `wire --check` covers the 7 groups' route libraries, `RouteTargets` and `AppLocations`.
  - Every covered file is byte-equal, and the uncovered list comes with reasons.
  - The route, app, guard and deep-link tests are green unchanged, or with declared normalisations only.
- **T-0079-AC2:** probe in a temp copy. Add one new list-detail spec to an **existing** group (e.g. `universe`) and one FW spec. Then gen → wire → buildgen, with no hand edits:
  - the sim build and `test //...` are green;
  - both flows open from the catalogue;
  - the FW flow returns its result to the caller.
- **T-0079-AC3:** gates:
  - `test --lockfile_mode=error //...`, lint, `mc_arch_check`, the format gate, `T-0065-AC5_gates.sh`, `ci.sh --only 6`;
  - a 20-run flake check of the route and app tests;
  - unchanged lockfiles;
  - every cited test exists;
  - F-0074 and ADR-0018 updated.

## Log
- 2026-11-28: Created and dispatched (TL), as part of the fourth wave.
- 2026-11-28 (Engineer, Opus; the T-0074 engineer), P-128 (e):
  - wire routes form-wizard skeletons as result routes under `/me` (a skeleton needs a session; signed out it ends at once with no result), opened through `GeneratedFlows` over the new `AppFlows.open<T>`;
  - it routes dashboards as plain routes, with their clock;
  - the generated drift test proves a FW route returns its result to the caller;
  - T-0075's and T-0076's "not wired yet" tests now pin the routing (declared).
- 2026-11-28 (Engineer), P-128 (a):
  - A route spec per group (`routes.yaml`, `mcgen-routes/1`) and `app_core`'s `locations.yaml`. Wire regenerates the 7 groups' route libraries, targets, impls, barrels, DI initializers and `AppLocations`. Docs, headers and keep regions are carried over from the files.
  - The first `--check` was byte-equal for discovery, universe and publishing. Account, commerce, library and chronicle followed after three declared normalisations: the clock files moved, the sign-in keep region, and `AppLocations` ordered by group.
  - All 37 app and wiring tests pass, unedited.
  - The 7 BUILD files were adopted by buildgen. `bazel query`'s four views are identical.
- 2026-11-28 (Engineer):
  - A flow joining `universe` first broke the hand-written routes test, which fakes `UniverseRouteTargets` and checks every route of `universeRoutes`. Generated flows now get their own targets and routes getter, so the group's own files never change.
  - The doc carry-over now also matches by declared name (a getter doc was lost when its line changed).
  - The first AC2 probe found buildgen non-idempotent with a joined flow (it dropped a test target it had written); fixed, with a test.
  - Merged `origin/main` (T-0078). Final gates and the AC2 probe all green on `b8e43385`.

- 2026-11-28 (Engineer, review round; one fix round), 3 important findings, each with a `T-0079-AC1` test in `route_spec_test.dart`'s "T-0079 review round" group:
  1. **A missing `routes.yaml` no longer makes wire delete the group.** The marker records `"spec": "routes.yaml"`. Without the spec, wire and `--check` stop with "routes.yaml missing for the <group> group … restore it, or remove … wire.json". Nothing is deleted or written (`… stops wire with a clear message, and nothing of the group is deleted or written`).
  2. **`rootImports` keeps a declared class or mixin nothing in the package registers** (a gateway the wiring implements), imported from its own file. Only declared values (typedefs, extension types, enums) and registered or provided types are left out (`a declared gateway nothing in the package registers stays a root import …`).
  3. **An `AppLocations` entry of a child route takes its ancestors' path parameters.** A segment no parameter names is an error naming the spec and the route, not `Bad state: No element` (`a child route's location takes its ancestors' path parameters …`).
  - Gates: every `--check`, `test --lockfile_mode=error //...` 247 of 247, `T-0065-AC5_gates.sh` (388 mcgen tests), `ci.sh --only 6`, unchanged lockfiles (`documents/evidence/T-0079/T-0079-review_*.log`). No app code changed (only the 7 `wire.json` markers gained `spec`), so no flake run.
  - **The 7 review nits are not fixed** (TL: to `pending-work.md`):
    - the `carryProse` name fallback;
    - `groupDeps` removal;
    - a `/` parent path;
    - query-parameter typing;
    - header duplication;
    - the `locations.yaml` schema and `group:` check;
    - the ADR and finding edits.

## Outcome
- **Changed** (branch `fleet/T-0079-mcgen-route-specs`; HEAD in the handoff):
  - `tool/mcgen/lib/src/wire/`: `route_spec.dart`, `spec_groups.dart`, `dart_carry.dart`, and changes in `groups.dart`, `wire.dart` and `app.dart`;
  - `tool/mcgen/lib/src/buildgen/`: `wiringBuild` covers groups with a hand region, and adopt keeps `_DEPS`;
  - `app/wiring/<group>_wiring/routes.yaml` × 7, and `app/wiring/app_core/locations.yaml`;
  - the 7 groups' BUILD files (adopted), their `.mcgen/wire.json`, and the `chronicle_clock.dart` and `commerce_clock.dart` files (moved);
  - the sign-in route's keep markers, `AppLocations` (reordered), and `AppFlows.open`.

| AC | Evidence |
|---|---|
| T-0079-AC1 | `tool/mcgen/test/route_spec_test.dart`: 6 `T-0079-AC1 …` tests: `wire --check exits 0 on the repo: every group's route libraries, RouteTargets, impl, barrel, DI initializers and AppLocations are up to date`, `a spec change reaches the route library, the targets and AppLocations; the prose stays`, `a hand edit to a route library is drift …`, `a keep region (the sign-in route's build) keeps its body …`, `AppLocations follows the specs …`, and `carryProse: …`. Graph neutrality of the 7 BUILD files: [T-0079-AC1_graph_neutral.md](../evidence/T-0079/T-0079-AC1_graph_neutral.md). Uncovered files and reasons: F-0074 §8. The 37 app and wiring tests are green and unedited (`T-0079-AC3_test.log`, `T-0079-AC3_flake20.log`) |
| T-0079-AC2 | [T-0079-AC2_group_probe.md](../evidence/T-0079/T-0079-AC2_group_probe.md):
  - the two specs are the only hand-written additions;
  - the LD flow joins `universe`, and the FW flow gets a generated group;
  - gen, wire and buildgen with every `--check`, the sim build, `test //...` 256 of 256;
  - `catalogue_test` opens both flows (FW behind sign-in);
  - the generated test `the zz_fw_probe route returns its flow's result to the caller (GeneratedFlows)`.

  Tests: `route_spec_test.dart` `T-0079-AC2 a list-detail spec of the characters domain joins universe …`; `T-0076-AC3 T-0079-AC2 wire routes a dashboard …`; `T-0075-AC3 T-0079-AC2 wire routes a form_wizard skeleton …` |
| T-0079-AC3 | On `b8e43385`, logs in `documents/evidence/T-0079/`: rules_fork; `test --lockfile_mode=error //...` 247 of 247; lint; `mc_arch_check`; the sim build; the 20-run flake check of `//app/...` (37 of 37); the format gate; unchanged lockfiles; [T-0065-AC5_gates.md](../evidence/T-0079/T-0065-AC5_gates.md) (385 mcgen tests); `ci.sh --only 6`. F-0074 §8 and ADR-0018 Amendment 1 written |

- **Test integrity:**
  - T-0075's and T-0076's tests that pinned "wire cannot route FW/DB yet" now pin the routing (P-128 (e) changed that contract).
  - `buildgen_test`'s coverage assertion now admits the 7 wiring BUILD files.
  - No app, route, guard or deep-link test was edited; nothing was skipped; no `// ignore` was added.
- **Declared normalisations** (no behaviour change):
  - the chronicle and commerce clock and seed functions moved verbatim into their own files;
  - two keep-region marker comments in `auth_routes.dart`;
  - `AppLocations`' 17 members ordered by group;
  - the 7 BUILD files' variable shapes and adoption (graph-neutral).
- **Decisions:** ADR-0018 Amendment 1 (Proposed). **Findings:** F-0074 §8.
- **Follow-ups:** route-spec lint; FW flows with arguments; the sandbox's router.


## Merge (TL)
- 2026-11-28: `/code-review` (medium) on `origin/main...80d2cc8b`: 3 important issues and 7 nits.
- The important three were fixed in one round (`01bfd6e4`), each with a test that fails on the old code:
  - a missing `routes.yaml` now stops `wire` and deletes nothing;
  - `rootImports` keeps declared-but-unregistered gateways;
  - child locations take their ancestors' path params, and a segment no param names is a clear error.
- The nits are filed as P-130. ADR-0018 Amendment 1 is **Accepted**, and F-0074 §8 stays where it is (the crew edits to existing docs were accepted by the TL).
- Integrity checks passed. The two retired T-0075/T-0076 "cannot route yet" tests are replaced by `T-0075-AC3 T-0079-AC2` and `T-0076-AC3 T-0079-AC2`, because the contract changed. Nothing was skipped, no `// ignore:` was added, and the lockfiles are unchanged.
- The TL merged `--no-ff` (`97457ebf`). Gates on the merge result:
  - `rules_fork check`, 247/247 tests with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance all pass;
  - `T-0065-AC5_gates.sh` passes, with 388 mcgen tests;
  - `wire`, `buildgen`, `check --all` and `spec lint --all` are clean, and `gen --check` is clean on all 11 modules;
  - the tree is clean.
- No new Bazel targets were added. The engineer's 20-run uncached flake check of `//app/...` passed 37/37, and the review round changed no app code.

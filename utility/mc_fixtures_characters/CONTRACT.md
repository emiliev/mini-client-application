# Characters contract (`mc_fixtures_characters`)

Our own domain-first contract (F-0003): a paginated envelope plus image path and variant. It claims no compatibility with any real API. Content is invented; there is no third-party art.

The base URL is never contacted: `MockBackend` answers at the Dio transport. Responses are JSON with sorted keys, so equal data is byte-identical. The clock is fixed at `2026-01-01T00:00Z`.

## Routes

| Route | Purpose |
|---|---|
| `GET /v1/characters` | Page of character summaries |
| `GET /v1/characters/:id` | One character in detail |

The machine-readable list is `fixtures/routes.json`; a test keeps it, the domain and this file in step.

### `GET /v1/characters`

| Query | Type | Default | Rule |
|---|---|---|---|
| `offset` | int | 0 | `>= 0` |
| `limit` | int | 20 | 1 to 100 |
| `nameStartsWith` | string | none | case-insensitive prefix of `name`; empty means no filter |
| `team` | string | none | a team **id**: the team's name in lower case with each run of other characters as one `-` (`Harbor Watch` is `harbor-watch`; `teamIdOf` in the package). Case-insensitive; empty means no filter; an id nobody has (`red`) matches nothing (`total: 0`), it is not an error. `characters_list`'s `initialTeamId` and `characters_search`'s team chips send the same ids (T-0071) |
| `orderBy` | enum | `name` | `name`, `-name`, `modified`, `-modified`; ties break on `id`, so the order is total |

Response `200`:

```json
{
  "offset": 30, "limit": 30, "total": 1500, "count": 30,
  "results": [
    {
      "id": 100480, "name": "Spindle Alchemist", "description": "...",
      "modified": "2023-07-13T00:00:00.000Z",
      "thumbnail": {"path": "mock-asset://characters/014", "variant": "portrait_medium"}
    }
  ]
}
```

`total` counts the matches of the whole query (not the page); `count` is `results.length`. An offset past the end gives `count: 0`.

A bad query value gives `400` with `{"error": {"code": "invalid_parameter", "message": "...", "parameter": "limit"}}`.

### `GET /v1/characters/:id`

`200` returns the summary fields plus `powers` (3 strings, sorted), `team`, `origin`, `firstAppearanceYear`, `appearances` (`comics`, `series`, `events`), `aliases` and `stats` (T-0067).

| Field | Shape |
|---|---|
| `aliases` | 0 to 2 distinct strings of the form `The <word>`; none ends like the character's own name. The synthetic sets have none |
| `stats` | an object with exactly the keys `combat`, `durability`, `energy`, `intelligence`, `speed` and `strength`, each an integer from 1 to 100. The synthetic sets compute them from the index: `1 + (index * 7 + k * 13) mod 100` for the k-th stat in the order `intelligence`, `strength`, `speed`, `durability`, `energy`, `combat` |

`aliases` and `stats` depend on the seed and were added without moving any earlier field (they are drawn last). Seed 42: `100001` (`Spirit Warden`) has aliases `The Falconer` and `The Smith` and strength 94; `100000` has none.

An unknown or non-numeric id gives `404` with `{"error": {"code": "character_not_found", "message": "...", "id": "<raw id>"}}`.

### Errors from the engine

| Status | `error.code` | When |
|---|---|---|
| 404 | `not_found` | No mock route (the body names the path) |
| 500 | `handler_error` | A handler threw |
| any | `injected_failure` | A `FailureRule` of kind `http(status)` |

## Images

`thumbnail` is an `ApiImage`: `path` plus `variant` (`portrait_small`, `portrait_medium`, `portrait_large`, `standard`, `landscape`). Paths are `mock-asset://characters/<id>` with `id` from `000` to `023`; `BundledImageResolver` in `mc_fixtures_media` turns them into bundled assets (1x, 2x, 3x).

## Test-facing facts (seed 42)

| Fact | Value |
|---|---|
| Characters | 1,500, all names unique |
| First name in order | `Amber Alchemist` |
| `nameStartsWith=spi` | matches the aliases Spindle, Spirit, Spiral and Spire (152 characters); `Sparrow *` does not match |
| Page 2 at 30 per page | `offset=30&limit=30` |
| Teams | `The Lantern Circle` (`the-lantern-circle`), `Harbor Watch` (`harbor-watch`), `Northern Compass` (`northern-compass`), `The Quiet Ones` (`the-quiet-ones`), `Copper Street Collective` (`copper-street-collective`), `Skyline Guild` (`skyline-guild`), `The Undertow` (`the-undertow`), `Open Road` (`open-road`). Every character has one, drawn from the seed; the synthetic sets give everyone the empty team, so any `team` filter matches nothing there |
| Names | do not depend on the seed; every other field does |

## Scenarios

| Name | Effect |
|---|---|
| `characters.empty` | `GET /v1/characters` returns a well-formed page with `total: 0` |
| `characters.server_error` | `GET /v1/characters` fails with `500` |

## Fixture sets

Named sets for feature tests (plan 05 §3.4), exported as `charactersFixtureSets`. A test registers them once (`charactersFixtureSets.forEach(McFixtureSets.register)`) and switches one on per scenario (`the backend serves {'characters.default'}`). Each set serves both routes with the paging, validation and envelope above.

| Set | Cast | Test-facing facts |
|---|---|---|
| `characters.default` | `CharactersMockDomain` (the 1,500 above, seed 42) | First page at 30: `Amber Alchemist` (id 100486) to `Amber Striker`; index 12 is `Amber Herald`; offset 30 starts at `Amber Tinker` |
| `characters.paged_45` | `SyntheticCharactersDomain(45)` | `Hero 01` to `Hero 45` (ids 100000 to 100044), in that order; at 30 per page: two pages (30 + 15); thumbnails cycle `000` to `023`; no scenarios |
| `characters.empty` | `SyntheticCharactersDomain(0)` | `total: 0`, `count: 0`; every detail is `404`; no scenarios |

## Snapshots

`test/contract/snapshots/*.json` pin one request each (`request`, `status`, `body`). A diff there is a contract change: regenerate with `fvm dart run utility/mc_fixtures_characters/tool/update_snapshots.dart`, review it, and update this file.

<!-- mcgen fixtures: generated domains (T-0087). Do not edit by hand; edit tool/mcgen/catalogue.yaml. -->
## Generated domains

`mcgen fixtures` writes these domains from `tool/mcgen/catalogue.yaml` (`lib/src/generated/`, `fixtures/generated_routes.json`). Every list is paged (`offset`, `limit` 1 to 100, default 20), filtered by `<title>StartsWith` (case-insensitive) and ordered by `orderBy` (`<title>` or `-<title>`, default `<title>`); a detail is `404` `<item>_not_found` for an unknown id. The data is the same in every run: no backend seed reaches it.

### `appearances` (`AppearancesMockDomain`)

An issue a character appears in, with the part they play and the pages they are on. 64 records, ids 380000 to 380063 in `title` order, from `Ashfall #1` to `Hollowmere #8`.

| Route | Answer |
|---|---|
| `GET /v1/appearances` | the page envelope of `AppearanceRecord.toJson()` |
| `GET /v1/appearances/:id` | one `AppearanceRecord.toJson()` |

Scenarios: `appearances.empty`, `appearances.server_error`. Fixture sets: `characters.appearances`, `characters.appearances_empty`.

### `locations` (`LocationsMockDomain`)

A place of the invented universe, with its region and how many live there. 64 records, ids 310000 to 310063 in `name` order, from `Ashen Bay` to `Silent Yards`.

| Route | Answer |
|---|---|
| `GET /v1/locations` | the page envelope of `LocationRecord.toJson()` |
| `GET /v1/locations/:id` | one `LocationRecord.toJson()` |

Scenarios: `locations.empty`, `locations.server_error`. Fixture sets: `characters.locations`, `characters.locations_empty`.

### `moments` (`MomentsMockDomain`)

A key moment in a character's history, with the year and the issue it happened in. 64 records, ids 370000 to 370063 in `name` order, from `The Bridge Bargain` to `The Winter Reunion`.

| Route | Answer |
|---|---|
| `GET /v1/moments` | the page envelope of `MomentRecord.toJson()` |
| `GET /v1/moments/:id` | one `MomentRecord.toJson()` |

Scenarios: `moments.empty`, `moments.server_error`. Fixture sets: `characters.moments`, `characters.moments_empty`.

### `powers` (`PowersMockDomain`)

A power of the invented cast, with its category and its rank from 1 to 10. 64 records, ids 360000 to 360063 in `name` order, from `Echo Bending` to `Static Whisper`.

| Route | Answer |
|---|---|
| `GET /v1/powers` | the page envelope of `PowerRecord.toJson()` |
| `GET /v1/powers/:id` | one `PowerRecord.toJson()` |

Scenarios: `powers.empty`, `powers.server_error`. Fixture sets: `characters.powers`, `characters.powers_empty`.

### `teams` (`TeamsMockDomain`)

A team of the invented cast, with its base and the year it formed. 64 records, ids 300000 to 300063 in `name` order, from `Amber Brigade` to `Harbor Watch`.

| Route | Answer |
|---|---|
| `GET /v1/teams` | the page envelope of `TeamRecord.toJson()` |
| `GET /v1/teams/:id` | one `TeamRecord.toJson()` |
| `POST /v1/me/teams` | `201` `{id}` (`tm-1`, ...); `401` without a bearer; `400` `invalid_<field>` or `duplicate_name` with the `parameter` |

Scenarios: `teams.empty`, `teams.server_error`. Fixture sets: `characters.teams`, `characters.teams_empty`.
<!-- mcgen fixtures: end -->

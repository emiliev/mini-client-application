# Comics contract (`mc_fixtures_comics`)

Our own domain-first contract (F-0003): the same paginated envelope and image shape as `mc_fixtures_characters`. It claims no compatibility with any real API. Content is invented; there is no third-party art.

The base URL is never contacted: `MockBackend` answers at the Dio transport. Responses are JSON with sorted keys, so equal data is byte-identical. The clock is fixed at `2026-01-01T00:00Z`; every release date is before it.

## Routes

| Route | Purpose |
|---|---|
| `GET /v1/comics` | Page of comic summaries |
| `GET /v1/comics/:id` | One comic in detail |
| `GET /v1/series/:id` | One series, with its comic ids |

The machine-readable list is `fixtures/routes.json`; a test keeps it, the domain and this file in step.

### `GET /v1/comics`

| Query | Type | Default | Rule |
|---|---|---|---|
| `offset` | int | 0 | `>= 0` |
| `limit` | int | 20 | 1 to 100 |
| `titleStartsWith` | string | none | case-insensitive prefix of `title`; empty means no filter |
| `characterId` | int | none | only comics featuring that character; an id nobody features matches nothing |
| `orderBy` | enum | `title` | `title`, `-title`, `releaseDate`, `-releaseDate`; ties break on `id`, so the order is total |

Filters combine (`characterId` and `titleStartsWith` both apply). Response `200`:

```json
{
  "offset": 0, "limit": 3, "total": 2400, "count": 3,
  "results": [
    {
      "id": 500060, "title": "Amber Chronicles #1", "issueNumber": 1,
      "seriesId": 400003, "releaseDate": "2010-01-05",
      "cover": {"path": "mock-asset://characters/003", "variant": "portrait_large"}
    }
  ]
}
```

`total` counts the matches of the whole query (not the page); `count` is `results.length`. An offset past the end gives `count: 0`. `releaseDate` is a `YYYY-MM-DD` date. `title` orders by series title, then issue number, so a series lists `#1`, `#2`, ... `#20`; `-title` is the exact reverse.

A bad query value gives `400` with `{"error": {"code": "invalid_parameter", "message": "...", "parameter": "limit"}}`.

### `GET /v1/comics/:id`

`200` returns the summary fields plus:

| Field | Shape |
|---|---|
| `description` | string |
| `series` | `{id, title}`, the same series as `seriesId` |
| `creators` | 2 to 6 credits `{id, name, role}`; roles come in order `writer`, `penciller`, `inker`, `colorist`, `letterer`, `cover_artist`, and `writer` and `penciller` are always present |
| `characterIds` | 1 to 6 ids in `mc_fixtures_characters`, ascending (see Cross-links) |
| `characters` | the same cast, same order, as `{id, name, thumbnail}`: exactly the `id`, `name` and `thumbnail` that `GET /v1/characters/:id` serves for the same seed, so a client shows the cast with no request per character (T-0041) |
| `price` | `{amountCents, currency}`; `currency` is `USD`; 299 to 599 |
| `pageCount` | 24 to 56, in steps of 8 |
| `variants` | 0 to 2 cover variants `{label, cover}` with distinct labels |

An unknown or non-numeric id gives `404` with `{"error": {"code": "comic_not_found", "message": "No comic with id <raw id>", "id": "<raw id>"}}`.

### `GET /v1/series/:id`

`200` returns `id`, `title`, `description`, `startYear`, `endYear`, `cover`, `comicCount` and `comicIds` (the series' comics in issue order). An unknown or non-numeric id gives `404` with `error.code` `series_not_found` and the raw `id`.

### Errors from the engine

| Status | `error.code` | When |
|---|---|---|
| 404 | `not_found` | No mock route (the body names the path) |
| 500 | `handler_error` | A handler threw |
| any | `injected_failure` | A `FailureRule` of kind `http(status)` |

## Images

Every cover, series cover and variant cover is an `ApiImage`: `path` plus `variant` (`portrait_large` here). Paths are `mock-asset://characters/<id>` with `id` from `000` to `023`. Comics reuse the bundled characters placeholders (they are generated and trademark-free; P-009, P-011), so no comics set was added to `mc_fixtures_media`. `BundledImageResolver` turns them into bundled assets (1x, 2x, 3x).

## Cross-links

- `characterIds` are ids in `mc_fixtures_characters`: `100000` to `101499` (1,500 characters). `GET /v1/comics?characterId=<id>` is the reverse lookup.
- `characters` is built from `mc_fixtures_characters`' own universe for the backend's seed. That package is pure Dart since T-0041 (its art-set size is a constant checked against `mc_fixtures_media`), so this one imports it; a provider-contract test compares every summary with the served character, for two seeds.
- This package is pure Dart, so it does not import `mc_fixtures_media` (Flutter). `lib/src/data/links.dart` states the ID range and the art set instead, and the provider-contract test checks each constant against the real packages.

## Test-facing facts (seed 42)

| Fact | Value |
|---|---|
| Series | 120, ids `400000` to `400119`, titles unique (`<word> <noun>`) |
| Issues per series | 20, ids `500000` to `502399` (series `n`, issue `k`: `500000 + 20n + k - 1`) |
| Comics | 2,400 |
| Creators | a pool of 60, ids `300000` to `300059` |
| First titles in order | `Amber Chronicles #1`, `#2`, `#3` (issue order, ids `500060` to `500062`) |
| `titleStartsWith=spi` | matches the series Spindle and Spire (400 comics); `Sparrow *` does not match |
| `characterId=100000` | 6 comics |
| `offset=40&limit=2` | `Amber Frontier #1` and `#2` (ids `501500`, `501501`): the 21st to 40th are `Amber Crossing #1` to `#20` |
| `GET /v1/comics/500000` | `Spindle Chronicles #1`, series `400000` |
| Independent of the seed | comic ids, issue numbers, comic titles, series ids and titles, series cover and `comicIds`, creator pool ids and names, and the synthetic sets. Everything else (descriptions, years, release dates, prices, page counts, credits, `characterIds` and `characters`, variants, comic covers) depends on it |

## Scenarios

| Name | Effect |
|---|---|
| `comics.empty` | The list returns a well-formed page with `total: 0`; every comic and series detail is a `404` |
| `comics.server_error` | All three routes fail with `500` (`injected_failure`) |

## Fixture sets

Named sets for feature tests (plan 05 §3.4), exported as `comicsFixtureSets`. A test registers them once (`comicsFixtureSets.forEach(McFixtureSets.register)`) and switches one on per scenario (`the backend serves {'comics.default'}`). Each set serves all three routes. Only `comics.empty` and `comics.server_error` also exist as scenarios on the default domain, and the set and the scenario of the same name answer the same bodies (`server_error` is `injected_failure` with status `500`).

| Set | Cast | Test-facing facts |
|---|---|---|
| `comics.default` | `ComicsMockDomain` (the 2,400 above, seed 42) | See the table above |
| `comics.paged_45` | `SyntheticComicsDomain(45)` | `Issue 01` to `Issue 45` (ids `500000` to `500044`) in one series, `Synthetic Series` (id `400000`, `comicCount` 45); at 30 per page: two pages (30 + 15); covers cycle `000` to `023`; no creators, characters or variants; no scenarios |
| `comics.empty` | `SyntheticComicsDomain(0)` | `total: 0`, `count: 0`; every comic and series detail is `404`; no scenarios |
| `comics.server_error` | `FailingComicsDomain` | every route answers `500` with `error.code` `injected_failure`, the same body as the scenario; no scenarios |

## Snapshots

`test/contract/snapshots/*.json` pin one request each (`request`, `status`, `body`). A diff there is a contract change: regenerate with `fvm dart run utility/mc_fixtures_comics/tool/update_snapshots.dart`, review it, and update this file.

<!-- mcgen fixtures: generated domains (T-0087). Do not edit by hand; edit tool/mcgen/catalogue.yaml. -->
## Generated domains

`mcgen fixtures` writes these domains from `tool/mcgen/catalogue.yaml` (`lib/src/generated/`, `fixtures/generated_routes.json`). Every list is paged (`offset`, `limit` 1 to 100, default 20), filtered by `<title>StartsWith` (case-insensitive) and ordered by `orderBy` (`<title>` or `-<title>`, default `<title>`); a detail is `404` `<item>_not_found` for an unknown id. The data is the same in every run: no backend seed reaches it.

### `arcs` (`ArcsMockDomain`)

A story arc that runs across comics, with the issues it spans. 64 records, ids 440000 to 440063 in `name` order, from `Ashen Arc` to `Hidden Trilogy`.

| Route | Answer |
|---|---|
| `GET /v1/arcs` | the page envelope of `ArcRecord.toJson()` |
| `GET /v1/arcs/:id` | one `ArcRecord.toJson()` |

Scenarios: `arcs.empty`, `arcs.server_error`. Fixture sets: `comics.arcs`, `comics.arcs_empty`.

### `comic_filters` (`ComicFiltersMockDomain`)

A comic filter a reader saved, by era and format. 16 records, ids 410000 to 410015 in `name` order, from `Bronze age annuals` to `Silver age ongoing series`.

| Route | Answer |
|---|---|
| `GET /v1/comic-filters` | the page envelope of `FilterRecord.toJson()` |
| `GET /v1/comic-filters/:id` | one `FilterRecord.toJson()` |
| `POST /v1/me/comic-filters` | `201` `{id}` (`cf-1`, ...); `401` without a bearer; `400` `invalid_<field>` or `duplicate_name` with the `parameter` |

Scenarios: `comic_filters.empty`, `comic_filters.server_error`. Fixture sets: `comics.comic_filters`, `comics.comic_filters_empty`.

### `creators` (`CreatorsMockDomain`)

An invented writer or artist, with the role they are best known for. 192 records, ids 320000 to 320191 in `name` order, from `Ada Ashdown` to `Hugo Rowntree`.

| Route | Answer |
|---|---|
| `GET /v1/creators` | the page envelope of `CreatorRecord.toJson()` |
| `GET /v1/creators/:id` | one `CreatorRecord.toJson()` |

Scenarios: `creators.empty`, `creators.server_error`. Fixture sets: `comics.creators`, `comics.creators_empty`.

### `issues` (`IssuesMockDomain`)

An invented comic issue, with its format, its page count and the year it came out. 96 records, ids 390000 to 390095 in `title` order, from `Ashgrove #1` to `Ironbark #9`.

| Route | Answer |
|---|---|
| `GET /v1/issues` | the page envelope of `IssueRecord.toJson()` |
| `GET /v1/issues/:id` | one `IssueRecord.toJson()` |

Scenarios: `issues.empty`, `issues.server_error`. Fixture sets: `comics.issues`, `comics.issues_empty`.

### `releases` (`ReleasesMockDomain`)

A week of the release calendar, with how many issues come out that week. 60 records, ids 400000 to 400059 in `title` order, from `April week 1` to `September week 5`.

| Route | Answer |
|---|---|
| `GET /v1/releases` | the page envelope of `ReleaseRecord.toJson()` |
| `GET /v1/releases/:id` | one `ReleaseRecord.toJson()` |

Scenarios: `releases.empty`, `releases.server_error`. Fixture sets: `comics.releases`, `comics.releases_empty`.

### `runs` (`RunsMockDomain`)

An invented comic series (a run of issues), with its status and how many issues it has. 96 records, ids 420000 to 420095 in `title` order, from `Lanternfall Adventures` to `Silverbrook Tales`.

| Route | Answer |
|---|---|
| `GET /v1/runs` | the page envelope of `RunRecord.toJson()` |
| `GET /v1/runs/:id` | one `RunRecord.toJson()` |

Scenarios: `runs.empty`, `runs.server_error`. Fixture sets: `comics.runs`, `comics.runs_empty`.

### `stories` (`StoriesMockDomain`)

An invented story, with the issue it starts in and how many parts it has. 96 records, ids 430000 to 430095 in `title` order, from `Hollow Bargain` to `The Grey Mirror`.

| Route | Answer |
|---|---|
| `GET /v1/stories` | the page envelope of `StoryRecord.toJson()` |
| `GET /v1/stories/:id` | one `StoryRecord.toJson()` |

Scenarios: `stories.empty`, `stories.server_error`. Fixture sets: `comics.stories`, `comics.stories_empty`.
<!-- mcgen fixtures: end -->

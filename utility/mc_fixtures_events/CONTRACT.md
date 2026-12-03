# mc_fixtures_events: contract

Our own domain-first contract (F-0003) for events, chronology, crossovers, timelines: invented data, no
compatibility with any real service. The base URL is never contacted:
`MockBackend` answers at the Dio transport, with sorted JSON keys.

This package is generated whole by `mcgen fixtures` from
`tool/mcgen/catalogue.yaml` (U42); its domains are below.

<!-- mcgen fixtures: generated domains (T-0087). Do not edit by hand; edit tool/mcgen/catalogue.yaml. -->
## Generated domains

`mcgen fixtures` writes these domains from `tool/mcgen/catalogue.yaml` (`lib/src/generated/`, `fixtures/generated_routes.json`). Every list is paged (`offset`, `limit` 1 to 100, default 20), filtered by `<title>StartsWith` (case-insensitive) and ordered by `orderBy` (`<title>` or `-<title>`, default `<title>`); a detail is `404` `<item>_not_found` for an unknown id. The data is the same in every run: no backend seed reaches it.

### `events` (`EventsMockDomain`)

An invented crossover event, with its year and how many issues it ran. 64 records, ids 340000 to 340063 in `name` order, from `Amber Accord` to `Willow Unraveling`.

| Route | Answer |
|---|---|
| `GET /v1/events` | the page envelope of `EventRecord.toJson()` |
| `GET /v1/events/:id` | one `EventRecord.toJson()` |

Scenarios: `events.empty`, `events.server_error`. Fixture sets: `events.events`, `events.events_empty`.
<!-- mcgen fixtures: end -->

# mc_fixtures_community: contract

Our own domain-first contract (F-0003) for comments, polls, leaderboard: invented data, no
compatibility with any real service. The base URL is never contacted:
`MockBackend` answers at the Dio transport, with sorted JSON keys.

This package is generated whole by `mcgen fixtures` from
`tool/mcgen/catalogue.yaml` (U46); its domains are below.

<!-- mcgen fixtures: generated domains (T-0087). Do not edit by hand; edit tool/mcgen/catalogue.yaml. -->
## Generated domains

`mcgen fixtures` writes these domains from `tool/mcgen/catalogue.yaml` (`lib/src/generated/`, `fixtures/generated_routes.json`). Every list is paged (`offset`, `limit` 1 to 100, default 20), filtered by `<title>StartsWith` (case-insensitive) and ordered by `orderBy` (`<title>` or `-<title>`, default `<title>`); a detail is `404` `<item>_not_found` for an unknown id. The data is the same in every run: no backend seed reaches it.

### `comments` (`CommentsMockDomain`)

A reader's comment on an issue, with how many readers liked it. 64 records, ids 570000 to 570063 in `line` order, from `Called that cameo` to `Spotted the twist`.

| Route | Answer |
|---|---|
| `GET /v1/comments` | the page envelope of `CommentRecord.toJson()` |
| `GET /v1/comments/:id` | one `CommentRecord.toJson()` |

Scenarios: `comments.empty`, `comments.server_error`. Fixture sets: `community.comments`, `community.comments_empty`.

### `leaders` (`LeadersMockDomain`)

A reader on the community leaderboard, with their points and reading streak. 64 records, ids 580000 to 580063 in `handle` order, from `Amber Collector` to `Splash Scout`.

| Route | Answer |
|---|---|
| `GET /v1/leaders` | the page envelope of `LeaderRecord.toJson()` |
| `GET /v1/leaders/:id` | one `LeaderRecord.toJson()` |

Scenarios: `leaders.empty`, `leaders.server_error`. Fixture sets: `community.leaders`, `community.leaders_empty`.

### `reviews` (`ReviewsMockDomain`)

A reader's review of a comic, with its rating and how many found it helpful. 64 records, ids 350000 to 350063 in `headline` order, from `A bold debut` to `Such a clever start`.

| Route | Answer |
|---|---|
| `GET /v1/reviews` | the page envelope of `ReviewRecord.toJson()` |
| `GET /v1/reviews/:id` | one `ReviewRecord.toJson()` |
| `POST /v1/me/reviews` | `201` `{id}` (`rv-1`, ...); `401` without a bearer; `400` `invalid_<field>` or `duplicate_headline` with the `parameter` |

Scenarios: `reviews.empty`, `reviews.server_error`. Fixture sets: `community.reviews`, `community.reviews_empty`.
<!-- mcgen fixtures: end -->

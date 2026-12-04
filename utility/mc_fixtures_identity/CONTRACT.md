# Identity contract (`mc_fixtures_identity`)

Our own domain-first contract (F-0003): a mock identity provider with sign-in, token refresh, sign-out, the current user, per-user favourites and per-user preferences. It claims no compatibility with any real identity service. Users and tokens are invented.

The base URL is never contacted: `MockBackend` answers at the Dio transport. Responses are JSON with sorted keys, so equal data is byte-identical. State (issued-token counter, used refresh tokens, favourites, preferences) lives in the backend's store, so writes persist across requests until `reset()`.

## Users

| `id` | Email | Password | Name | Favourites at start (`identity.default`) |
|---|---|---|---|---|
| `u-100` | `reader@mini-client.test` | `marvelous` | Rhea Reader | `character/100000`, `character/100001` |
| `u-101` | `collector@mini-client.test` | `vault-7` | Cole Collector | none |

Preferences at start (all sets): `u-100` has the defaults (`themeMode: system`); `u-101` has `themeMode: dark`. Both start at `version: 0`.

The email match is case-insensitive and ignores surrounding blanks.

## Tokens

Opaque strings with a fixed shape, so a test can mint one without signing in:

| Token | Shape | Valid when |
|---|---|---|
| Access | `mc-access-<userId>-<n>` | the user exists and `n` is a number. `mc-access-<userId>-expired` is the expired form |
| Refresh | `mc-refresh-<userId>-<n>` | the user exists, `n` is a number and the token was not used or signed out before |

`n` comes from one counter per backend (1, 2, 3, ...), so a request sequence always yields the same tokens. The counter skips a number whose refresh token the backend already revoked: the backend starts empty on every launch, so a session saved by an earlier run can hold `mc-refresh-u-100-1` while a fresh counter would mint that same string again (the first refresh with it therefore returns number 2). `expiresIn` is always `900` (seconds); the mock does not run a clock, so "expired" is only the `expired` form. A token that survives an app restart is still accepted: the check looks at the shape, not at remembered state (the backend starts empty on each launch).

Refresh tokens **rotate**: a refresh token works once. A second refresh with the same token is `401`. This is deliberate, so a client that refreshes twice in parallel fails visibly.

`mc_fixtures_identity` exports `mintAccessToken(userId, n)`, `mintRefreshToken(userId, n)` and `expiredAccessToken(userId)`.

## Routes

| Route | Purpose |
|---|---|
| `POST /v1/auth/sign-in` | Sign in with email and password |
| `POST /v1/auth/refresh` | Trade a refresh token for a new pair |
| `POST /v1/auth/sign-out` | Revoke a refresh token |
| `GET /v1/me` | The signed-in user |
| `GET /v1/me/favourites/:kind/:id` | Whether this item is a favourite |
| `PUT /v1/me/favourites/:kind/:id` | Mark it as a favourite |
| `DELETE /v1/me/favourites/:kind/:id` | Remove it |
| `GET /v1/me/preferences` | The user's appearance preferences |
| `PATCH /v1/me/preferences` | Change some of them, guarded by `ifVersion` |

The machine-readable list is `fixtures/routes.json`; a test keeps it, the domain and this file in step.

### `POST /v1/auth/sign-in`

Body `{"email": string, "password": string}`. Response `200`:

```json
{
  "user": {"id": "u-100", "email": "reader@mini-client.test", "displayName": "Rhea Reader"},
  "accessToken": "mc-access-u-100-1", "refreshToken": "mc-refresh-u-100-1",
  "tokenType": "Bearer", "expiresIn": 900
}
```

A wrong password or an unknown email gives `401` with `{"error": {"code": "invalid_credentials", ...}}` and no tokens. A body that is not that shape gives `400` `invalid_body`.

### `POST /v1/auth/refresh`

Body `{"refreshToken": string}`. Response `200` is `{accessToken, refreshToken, tokenType, expiresIn}` (no `user`). An unknown, malformed, used or signed-out token gives `401` `invalid_refresh_token`; a body without `refreshToken` gives `400` `invalid_body`.

### `POST /v1/auth/sign-out`

Optional body `{"refreshToken": string}`, which is revoked. Needs no bearer, so a client with an expired access token can still sign out. Always `204` with no body.

### `GET /v1/me`

Needs `Authorization: Bearer <access token>`. Response `200`: `{id, email, displayName, favouriteCount}`. A missing, malformed or expired token gives `401` `unauthenticated`.

### `/v1/me/favourites/:kind/:id`

`kind` is `character`, `comic`, `event`, `series`, or one of the catalogue resources' `favourite_kind`s (`lib/src/generated/favourite_kinds.dart`, written by `mcgen fixtures` from `tool/mcgen/catalogue.yaml`, T-0087); anything else is `400` `invalid_parameter` with `parameter: "kind"`, whose message lists them all. `id` is any string. All three methods need the bearer (`401` `unauthenticated` otherwise).

| Method | Result |
|---|---|
| `GET` | `200` `{kind, id, favourite: true}`, or `404` `not_favourite` |
| `PUT` | `200` `{kind, id, favourite: true}`; idempotent |
| `DELETE` | `200` `{kind, id, favourite: false}`; idempotent |

Favourites are per user and kept until `reset()`, which also restores the seeded ones.

### `/v1/me/preferences`

Appearance preferences of the signed-in user, for the settings feature. Both methods need the bearer (`401` `unauthenticated` otherwise). The object (`GET` response, `PATCH` success, and `error.current` of a `409`):

```json
{"themeMode": "system", "density": "comfortable", "reduceMotion": false, "updatedAt": "2026-01-01T00:00:00.000Z", "version": 0}
```

| Key | Values |
|---|---|
| `themeMode` | `system` (default), `light`, `dark` |
| `density` | `comfortable` (default), `compact` |
| `reduceMotion` | `false` (default), `true` |

A user who never saved has the defaults, except that `u-101` starts with `themeMode: dark`. `version` is `0` until the first write and goes up by 1 on every successful `PATCH`, even when the values do not change. `updatedAt` is the fixed clock plus one second per write of that user (`version` seconds), so `version: 0` shows the clock itself. This differs from `mc_fixtures_library` (T-0047), whose `updatedAt` advances with one backend-wide write counter: here it depends on the user's `version` alone, so a test can compute it, and another user's writes never move it (Tech Lead decision, T-0061 review round). Preferences are kept per user until `reset()`, which restores the defaults and the `u-101` seed; they survive sign-out and a new sign-in. One user never sees another's.

`PATCH` takes `{"ifVersion": int, ...keys}`: only the keys present change, and the full updated object is returned. `ifVersion` must equal the current `version` (optimistic concurrency): of two writes with the same `ifVersion`, the first to arrive wins and the other gets `409`.

The checks run in this order and the first failure answers. A rejected request changes nothing.

| Order | Check | Status and `error.code` | `error.parameter` |
|---|---|---|---|
| 1 | no valid bearer | `401` `unauthenticated` | |
| 2 | body is not an object, or `ifVersion` is missing or not an int | `400` `invalid_body` | `ifVersion` |
| 3 | a key other than `ifVersion`, `themeMode`, `density`, `reduceMotion` | `400` `unknown_key` | the key |
| 4 | none of the three preference keys | `400` `empty_patch` | |
| 5 | `themeMode` not `system`, `light` or `dark` | `400` `invalid_theme_mode` | `themeMode` |
| 6 | `density` not `comfortable` or `compact` | `400` `invalid_density` | `density` |
| 7 | `reduceMotion` not a bool | `400` `invalid_reduce_motion` | `reduceMotion` |
| 8 | `ifVersion` is not the current `version` | `409` `version_conflict` | |

The `409` body is `{"error": {"code": "version_conflict", "message": ..., "current": <the object>}}`, so a client can re-apply its change on `current.version` or show the current values.

### Errors from the engine

| Status | `error.code` | When |
|---|---|---|
| 404 | `not_found` | No mock route (the body names the path) |
| 500 | `handler_error` | A handler threw |
| any | `injected_failure` | A `FailureRule` of kind `http(status)` |

## Scenarios

| Name | Effect |
|---|---|
| `identity.expired_token` | `POST /v1/auth/sign-in` hands out `mc-access-<userId>-expired` with a good refresh token, so the first authenticated request gets `401` and one refresh fixes it |
| `identity.server_error` | Every route of the table above fails with `500` |
| `identity.preferences_error` | Only `GET` and `PATCH /v1/me/preferences` fail, with `500` and the engine's `injected_failure` body; every other route works |
| `identity.preferences_conflict` | The next `PATCH /v1/me/preferences` that passes checks 1 to 7 answers `409` `version_conflict` with the current object and writes nothing; later ones are served normally. Its message is `Injected version conflict (scenario identity.preferences_conflict)`, unlike a real mismatch (`The preferences are at version N, not M`). Each selection of the scenario (`useScenario`) arms it once, with or without `reset()`; selecting it twice in a row is still one arming |

## Fixture sets

Named sets for feature tests (plan 05 §3.4), exported as `identityFixtureSets`.

| Set | Contents |
|---|---|
| `identity.default` | The nine routes, the users above, seeded favourites and preferences, and the four scenarios |
| `identity.empty` | The same routes with no seeded favourites (`favouriteCount` 0 for both users) and the same preferences; no scenarios |
| `identity.server_error` | The same routes, each answering `500` `server_error`; no scenarios |

## Snapshots

`test/contract/snapshots/*.json` pin one request each (`request`, `status`, `body`). A diff there is a contract change: regenerate with `fvm dart run utility/mc_fixtures_identity/tool/update_snapshots.dart`, review it, and update this file.

<!-- mcgen fixtures: generated domains (T-0087). Do not edit by hand; edit tool/mcgen/catalogue.yaml. -->
## Generated domains

`mcgen fixtures` writes these domains from `tool/mcgen/catalogue.yaml` (`lib/src/generated/`, `fixtures/generated_routes.json`). Every list is paged (`offset`, `limit` 1 to 100, default 20), filtered by `<title>StartsWith` (case-insensitive) and ordered by `orderBy` (`<title>` or `-<title>`, default `<title>`); a detail is `404` `<item>_not_found` for an unknown id. The data is the same in every run: no backend seed reaches it.

### `achievements` (`AchievementsMockDomain`)

A badge a reader can earn, with how many readers have it. 64 records, ids 510000 to 510063 in `name` order, from `Bronze Archivist` to `Silver Trivia Ace`.

| Route | Answer |
|---|---|
| `GET /v1/achievements` | the page envelope of `AchievementRecord.toJson()` |
| `GET /v1/achievements/:id` | one `AchievementRecord.toJson()` |

Scenarios: `achievements.empty`, `achievements.server_error`. Fixture sets: `identity.achievements`, `identity.achievements_empty`.

### `alerts` (`AlertsMockDomain`)

A notification in a reader's inbox, about a new issue, an event or the store. 64 records, ids 590000 to 590063 in `headline` order, from `Club news for you` to `Restock tonight`.

| Route | Answer |
|---|---|
| `GET /v1/alerts` | the page envelope of `AlertRecord.toJson()` |
| `GET /v1/alerts/:id` | one `AlertRecord.toJson()` |

Scenarios: `alerts.empty`, `alerts.server_error`. Fixture sets: `identity.alerts`, `identity.alerts_empty`.

### `avatars` (`AvatarsMockDomain`)

A picture a reader can use as their avatar, from the bundled art. 64 records, ids 520000 to 520063 in `name` order, from `Amber Comet` to `Violet Wolf`.

| Route | Answer |
|---|---|
| `GET /v1/avatars` | the page envelope of `AvatarRecord.toJson()` |
| `GET /v1/avatars/:id` | one `AvatarRecord.toJson()` |

Scenarios: `avatars.empty`, `avatars.server_error`. Fixture sets: `identity.avatars`, `identity.avatars_empty`.
<!-- mcgen fixtures: end -->

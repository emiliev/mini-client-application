# U-0018: the consumer preset's `--worker_max_instances` caps for DartKernelLink and DartFormat bound nothing

## Filing
- **Filed:** not yet (draft; the TL files).
- **Title:** `consumer.bazelrc`: `--worker_max_instances=DartKernelLink=1` / `DartFormat=1` do not bound the multiplex workers
- **Target:** https://github.com/SimpleSoftwareOrg/ai_rules_dart (issues; module `rules_dart`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands.

| | |
|---|---|
| Upstream | SimpleSoftwareOrg/ai_rules_dart, module `rules_dart` |
| Base | `rules_dart-v1.1.0` (`bdb14f9e`), `dart/consumer.bazelrc` |
| Kind / severity | docs / perf: a cap that does not do what its comment says. S4 (no wrong result) |
| Found by | the T-0098 review: the `.bazelrc` comment called the two pools multiplex while the preset caps them with the singleplex flag; measured in mini-client |
| Status | **Issue draft**, measured in mini-client on 2026-12-19 (not yet a standalone repro: the measurement needs a workspace big enough to run several format and link requests at once) |

Files: [`issue.md`](issue.md). Evidence: `documents/evidence/T-0098/review/item4_workers_plain.md`,
`item4_workers_ci.md`, `item4_workers_control.md`.

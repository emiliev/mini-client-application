# U-0001: `dart_codegen` re-runs on body edits anywhere in its closure

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart |
| Base | `e7163aab8f9171f54693cd1b99feb7d3cee9602d` (v0.28.3) |
| Kind / severity | perf / S3 (an opportunity well above 20 % on core-body edits) |
| Found by | T-0082 (K3.1 B1 E03, K4 precision), plan 04 X-10 |
| Status | **triaged → repro** (repro passes; no fork patch, no A/B yet). Nothing is filed (D12, Q-013) |

Files: [`issue.md`](issue.md) (the issue text, data only), [`evidence.md`](evidence.md),
[`repro/run.sh`](repro/run.sh) (self-contained, pinned to the upstream tags). No `pr.md` or `patch/`
yet: a fork patch and its A/B come first (plan 04 §10 stages 3 and 4).

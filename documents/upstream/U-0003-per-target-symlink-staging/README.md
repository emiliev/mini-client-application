# U-0003: per-target, per-file staging symlinks

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart |
| Base | `e7163aab8f9171f54693cd1b99feb7d3cee9602d` (v0.28.3) |
| Kind / severity | perf / S3 (null build 3 to 4× its target; action count super-linear in size) |
| Found by | T-0082 (K2.1, K9), plan 04 X-13 |
| Status | **triaged** (main-repo evidence and source reading; why these packages count as split is still to confirm; no repro, patch or A/B yet). Nothing is filed (D12, Q-013) |

Files: [`issue.md`](issue.md), [`evidence.md`](evidence.md).

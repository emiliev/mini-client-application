# U-0002: one codegen worker pool per builder shim

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart |
| Base | `e7163aab8f9171f54693cd1b99feb7d3cee9602d` (v0.28.3) |
| Kind / severity | perf / S2 (budget16 failure: clean tree peaks of 13.6 to 22.2 GiB against an 8 GiB cap) |
| Found by | T-0082 (K7, K8), plan 04 X-09 |
| Status | **triaged** (evidence from the main repo; no standalone repro, fork patch or A/B yet). Nothing is filed (D12, Q-013) |
| Against rules_dart-v0.38.0 (T-0091) | **Obsolete as written.** The per-builder shims (seven worker keys) are removed (`33b92b7e`); one generic runner, `DartBuildRunner`, runs every builder of a package under one worker key. Whether its resident workers repeat the memory problem is open and unmeasured here: our build runs no generator (ADR-0019) |

Files: [`issue.md`](issue.md), [`evidence.md`](evidence.md). Next: the arm-T cells of T-0082
(`--config=budget16` caps `DartCodegen` at 1) measure the cost of option 1.

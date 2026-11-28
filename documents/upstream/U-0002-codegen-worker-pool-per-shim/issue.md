<!-- U-0002 · repo: Mivr/ai_rules_dart · kind: perf · severity: S2 (16 GB budget) -->
# Each builder shim is its own worker pool: 20+ resident codegen workers hold 8 to 10 GiB

## Summary
`dart_codegen` runs every builder through a persistent worker (`supports-workers`,
`dart/private/dart_codegen.bzl:360`). The worker key includes the generator binary, so each builder shim
(freezed, json_serializable, retrofit, go_router, injectable shard, injectable aggregate, combining
shim) is its own pool, and Bazel's default `--worker_max_instances` (4) applies **per pool**. In a
69-package Flutter app with 7 shims, a clean simulator build leaves **22 `DartCodegen` workers resident,
Σ 8.4 GiB** (largest 760 MiB), plus 4 `DartAggregateCodegen` workers (Σ 1.1 GiB). That is 60 % of the
build's 13.6 GiB peak process-tree footprint. The workers stay alive, so every later edit starts with
them. A 16 GB laptop cannot hold this next to the IDE and a Simulator.

## Versions
ai_rules_dart v0.28.3 (`e7163aab8f9171f54693cd1b99feb7d3cee9602d`), ai_rules_flutter v0.30.2
(`876e263d65ca3eb33e4b05f9b0dc55affc5b3887`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13,
Xcode 26.2, macOS 26.x, Apple M4 Pro (14 cores, 48 GB)

## Reproduction
Any workspace with codegen through several shims: a clean `bazel build` of a target that needs them,
then BEP `buildMetrics.workerMetrics` (or `ps`). A self-contained repro (the U-0001 workspace with
freezed, json_serializable and go_router targets across 6 packages) is still to be written.

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| ios-debug clean (`--config=sim`, app with 157 codegen targets, 7 shims) | resident `DartCodegen` workers | a few, bounded in total | 22 (BEP), Σ 8,426 MiB |
| lint `//...` clean (176 codegen targets) | resident `DartCodegen` workers | same | 26, Σ 9,394 MiB |
| ios-debug core-utility body edit, warm | Σ codegen footprint during the build | small | 7.3 GiB of a 9.1 GiB tree |

## Evidence
`evidence.md`: BEP worker metrics, the sampler's per-class sums, and the spawns per shim.

## Analysis
- One pool per (mnemonic, generator binary, flags). `--worker_max_instances=DartCodegen=N` caps each
  pool at N, not the total, so the total is at most shims × N.
- Each worker resolves its own closure; with the Flutter framework in the closure (no summaries, see
  U-0001) a worker holds 600 to 800 MiB.
- `--experimental_shrink_worker_pool` (in the consumer preset) only shrinks under memory pressure.

## Proposed change
Changelog: `dart_codegen` builders share one worker pool and stay within a memory budget

Options, cheapest first:
1. Document a total budget for consumers: `--worker_max_instances=DartCodegen=1` plus
   `--experimental_total_worker_memory_limit_mb`. This is a consumer flag; it does not change the rules.
2. Declare a `resource_set` (memory) on `DartCodegen` actions, so the scheduler does not overlap more
   than the budget allows.
3. One multi-builder shim (one worker key) that dispatches on the request's builder id, so a single
   pool serves every builder.

## Validation
Not yet run: our arm T (`DartCodegen=1`) on the same tree, clean B1 and B3, gives the wall-time
cost and the footprint (pending in T-0082). Then an ABBA A/B with outputs byte-identical (O4).

# U-0002 evidence

All from T-0082 run `20261128T1642-S0-N-d510bc9` (69 packages, 11 features; exclusive window, AC power).

## BEP `workerMetrics`, clean builds (fresh output base, no disk cache)
| Build | `DartCodegen` workers | Σ MiB | Max MiB | `DartAggregateCodegen` workers | Σ MiB |
|---|---|---|---|---|---|
| ios-debug app (`--config=sim`) | 22 | 8,426 | 760 | 4 | 1,092 |
| device AOT `App.framework` | 21 | 8,241 | 751 | 4 | 1,072 |
| `test //...` | 22 | 6,031 | 587 | 5 | 1,177 |
| `build --config=lint //...` | 26 | 9,394 | 773 | 4 | 1,068 |

## Process-tree sampler (Σ `phys_footprint`, 250 ms)
| Build | Tree peak | Σ codegen class at its peak |
|---|---|---|
| ios-debug clean | 13.6 GiB | 8.3 GiB |
| lint clean | 22.2 GiB | 9.6 GiB |
| ios-debug, core-utility body edit (warm) | 9.1 GiB | 7.3 GiB |

## Spawns per shim (ios-debug clean, JSON exec log)
| Shim (`dart/ext/…`) | Spawns | Σ execution time | Median inputs |
|---|---|---|---|
| `injectable/shim_json.dill` | 54 | 99.7 s | 1,156 |
| `go_router/shim.dill` | 10 | 89.4 s | 5,210 |
| `freezed/shim.dill` | 49 | 13.9 s | 1,107 |
| `injectable/shim_config.dill` (aggregate) | 18 | 26.7 s | 707 |
| `_shared/combining_shim/bin.dill` | 27 | 0.7 s | 518 |
| `json_serializable/shim.dill` | 9 | 6.2 s | 626 |
| `retrofit/shim.dill` | 8 | 5.2 s | 1,015 |

Seven generator binaries make seven worker keys; at the default 4 instances per key that allows up to 28
resident processes, and 21 to 26 were observed.

### `consumer.bazelrc`: `--worker_max_instances=DartKernelLink=1` and `DartFormat=1` do not bound the multiplex workers

**Version:** `rules_dart-v1.1.0`, Bazel 9.3.0, macOS arm64.

`dart/consumer.bazelrc` (1.1.0) says it bounds the worker pools "to prevent multi-GB host RAM explosions" and sets,
among others,

```
common --worker_max_instances=DartKernelLink=1
common --worker_max_instances=DartFormat=1
```

In 1.1.0 both actions are multiplex workers (`DartKernelLink`: "Multiplexed: `linkOne()` is synchronous ...";
`DartFormat` likewise), with `supports-multiplex-workers` and without `supports-multiplex-sandboxing`.
`--worker_max_instances` sizes singleplex pools. A multiplex worker is one process per worker key, and the number
of requests it takes at once is `--worker_max_multiplex_instances` (default 8). So the two lines change nothing.

**Measured** (a 144-package workspace, a clean `build --aspects=…dart_analyze //...` with a fresh output base, no
disk cache, `--worker_verbose`, and a process sampler every 0.5 s), the same with and without `--worker_sandboxing`:

| Pool | Kind | Requests Bazel ran at once (multiplex proxies created) | Processes alive at once |
|---|---|---|---|
| `DartFormat` (cap 1) | non-sandboxed multiplex | 8 | 1 |
| `DartKernelLink` (cap 1) | non-sandboxed multiplex | 4 | 1 |
| `DartAnalyze` (cap 2) | singleplex | 2 | 2 |

Control, the same build of a subtree with `--worker_max_instances=<both>=4 --worker_max_multiplex_instances=<both>=2`:
`DartFormat` 2 requests at once (8 before), still one process; raising `--worker_max_instances` to 4 added no
process. `DartKernelLink` showed two processes (two worker keys in that build), 2 requests each.

**Suggestion:** if the intent is to bound memory, cap the requests: `--worker_max_multiplex_instances=DartKernelLink=N`
and `=DartFormat=N` (the process count is already 1 per key), or drop the two lines and say in the comment that a
multiplex worker is one process. Either way the comment ("one worker for heavy big-module/singleton pools")
should not list them as bounded by `--worker_max_instances`.

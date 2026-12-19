# T-0098 review item 4: workers in a clean `build --config=lint --config=ci //...`

Fresh output base, `--disk_cache=`, `--worker_verbose`; build exit 0. The preset caps DartKernelLink=1, DartFormat=1, DartAnalyze=2.

## Workers Bazel created (from `--worker_verbose`)

| Mnemonic (pool key) | Kind | Sandboxing | Created |
|---|---|---|---|
| DartAnalyze | worker | sandboxed singleplex | 2 |
| DartFormat | multiplex-worker | non-sandboxed multiplex | 8 |
| DartKernel | worker | sandboxed singleplex | 8 |
| DartKernelLink | multiplex-worker | non-sandboxed multiplex | 4 |

## Persistent worker processes seen by the sampler (every 0.5 s)

| Tool | Most alive at once | Distinct processes |
|---|---|---|
| analyzer_summary | 2 | 2 |
| format_runner | 1 | 1 |
| kernel_link | 1 | 2 |
| module_compiler | 8 | 8 |

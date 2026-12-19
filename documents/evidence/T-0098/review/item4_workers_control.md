# T-0098 review item 4, control: `--worker_max_instances=4` and `--worker_max_multiplex_instances=2` for DartKernelLink and DartFormat

Clean `build --config=lint --disk_cache= --worker_verbose --worker_max_instances=DartKernelLink=4 --worker_max_instances=DartFormat=4 --worker_max_multiplex_instances=DartKernelLink=2 --worker_max_multiplex_instances=DartFormat=2 //utility/...` (fresh output base); exit 0.

Multiplex proxies created, by mnemonic:
```
   2 Created new non-sandboxed multiplex DartFormat multiplex-worker
   4 Created new non-sandboxed multiplex DartKernelLink multiplex-worker
```
Processes alive at once (most) and distinct, by tool:
```
kernel_link: most alive at once 2, distinct 2
format_runner: most alive at once 2, distinct 1
```

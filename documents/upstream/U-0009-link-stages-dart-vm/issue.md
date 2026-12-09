<!-- U-0009 · repo: Mivr/ai_rules_dart (rules_dart) · kind: perf · severity: S4 locally, S3 under sandboxed or remote execution -->
# Every `DartKernelLink` declares the Dart VM and the SDK snapshots, which the AOT `kernel_link` never reads

## Summary
`kernel_link_action` declares the exec SDK's `runtime_files` as inputs and tools of every `DartKernelLink`: 16 files, 232 MiB on macOS arm64 (Dart 3.13.5):
- `dart` and `dartvm`, with their `.sym` files;
- the `kernel-service`, `dartdev_aot`, `dartdevc` and `dartdevc_aot` snapshots;
- the three `vm_platform*.dill` files, `libraries.json` and a few small files.

But `kernel_link` has been an AOT snapshot run by `dartaotruntime` since `1ed775a5`, and `dartaotruntime` is the only SDK file it needs.

In a repository with 500 tests and 506 links, a clean `bazel test //...` declares **114.5 GiB** of SDK input across its links. With the change it declares **2.3 GiB** (one file, 4.6 MiB, per link), and every test passes with the links forced into the sandbox.

How much this costs depends on how links run:
- **Persistent workers, local, unsandboxed (the default):** little. Tool files are not staged per request, and their digests are cached. Links are about 0.3 % of summed spawn time there.
- **In the sandbox** (`--worker_sandboxing`, `--strategy=DartKernelLink=sandboxed`, or a strategy without workers): 15 more symlinks to create and remove per link. That is 7,590 for 506 links in a clean test build, and the same per link in every incremental build.
- **Remote execution:** each link's input root is 227 MiB larger. A remote worker must materialize those files for every link it runs, unless its cache keeps them.
- **Action keys:** every link's key covers the 16 SDK digests, so the inputs Bazel checks per action grow with no change in what the link reads.

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), Bazel 9.3.0, Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: pure Dart, no pub packages. 4 libraries in a chain and 4 `dart_binary` targets in `kernel` mode, so there is one `DartKernelLink` each. It prints the SDK files each link declares (aquery). Then it builds with links in the sandbox and runs each linked kernel with the SDK's `dart`.

```
== SDK files declared by each DartKernelLink (aquery)
  16 SDK files: bin/dart, bin/dart.sym, bin/dartaotruntime, bin/dartvm, bin/dartvm.sym, bin/snapshots/dartdev_aot.dart.snapshot, bin/snapshots/dartdevc.dart.snapshot, bin/snapshots/dartdevc_aot.dart.snapshot, bin/snapshots/kernel-service.dart.snapshot, lib/_internal/allowed_experiments.json, lib/_internal/vm_platform.dill, lib/_internal/vm_platform_product.dill, lib/_internal/vm_platform_strong.dill, lib/libraries.json, revision, version
  (the same for each of the 4 links)
== build and run with links in the sandbox (no worker)
main1: 1
main2: 2
main3: 3
main4: 4
```

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| any `DartKernelLink` with an AOT `kernel_link` | SDK files declared | 1 (`dartaotruntime`) | 16 (232 MiB) |
| clean `bazel test //...`, 506 links | SDK bytes declared over all links | 2.3 GiB | 114.5 GiB |

## Analysis
- **Where** (`rules_dart-v0.44.0`): `dart/private/dart_kernel.bzl` `kernel_link_action`, in the `exec_sdk != None` branch:

  ```starlark
  launch = aot_tool_launch(ctx, "_kernel_link", exec_sdk, exec_sdk.compile_files)
  ...
  link_tools.extend(launch.inputs)          # the tool and dartaotruntime
  ...
  transitive_inputs = [dep_kmods, exec_sdk.runtime_files]
  link_tool_depsets = [exec_sdk.runtime_files]
  ```

  `runtime_files` is, in the toolchain's own words, "the SDK files a test needs at run time to run a compiled kernel" (`dart/toolchain.bzl`). That is the VM and what it loads.
- **Why it is there.** Before `1ed775a5` ("perf(dart): run kernel_link and analyzer_summary as AOT snapshots", 2026-11-10), the link tool was a kernel started under `dart`, which needs exactly those files. That commit switched the executable to `aot_tool_launch`, whose `inputs` already hold `dartaotruntime`, but left the two `runtime_files` lines in place.
- **The kernel form still needs them:** `aot_tool_launch` returns `dart` as the executable when a tool is not an AOT snapshot. So the narrow fix keeps the runtime files for that case only.

## Proposed change
Changelog: `DartKernelLink` actions no longer take the Dart VM and SDK snapshots as inputs

Declare `exec_sdk.runtime_files` only when `launch.executable == exec_sdk.dart`:

```starlark
runtime = [exec_sdk.runtime_files] if launch.executable == exec_sdk.dart else []
transitive_inputs = [dep_kmods] + runtime
link_tool_depsets = runtime
```

A patch with a test (`//dart/tests:aot_tools_test_link_stages_no_vm`: a link declares `dartaotruntime` and none of the VM-only files) is in `patch/`. The worker key changes once, because the tool files change; workers restart once after the upgrade.

## Validation
- **The repro with the patch:** 1 SDK file per link; the four binaries print the same output with the links in the sandbox.
- **Fork tests** (macOS, Dart 3.13.5):
  - the new test fails on the release and passes with the change;
  - `//dart/tests:all` passes (473 tests).
- **Downstream** (500 tests, 506 links, every link forced into the sandbox with `--strategy=DartKernelLink=sandboxed`): 500 of 500 tests pass, with the same JUnit case set (5,592 cases) as without the change. Each link declared 1 SDK file instead of 16.

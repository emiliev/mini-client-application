# U-0009 evidence

## Standalone repro (`repro/run.sh`, `rules_dart-v0.44.0`, Bazel 9.3.0, macOS arm64, Dart 3.13.5)
Before:
```
== SDK files declared by each DartKernelLink (aquery)
  16 SDK files: bin/dart, bin/dart.sym, bin/dartaotruntime, bin/dartvm, bin/dartvm.sym, bin/snapshots/dartdev_aot.dart.snapshot, bin/snapshots/dartdevc.dart.snapshot, bin/snapshots/dartdevc_aot.dart.snapshot, bin/snapshots/kernel-service.dart.snapshot, lib/_internal/allowed_experiments.json, lib/_internal/vm_platform.dill, lib/_internal/vm_platform_product.dill, lib/_internal/vm_platform_strong.dill, lib/libraries.json, revision, version
  (x4)
== build and run with links in the sandbox (no worker)
main1: 1
main2: 2
main3: 3
main4: 4
```
After (`PATCH=…`):
```
== SDK files declared by each DartKernelLink (aquery)
  1 SDK files: bin/dartaotruntime
  (x4)
== build and run with links in the sandbox (no worker)
main1: 1
main2: 2
main3: 3
main4: 4
```

## A consumer: 343 Flutter and 157 Dart tests, 506 links
A clean `bazel test //...`, no disk cache, JSON execution log. SDK files are those under the Flutter SDK's `dart-sdk/`, which is the exec Dart SDK there.

| | Links run as | SDK files per link (median) | SDK MiB per link (median) | SDK GiB over all links | Tests | JUnit cases |
|---|---|---|---|---|---|---|
| release | persistent worker (default) | 16 | 231.7 | 114.5 | 500 of 500 pass | 5,592 |
| with the change, links forced into the sandbox (`--strategy=DartKernelLink=sandboxed`) | `darwin-sandbox` | 1 | 4.6 | 2.3 | 500 of 500 pass | 5,592, identical |

- **No undeclared read:** in the sandbox an undeclared read fails, and none did.
- **Share of spawn time:** links are 0.3 % of summed spawn time with workers in the release run, so locally with workers the change is close to free. The saving is per sandboxed or remote link.

## Fork tests
- `//dart/tests:aot_tools_test_link_stages_no_vm` fails on the release (`dartvm`, `kernel-service.dart.snapshot`, `dartdevc.dart.snapshot`, `dartdev_aot.dart.snapshot` are inputs) and passes with the change.
- `//dart/tests:all`: 473 pass.
- Both were run with Dart 3.13.5 and `RULES_DART_TOOLS=source` set locally (the separate macOS issue).

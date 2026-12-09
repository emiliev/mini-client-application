# On macOS arm64, Dart 3.14.2's `dartaotruntime` is killed running the rules' prebuilt AOT tools, so builds fail with the default SDK

## What happens
With `rules_dart-v0.44.0` and no SDK request (the default is Dart 3.14.2), a build on macOS arm64 fails at the first action that runs one of the rules' prebuilt AOT tools under `dartaotruntime`.
- **As a persistent worker,** the tool dies without a response.
- **Outside a worker,** the action fails with `(Killed): dartaotruntime failed`.

Running the tool directly exits 137 (SIGKILL) with no output.

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), Bazel 9.3.0, macOS 26 (Darwin 25.6) on an Apple M4 Pro.

## Reproduction
`repro/run.sh` writes a pure-Dart workspace pinned to the release archive: one `dart_binary` over the pub package `path`. It builds it three times, each on a fresh output base. Two runs in the same work directory print the same:

```
== bazel build //:main
  A_defaults: exit 1
      Compiling Dart kernel module ../ai_rules_dart++pub+dart_pub__path/path.kmod failed: Worker process did not return a WorkResponse
  B_sdk_3_13_5: exit 0
  C_sdk_3_13_5_tools_from_source: exit 0
```

- **A, the defaults:** the build fails.
- **B, with `dart.toolchain(dart_version = "3.13.5")`:** builds.
- **C, B plus `--repo_env=RULES_DART_TOOLS=source`:** builds.

## Why (as far as we can tell)
- The rules compile their AOT tools (the module compiler, `kernel_link`, the pub archive scanner) to `app-aot-elf` snapshots. The release's prebuilt `macos-arm64` tools are snapshots of that kind too.
- On macOS arm64, Dart 3.14.2's `dartaotruntime` is killed loading an ELF snapshot:
  - the prebuilt scanner and the prebuilt `kernel_link.aot`;
  - a scanner the rules compile from source with 3.14.2.
- Dart 3.13.5's `dartaotruntime` runs the same source-built ELF scanner.
- Stock `dart compile aot-snapshot`, on 3.13.5 and on 3.14.2, writes a **Mach-O** snapshot, and that runs.
- The prebuilt archive's Mach-O `exe` tools, such as `kernel_launcher`, run.

## Also seen, in a larger Flutter workspace (not reproduced by the script above)
In a 144-package Flutter workspace with a `flutter.pub` hub, on the same versions plus `rules_flutter-v0.49.0`, the failure comes earlier, at fetch time. Every pub package fetch fails:

```
pub package "mocktail": cannot scan its archive: the header scanner failed (exit 137):
```

There, `dart.toolchain(dart_version = "3.13.5")` alone was not enough: the prebuilt scanner is used whenever the release table lists the host, whatever SDK the workspace selects. Only `dart.toolchain(dart_version = "3.13.5")` together with `--repo_env=RULES_DART_TOOLS=source` fetched.

Steps there:
1. remove both settings;
2. run `bazel build` of any target with pub dependencies on a fresh output base.

A small workspace with a `flutter.pub` hub over `path` did not reproduce the fetch-time failure with 3.13.5 alone, so the condition is not fully isolated.

## Environment
macOS 26 (Darwin 25.6), Apple M4 Pro, Bazel 9.3.0. The runtime is signed (team S8QB4VV633, hardened runtime, `disable-library-validation`). Upstream's macOS CI legs may run on an older macOS, which could be why they pass.

## Workaround
```starlark
dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")
dart.toolchain(dart_version = "3.13.5")
```
```
common --repo_env=RULES_DART_TOOLS=source
```

## Suggested fix
- On macOS, write Mach-O AOT snapshots, as `dart compile aot-snapshot` does: let `gen_snapshot` pick the host's format instead of forcing `app-aot-elf`.
- Or ship the macOS tools as `exe`.
- Add a macOS test that builds with the default SDK.

# On macOS arm64 the pub archive scanner is SIGKILLed (exit 137) with the default Dart 3.14.2, so no pub package can be fetched

## What happens
With `rules_dart-v0.44.0` / `rules_flutter-v0.49.0` and no SDK request, every pub package fetch fails:

```
pub package "mocktail": cannot scan its archive: the header scanner failed (exit 137):
```

Exit 137 is SIGKILL. Running the fetched scanner directly gives the same: `dartaotruntime scanner --help` exits 137 with no output.

## Why (as far as we can tell)
- The rules compile the scanner (`pub_scanner_repo.bzl`) and their other AOT tools to `app-aot-elf` snapshots.
- On macOS arm64:
  - Dart 3.14.2's `dartaotruntime`, the default SDK since 0.40 (`c52f796b`), is killed loading an ELF snapshot. This holds for the prebuilt `macos-arm64` scanner and for one the rules compile from source with 3.14.2, and also for the prebuilt `kernel_link.aot`.
  - Dart 3.13.5's `dartaotruntime` runs the same source-built ELF scanner.
  - Stock `dart compile aot-snapshot`, on 3.13.5 and on 3.14.2, writes a **Mach-O** snapshot, and that runs.
- The prebuilt archive's Mach-O `exe` tools, such as `kernel_launcher`, run.
- The prebuilt scanner is chosen whenever the release table lists the host, whatever SDK the workspace selects. So `dart.toolchain(dart_version = "3.13.5")` alone does not help; `--repo_env=RULES_DART_TOOLS=source` is needed as well.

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
- Add a macOS test that runs the scanner under the default SDK.

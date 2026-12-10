## Summary
If a `flutter_library` between an app and an asset-declaring package does not list its own `pubspec.yaml` in `data`, the app's bundle loses the assets of every package reached only through it. The build passes with no error and no warning.

Downstream, an app built green with all 72 images of a fixture package missing: one wiring library had no pubspec in `data`. It was noticed only later.

## Versions
ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), ai_rules_dart `rules_dart-v0.44.0`, Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon. First seen on `rules_flutter-v0.42.0`.

## Reproduction
`repro/run.sh`: `media` (its pubspec declares `assets/logo.txt`) ← `mid` ← an app (`flutter_application` with its own pubspec, depending on `mid`). It builds the app twice:

```
== the app's bundle
  with_mid_pubspec: logo.txt in the app's bundle: 1; warnings in the build output: 0
  without_mid_pubspec: logo.txt in the app's bundle: 0; warnings in the build output: 0
```

## Expected and actual
| Flow | Expected | Actual |
|---|---|---|
| `mid` without `pubspec.yaml` in `data` | `logo.txt` bundled, or the build fails naming `mid` | not bundled; build green; no warning |

## Analysis
- **The asset tool builds pub's package graph from the package config** (`flutter/private/assets_tool/flutter_assets_tool.dart`, `_packageGraph`, about 497–560). A package that is not in the lock's graph takes its dependencies from its own `pubspec.yaml` under its root (line 535). A pubspec that is not an input does not exist in the sandbox, so `existsSync()` is false and the package gets an empty dependency list.
- **So the graph stops at `mid`.** The tool's asset collection walks the graph from the root, so it never reaches `media`, and `media`'s assets are not bundled.
- **Nothing reports it.** The check below the graph (`absent`) covers only the root's own dependencies.

## Proposed change
Changelog: A Flutter package without its `pubspec.yaml` among its files fails the bundle, naming it

Either:
- **(a)** in `_packageGraph`, fail with the package's name and the target to fix when a package of the config has no pubspec input and the root's graph would pass through it (a first-party package of the closure); or
- **(b)** have `flutter_library` add its package's `pubspec.yaml` to its own files when the macro finds one, as the project macros already do for tests.

(b) prevents the mistake, and (a) catches it for hand-written rules. No patch: which one is upstream's choice. A one-line fail in (a) would be easy to add.

**Our guard meanwhile:** a CI check that every `flutter_library` lists its `pubspec.yaml` in `data`.

---
Checked against the newest releases on 2026-12-10: `rules_flutter-v0.50.0` changes none of the source files named above (it re-lists a Flutter 3.44 patch version), `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no rules_dart change since it.

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# A `flutter_library` whose `data` does not list its own `pubspec.yaml` silently drops the
# assets of every package behind it from the app's bundle: the asset tool's package graph has no
# entry for that package's dependencies, and nothing fails or warns.
#
#   run.sh [WORKDIR]            on the release tags
#   U0006=1 run.sh [WORKDIR]    without the macOS settings below
#
# Workspace: `media` (a flutter_library whose pubspec declares one asset) <- `mid` <- an app `app`
# (`flutter_application`). Builds the app's bundle twice: with `mid`'s pubspec in `data`, and
# without it, and prints the asset files in the bundle and the warnings in the build output.
# Expected: the asset is bundled both times, or the second build fails naming `mid`.
# Actual on rules_flutter-v0.49.0: 1 file, then 0, and the build passes with no warning.
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), Flutter 3.47.7 for
# `pub get` (FLUTTER, default `fvm flutter`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0004}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-fvm flutter}"
mkdir -p "$WORK"
cd "$WORK"
echo "== workspace: $WORK"
echo "9.3.0" > .bazelversion
echo '{"flutter": "3.47.7"}' > .fvmrc
cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --incompatible_exclude_starlark_flags_from_exec_config
build --disk_cache=
EOF
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "u0004_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")
bazel_dep(name = "ai_rules_flutter", version = "0.49.0", repo_name = "rules_flutter")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

archive_override(
    module_name = "ai_rules_flutter",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_flutter-v0.49.0/rules_flutter-v0.49.0.tar.gz"],
    integrity = "sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30=",
    strip_prefix = "rules_flutter-0.49.0",
)

EOF
if [[ -z "${U0006:-}" ]]; then
  printf 'dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")\ndart.toolchain(dart_version = "3.13.5")\n\n' >> MODULE.bazel
fi
cat >> MODULE.bazel <<'EOF'
flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(name = "deps", lock = "//:pubspec.lock")
use_repo(flutter, "deps", "flutter_toolchains")

register_toolchains("@flutter_toolchains//:all")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.project(lock = "//:pubspec.lock")
EOF
cat > pubspec.yaml <<'EOF'
name: u0004_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - media
  - mid
  - app
EOF
echo 'exports_files(["pubspec.lock"])' > BUILD.bazel
mkdir -p media/lib media/assets mid/lib app/lib
printf 'name: media\npublish_to: none\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\ndependencies:\n  flutter:\n    sdk: flutter\nflutter:\n  assets:\n    - assets/logo.txt\n' > media/pubspec.yaml
echo "logo" > media/assets/logo.txt
echo "const logo = 'packages/media/assets/logo.txt';" > media/lib/media.dart
cat > media/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "media",
    srcs = ["lib/media.dart"],
    package_name = "media",
    data = ["pubspec.yaml", "assets/logo.txt"],
    visibility = ["//visibility:public"],
    deps = ["@deps//:flutter"],
)
EOF
printf 'name: mid\npublish_to: none\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\ndependencies:\n  media: any\n  flutter:\n    sdk: flutter\n' > mid/pubspec.yaml
echo "export 'package:media/media.dart';" > mid/lib/mid.dart
write_mid() {  # write_mid <data>
  cat > mid/BUILD.bazel <<EOF
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "mid",
    srcs = ["lib/mid.dart"],
    package_name = "mid",
    data = $1,
    visibility = ["//visibility:public"],
    deps = ["//media", "@deps//:flutter"],
)
EOF
}
printf 'name: app\npublish_to: none\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\ndependencies:\n  mid: any\n  flutter:\n    sdk: flutter\n' > app/pubspec.yaml
cat > app/lib/main.dart <<'EOF'
import 'package:flutter/widgets.dart';
import 'package:mid/mid.dart';

void main() => runApp(const Text(logo, textDirection: TextDirection.ltr));
EOF
cat > app/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_application")

flutter_application(
    name = "app",
    main = "lib/main.dart",
    pubspec = "pubspec.yaml",
    deps = ["//mid", "@deps//:flutter"],
)
EOF
write_mid '["pubspec.yaml"]'
"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
bundle() {  # bundle <case>
  "${BZ[@]}" build //app > "$1.log" 2>&1 || { tail -20 "$1.log"; exit 1; }
  local bin; bin="$("${BZ[@]}" info bazel-bin 2>/dev/null)"
  local n; n="$(find -L "$bin/app" -path '*flutter_assets*' -name logo.txt 2>/dev/null | wc -l | tr -d ' ')"
  echo "  $1: logo.txt in the app's bundle: $n; warnings in the build output: $(grep -ci warning "$1.log" || true)"
}
echo "== the app's bundle"
bundle with_mid_pubspec
write_mid '[]'
bundle without_mid_pubspec
````

</details>
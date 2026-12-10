## Summary
In a package whose `l10n.yaml` the `flutter` extension read, the `flutter_library`, `flutter_application` and `flutter_test` macros:
- declare a `flutter_gen_l10n` target (`_gen_l10n`) and a library of its outputs (`_l10n`);
- add that library to the target's `deps`;
- drop the copies of the generated files from a list `srcs`.

There is no attribute or flag to say "the generated files are committed; compile those". A repository that commits generated code and runs no generator in the build (to keep builds fast and reproducible without the generators) cannot keep an `l10n.yaml` next to its ARB files.

## Versions
ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), ai_rules_dart `rules_dart-v0.44.0`, Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon. Since `89d90571`.

## Reproduction
`repro/run.sh`: one package with `l10n.yaml`, an ARB file, and the output of `flutter gen-l10n` committed under `lib/l10n/`, globbed into the library's `srcs`. Nothing is built:

```
== committed by gen-l10n: lib/l10n/app_localizations.dart lib/l10n/app_localizations_en.dart
== implicit targets in //ui
  flutter_gen_l10n rule //ui:_gen_l10n
  flutter_library rule //ui:_l10n
== gen-l10n actions in the library's graph
  1 total action.
    FlutterGenL10n: 1
== committed generated files the library's srcs keep
  //ui:lib/ui.dart
```

## Expected and actual
| Flow | Expected | Actual |
|---|---|---|
| a package with `l10n.yaml` and committed gen-l10n output, opting out | the committed files are compiled, no `FlutterGenL10n` | no opt-out: gen-l10n runs in the build, and the committed files are dropped from `srcs` |

## Analysis
`flutter/private/flutter_gen_l10n.bzl` `l10n_attach` (245–) runs for every target in a project with localizations. It returns early only for a non-main repository, a package without an index entry, or a target outside `lib/` when not `always`. Neither the rule's attributes nor a build setting are consulted. Stock Flutter has no opt-out either: with an `l10n.yaml`, `flutter: generate: true` is required, and `flutter build` regenerates. But stock writes into the source tree, so the committed copies and the generated ones are the same files. Under Bazel they are two copies, and the committed one is silently dropped.

## Proposed change
Changelog: `gen_l10n = False` keeps committed l10n files instead of generating them in the build

An attribute that `l10n_attach` reads first (`gen_l10n = False`: leave `srcs` and `deps` as written), or a build setting for the whole repository. No patch: the shape (attribute, setting, or both) is upstream's choice; the macro change itself is a few lines.

**Our workaround:** no `l10n.yaml` next to the committed output. Our generator passes the options as flags, and a CI check fails if a generator action appears in the build.

---
Checked against the newest releases on 2026-12-10: `rules_flutter-v0.50.0` changes none of the source files named above (it re-lists a Flutter 3.44 patch version), `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no rules_dart change since it.

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# A package with an `l10n.yaml` gets gen-l10n in the build (a `_gen_l10n` target and a
# `FlutterGenL10n` action), and its committed copies of the generated files are left out of the
# library's `srcs`, with no attribute or flag to keep the committed ones instead.
#
#   run.sh [WORKDIR]            on the release tags
#   U0006=1 run.sh [WORKDIR]    without the macOS settings below
#
# Workspace: one Flutter package `ui` with `l10n.yaml`, `lib/l10n/app_en.arb`, and the generated
# `lib/l10n/app_localizations*.dart` committed (as `flutter gen-l10n` writes them), listed by
# `glob(["lib/**/*.dart"])`. Prints the implicit targets, the gen-l10n actions and which committed
# files the library's `srcs` keep. Nothing is built.
# Expected: a way to say "the generated files are committed; do not generate". Actual: none.
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), Flutter 3.47.7 for
# `pub get` and `gen-l10n` (FLUTTER, default `fvm flutter`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0005}"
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
module(name = "u0005_repro")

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
name: u0005_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - ui
EOF
echo 'exports_files(["pubspec.lock"])' > BUILD.bazel
mkdir -p ui/lib/l10n
cat > ui/pubspec.yaml <<'EOF'
name: ui
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: any
flutter:
  generate: true
EOF
printf 'arb-dir: lib/l10n\ntemplate-arb-file: app_en.arb\noutput-localization-file: app_localizations.dart\noutput-dir: lib/l10n\n' > ui/l10n.yaml
printf '{\n  "@@locale": "en",\n  "hello": "Hello"\n}\n' > ui/lib/l10n/app_en.arb
cat > ui/lib/ui.dart <<'EOF'
export 'l10n/app_localizations.dart';
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "ui",
    srcs = glob(["lib/**/*.dart"]),
    package_name = "ui",
    data = ["pubspec.yaml", "l10n.yaml"] + glob(["lib/l10n/*.arb"]),
    deps = ["@deps//:flutter", "@deps//:flutter_localizations", "@deps//:intl"],
)
EOF
"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }
(cd ui && "${FLUTTER[@]}" gen-l10n > ../gen_l10n.log 2>&1) || { cat gen_l10n.log; exit 1; }
echo "== committed by gen-l10n: $(cd ui && ls lib/l10n/*.dart | tr '\n' ' ')"

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
echo "== implicit targets in //ui"
"${BZ[@]}" query 'kind(".*", //ui:all) except //ui:ui' --output=label_kind 2>/dev/null | sed 's/^/  /'
echo "== gen-l10n actions in the library's graph"
"${BZ[@]}" aquery 'mnemonic("FlutterGenL10n", deps(//ui:ui))' --output=summary 2>/dev/null | grep -E "FlutterGenL10n|total action" | sed 's/^/  /'
echo "== committed generated files the library's srcs keep"
"${BZ[@]}" query 'labels(srcs, //ui:ui)' 2>/dev/null | sed 's/^/  /'
````

</details>
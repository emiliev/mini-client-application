## Summary
- **A `-c dbg` app compiles every library of its closure again,** as `<name>.app_debug[.tracked].flutter.kmod` in `darwin_arm64-dbg`.
- **The `flutter_test` targets over the same libraries** compiled `<name>.flutter.kmod` in the top-level configuration (`fastbuild` by default).
- **No module is shared** between the two, so a developer who runs the tests and builds the simulator app compiles each library twice, and once more after each body edit.

Downstream (144 packages; the sim app is built with `-c dbg`, as the simulator needs a debug app), the app's closure is 167 libraries.
- **Clean:** all 167 are compiled again after a clean `bazel test //...` in the same output base, with 0 identical outputs. That was measured on `rules_dart-v0.38.0`; on `v0.44.0`, `aquery` of the `-c dbg` app shows 201 `DartKernel` actions in `darwin_arm64-dbg`.
- **Edits:** a body edit in a shared library costs 2 module compiles (app and tests) instead of 1.

## Versions
ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), ai_rules_dart `rules_dart-v0.44.0`, Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: `core` (pure Dart) ← `ui` (Flutter) ← a `flutter_application`, with a `dart_test` on `core` and a `flutter_test` on `ui`. One output base, no disk cache:

```
  test           DartKernel for //core and //ui: 3  darwin_arm64-fastbuild core.flutter.kmod; darwin_arm64-fastbuild ui.flutter.kmod; darwin_arm64-fastbuild-ST-5d9b44f4dbf9 core.kmod
  app_fastbuild  DartKernel for //core and //ui: 0
  app_dbg        DartKernel for //core and //ui: 2  darwin_arm64-dbg core.app_debug.tracked.flutter.kmod; darwin_arm64-dbg ui.app_debug.tracked.flutter.kmod
```

- **`fastbuild` app:** it compiles no module; its kernel is whole-program.
- **`-c dbg` app:** it compiles both libraries again.

## Why (the action keys)
For a core utility library downstream, the `-c dbg` app's module compile and the test's differ in:
- **the configuration:** `darwin_arm64-dbg` against `darwin_arm64-fastbuild`, so every output path differs;
- **the output stem:** `.app_debug.tracked.flutter` against `.flutter`. `flutter_kernel_module.bzl` (1136–1141, 1208) gives the application's aspect its own stem "so they never collide with the `flutter_test` aspect's outputs for a library both reach in one configuration";
- **two flags:** `--track-widget-creation` (`track_widget_creation`, default True, as stock `flutter run`) and `--output-env-record` (flavour module sharing).

Everything else is the same: target `flutter`, the patched platform dill, the scheme and the sources.

## Expected and actual
Works as designed: the app's modules are compiled with `--track-widget-creation`, the tests' without. The question for the maintainers: when an app sets `track_widget_creation = False` and its configuration equals the tests' (both `-c dbg`), its module compile is the test's plus `--output-env-record`. Could the two then share one module, with one stem and one output? Users who build the app and run the tests on one machine would compile once.

**Workspace side, for scale.**
- Running the tests with `-c dbg` alone does not help: the stem and `--track-widget-creation` still differ.
- Dropping `-c dbg` from the app build makes the app whole-program (no modules); whether the simulator app rules accept a `fastbuild` app we have not checked.
- So there is nothing to change on our side today; this is a cost to know.

---
Checked against the newest releases on 2026-12-10: `rules_flutter-v0.50.0` changes none of the source files named above (it re-lists a Flutter 3.44 patch version), `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no rules_dart change since it.

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# A debug app and the Flutter tests over the same libraries share no compiled module. The
# app compiles every library again as `<name>.app_debug.tracked.flutter.kmod`
# (`--track-widget-creation`, the flavour environment record), where `flutter_test` compiled
# `<name>.flutter.kmod`; under `-c dbg` the configuration differs as well.
# Runs `bazel test //...`, then `bazel build //app` (the tests' configuration) and
# `bazel build -c dbg //app`, each with an execution log (no disk cache, one output base), and
# prints the DartKernel spawns each build ran for //core and //ui.
#
#   run.sh [WORKDIR]            on the release tags
#   U0006=1 run.sh [WORKDIR]    without the macOS settings below
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), Flutter 3.47.7 for
# `pub get` (FLUTTER, default `fvm flutter`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0012}"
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
module(name = "u0012_repro")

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
name: u0012_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - core
  - ui
  - app
EOF
echo 'exports_files(["pubspec.lock"])' > BUILD.bazel
mkdir -p core/lib core/test ui/lib ui/test
cat > core/pubspec.yaml <<'EOF'
name: core
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dev_dependencies:
  test: any
EOF
echo "int twice(int n) => n * 2;" > core/lib/core.dart
cat > core/test/core_test.dart <<'EOF'
import 'package:core/core.dart';
import 'package:test/test.dart';

void main() => test('twice', () => expect(twice(2), 4));
EOF
cat > core/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library", "dart_test")

dart_library(
    name = "core",
    srcs = ["lib/core.dart"],
    package_name = "core",
    data = ["pubspec.yaml"],
    visibility = ["//visibility:public"],
)

dart_test(
    name = "core_test",
    main = "test/core_test.dart",
    deps = [":core", "@deps//:test"],
)
EOF
cat > ui/pubspec.yaml <<'EOF'
name: ui
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  core: any
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
EOF
cat > ui/lib/ui.dart <<'EOF'
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';

Widget label(int n) => Text('${twice(n)}', textDirection: TextDirection.ltr);
EOF
cat > ui/test/ui_test.dart <<'EOF'
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

void main() {
  testWidgets('label', (tester) async {
    await tester.pumpWidget(label(2));
    expect(find.text('4'), findsOneWidget);
  });
}
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")

flutter_library(
    name = "ui",
    srcs = ["lib/ui.dart"],
    package_name = "ui",
    visibility = ["//visibility:public"],
    data = ["pubspec.yaml"],
    deps = ["//core", "@deps//:flutter"],
)

flutter_test(
    name = "ui_test",
    main = "test/ui_test.dart",
    package_name = "ui",
    deps = [":ui", "@deps//:flutter_test"],
)
EOF
mkdir -p app/lib
cat > app/pubspec.yaml <<'EOF'
name: app
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  ui: any
  flutter:
    sdk: flutter
EOF
cat > app/lib/main.dart <<'EOF'
import 'package:flutter/widgets.dart';
import 'package:ui/ui.dart';

void main() => runApp(label(1));
EOF
cat > app/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_application")

flutter_application(
    name = "app",
    main = "lib/main.dart",
    deps = ["//ui", "@deps//:flutter"],
)
EOF
"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
kernels() {  # kernels <name>: the DartKernel spawns of //core and //ui in that build
  python3 -I - "$WORK/$1.json" "$1" <<'PY'
import json, sys
dec = json.JSONDecoder(); buf = open(sys.argv[1]).read(); i = 0; rows = []
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    if o.get("mnemonic") == "DartKernel" and o.get("targetLabel") in ("//core:core", "//ui:ui"):
        out = [p["path"] for p in o["actualOutputs"] if p["path"].endswith("kmod/0.dill")]
        rows.append(out[0].split("/")[1] + " " + out[0].split("/")[-2] if out else o["targetLabel"])
print("  %-14s DartKernel for //core and //ui: %d  %s" % (sys.argv[2], len(rows), "; ".join(sorted(rows))))
PY
}
run() {  # run <name> <command> <args...>
  local name="$1"; shift
  "${BZ[@]}" "$@" --execution_log_json_file="$WORK/$name.json" --noexecution_log_sort > "$name.log" 2>&1 || { tail -20 "$name.log"; exit 1; }
  kernels "$name"
}
run test test //...
run app_fastbuild build //app
run app_dbg build -c dbg //app
````

</details>
#!/bin/bash
# fixtures.sh WORK FONT [PATCH]: the T-0095 Verifier's exemption fixtures on the release tags (PATCH: patched + flag).
set -euo pipefail
WORK="$1"; FONT="$2"; PATCH="${3:-}"
mkdir -p "$WORK"; cd "$WORK"
echo "9.3.0" > .bazelversion
echo '{"flutter": "3.47.7"}' > .fvmrc
cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --incompatible_exclude_starlark_flags_from_exec_config
common --repo_env=RULES_DART_TOOLS=source
common --disk_cache=
EOF
patches=""
if [[ -n "$PATCH" ]]; then
  mkdir -p patches; cp "$PATCH" patches/0001.patch
  echo 'exports_files(glob(["*.patch"]))' > patches/BUILD.bazel
  patches='    patch_strip = 1,
    patches = ["//patches:0001.patch"],'
  echo "common --@rules_flutter//flutter:test_assets=//:test_assets" >> .bazelrc
fi
cat > MODULE.bazel <<EOF
module(name = "verifier_fixtures")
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
$patches
)
dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")
dart.toolchain(dart_version = "3.13.5")
flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(name = "deps", lock = "//:pubspec.lock")
use_repo(flutter, "deps", "flutter_toolchains")
register_toolchains("@flutter_toolchains//:all")
EOF
cat > pubspec.yaml <<'EOF'
name: fx_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - owna
  - libb
  - tb
  - libc
  - tc
EOF
{
  if [[ -n "$PATCH" ]]; then
    echo 'load("@rules_flutter//flutter:defs.bzl", "flutter_test_assets")'
    echo 'flutter_test_assets(name = "test_assets", testonly = True, deps = ["@deps//:flutter_test"])'
  fi
  echo 'exports_files(["pubspec.lock"])'
} > BUILD.bazel

dev='dev_dependencies:
  flutter_test:
    sdk: flutter'
testsrc='import "package:flutter_test/flutter_test.dart";
void main() { test("runs", () { expect(1, 1); }); }'

# A: a test whose own pubspec names an asset.
mkdir -p owna/assets owna/test owna/lib
echo hello-a > owna/assets/a.txt
cat > owna/pubspec.yaml <<EOF
name: owna
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
$dev
flutter:
  assets:
    - assets/a.txt
EOF
echo "$testsrc" > owna/test/owna_test.dart
cat > owna/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_test")
flutter_test(
    name = "owna_test",
    main = "test/owna_test.dart",
    package_name = "owna",
    pubspec = "pubspec.yaml",
    pubspec_srcs = ["assets/a.txt"],
    deps = ["@deps//:flutter", "@deps//:flutter_test"],
)
EOF

# B: a library whose pubspec declares an asset and a font; tb: a pubspec-less test on it;
# libb's own pubspec-less test (package_name = the library's).
mkdir -p libb/lib libb/assets libb/fonts libb/test tb/test tb/lib
echo hello-b > libb/assets/b.txt
cp "$FONT" libb/fonts/B.ttf
cat > libb/pubspec.yaml <<EOF
name: libb
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
$dev
flutter:
  assets:
    - assets/b.txt
  fonts:
    - family: BFont
      fonts:
        - asset: fonts/B.ttf
EOF
echo 'const String b = "b";' > libb/lib/libb.dart
echo "$testsrc" > libb/test/libb_test.dart
cat > libb/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")
flutter_library(
    name = "libb",
    srcs = ["lib/libb.dart"],
    data = ["pubspec.yaml", "assets/b.txt", "fonts/B.ttf"],
    package_name = "libb",
    visibility = ["//visibility:public"],
    deps = ["@deps//:flutter"],
)
flutter_test(
    name = "libb_test",
    main = "test/libb_test.dart",
    package_name = "libb",
    deps = [":libb", "@deps//:flutter", "@deps//:flutter_test"],
)
EOF
cat > tb/pubspec.yaml <<EOF
name: tb
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
  libb: any
$dev
EOF
echo "$testsrc" > tb/test/tb_test.dart
cat > tb/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_test")
flutter_test(
    name = "tb_test",
    main = "test/tb_test.dart",
    package_name = "tb",
    deps = ["//libb", "@deps//:flutter", "@deps//:flutter_test"],
)
EOF

# C: a library whose pubspec ships a shader; tc: a pubspec-less test on it.
mkdir -p libc/lib libc/shaders tc/test tc/lib
cat > libc/shaders/red.frag <<'EOF'
#include <flutter/runtime_effect.glsl>
uniform vec2 uSize;
out vec4 fragColor;
void main() { fragColor = vec4(1.0, 0.0, 0.0, 1.0); }
EOF
cat > libc/pubspec.yaml <<EOF
name: libc
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
$dev
flutter:
  shaders:
    - shaders/red.frag
EOF
echo 'const String c = "c";' > libc/lib/libc.dart
cat > libc/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")
flutter_library(
    name = "libc",
    srcs = ["lib/libc.dart"],
    data = ["pubspec.yaml", "shaders/red.frag"],
    package_name = "libc",
    visibility = ["//visibility:public"],
    deps = ["@deps//:flutter"],
)
EOF
cat > tc/pubspec.yaml <<EOF
name: tc
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
  libc: any
$dev
EOF
echo "$testsrc" > tc/test/tc_test.dart
cat > tc/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_test")
flutter_test(
    name = "tc_test",
    main = "test/tc_test.dart",
    package_name = "tc",
    deps = ["//libc", "@deps//:flutter", "@deps//:flutter_test"],
)
EOF
fvm flutter pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }
echo "generated $WORK"

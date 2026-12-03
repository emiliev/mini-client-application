#!/bin/bash
# Minimal reproduction for U-0003 (T-0084): the `dart_analyze` aspect links every file of every
# external package into each analyzed target's `<target>.dart_analyze.extpkgs/`, one `Symlink`
# action per file per target, so the action graph grows as (analyzed targets) x (closure files).
#
#   run.sh [WORKDIR]
#
# Writes an e2e-style workspace pinned to the UPSTREAM tags (ai_rules_dart v0.28.3,
# ai_rules_flutter v0.30.2, Flutter 3.47.7) with N Flutter libraries over the same pub closure
# (N = 1, 2, 4, 8 via the `count` package), and prints, for each N, the analysis-time action
# graph of `build --aspects=...dart_analyze --output_groups=+dart_analyze,+dart_format //...`:
# all actions, `Symlink` actions, and the links under `*.dart_analyze.extpkgs/`.
#
# Expected: the external packages are staged once, whatever N is (the docstring of
#   dart/private/project_staging.bzl calls this "direct" mode: "nothing is copied per analyzed
#   target").
# Actual (Bazel 9.3.0, macOS arm64): see ../evidence.md. The extpkgs links grow linearly in N,
#   by about 2,200 per Flutter library.
#
# With PATCH=/abs/path/to/0004-perf-analyze-stage-each-external-package-once-shared.patch the
# workspace applies the proposed change to the pinned ai_rules_dart (patch_strip = 1) and the
# extpkgs links drop to 0: each external package is copied once, by the library that owns it
# (one `DartCopyTree` per package, declared on the pub spoke, so not in the `//...` counts).
#
# Needs: bazelisk (BAZEL, default `bazelisk`; may carry startup options), Flutter 3.47.7 for
# `flutter pub get` (FLUTTER, default `flutter`). The Bazel server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0003}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-flutter}"
PATCH="${PATCH:-}"
mkdir -p "$WORK"
cd "$WORK"
echo "== workspace: $WORK"

echo "9.3.0" > .bazelversion
patches=""
if [[ -n "$PATCH" ]]; then
  mkdir -p patches
  cp "$PATCH" patches/0001-shared-staging.patch
  echo 'exports_files(glob(["*.patch"]))' > patches/BUILD.bazel
  patches='    patch_strip = 1,
    patches = ["//patches:0001-shared-staging.patch"],'
fi
cat > MODULE.bazel <<EOF
module(name = "u0003_repro")

bazel_dep(name = "ai_rules_dart", version = "0.28.3", repo_name = "rules_dart")
bazel_dep(name = "ai_rules_flutter", version = "0.30.2", repo_name = "rules_flutter")

git_override(
    module_name = "ai_rules_dart",
    commit = "e7163aab8f9171f54693cd1b99feb7d3cee9602d",  # v0.28.3
    remote = "https://github.com/Mivr/ai_rules_dart.git",
$patches
)

git_override(
    module_name = "ai_rules_flutter",
    commit = "876e263d65ca3eb33e4b05f9b0dc55affc5b3887",  # v0.30.2
    remote = "https://github.com/Mivr/ai_rules_flutter.git",
)

flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(
    name = "pub_deps",
    lock = "//:pubspec.lock",
)
use_repo(flutter, "flutter_toolchains", "pub_deps")

register_toolchains("@flutter_toolchains//:all")
EOF

cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
build --aspects=@rules_dart//dart:analyze.bzl%dart_analyze
build --output_groups=+dart_analyze,+dart_format
EOF

cat > pubspec.yaml <<'EOF'
name: u0003_repro
publish_to: none
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
  intl: ^0.20.0
EOF
touch BUILD.bazel
"${FLUTTER[@]}" pub get >/dev/null

write_libs() {  # n: lib0 .. lib<n-1>, each a flutter_library over flutter + intl
  rm -rf libs
  for ((i = 0; i < $1; i++)); do
    mkdir -p "libs/lib$i/lib"
    cat > "libs/lib$i/lib/lib$i.dart" <<EOF
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// A greeting that puts Flutter and intl into the closure.
class Greeting$i extends StatelessWidget {
  /// Creates the greeting.
  const Greeting$i({super.key});

  @override
  Widget build(BuildContext context) =>
      Text(NumberFormat.decimalPattern().format($i), textDirection: TextDirection.ltr);
}
EOF
    cat > "libs/lib$i/BUILD.bazel" <<EOF
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "lib$i",
    package_name = "lib$i",
    srcs = ["lib/lib$i.dart"],
    language_version = "3.13",
    deps = ["@pub_deps//:flutter", "@pub_deps//:intl"],
)
EOF
  done
}

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
printf '%-4s %10s %10s %16s\n' N actions Symlink extpkgs_links
for n in 1 2 4 8; do
  write_libs "$n"
  "${BZ[@]}" aquery --output=summary 'set(//...)' > "$WORK/summary-$n.txt" 2>/dev/null
  total=$(sed -n 's/^\([0-9]*\) total actions.*/\1/p' "$WORK/summary-$n.txt")
  links=$(sed -n 's/^  Symlink: \([0-9]*\)$/\1/p' "$WORK/summary-$n.txt")
  extpkgs=$("${BZ[@]}" aquery 'mnemonic("Symlink", set(//...))' 2>/dev/null \
    | grep -c '^  Outputs: \[.*\.dart_analyze\.extpkgs/' || true)
  printf '%-4s %10s %10s %16s\n' "$n" "${total:-?}" "${links:-0}" "$extpkgs"
done

#!/bin/bash
# On macOS arm64, Dart 3.14.2's `dartaotruntime` (the default SDK of rules_dart-v0.44.0) is killed running
# the rules' prebuilt AOT tools, so a build with the default SDK fails.
#
#   run.sh [WORKDIR]
#
# A pure-Dart workspace: one `dart_binary` over the pub package `path` (`pub.from_lock`), built on a
# fresh output base per case:
#   A. the defaults                                   -> the first action that runs a prebuilt AOT tool
#                                                         is killed (as a worker: no WorkResponse)
#   B. `dart.toolchain(dart_version = "3.13.5")`      -> builds
#   C. B plus `--repo_env=RULES_DART_TOOLS=source`    -> builds
# Prints each case's exit code and its first failure.
# Needs: bazelisk (BAZEL, default `bazelisk`; no --output_base: each case uses its own under OB_ROOT,
# default a fresh temporary directory) and a Dart SDK for `dart pub get --offline` (DART, default
# `dart`; the pub cache must hold `path`).
set -uo pipefail
WORK="${1:-$(mktemp -d)/macos-scanner}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a DART <<< "${DART:-dart}"
OB_ROOT="${OB_ROOT:-$(mktemp -d)}"
mkdir -p "$WORK/bin"
cd "$WORK" || exit 1
echo "== workspace: $WORK"
echo "9.3.0" > .bazelversion
cat > pubspec.yaml <<'EOF'
name: scanner_repro
publish_to: none
environment:
  sdk: ^3.13.0
dependencies:
  path: any
EOF
cat > bin/main.dart <<'EOF'
import 'package:path/path.dart' as p;

void main() => print(p.join('a', 'b'));
EOF
"${DART[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }
cat > BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_binary")

exports_files(["pubspec.lock"])

dart_binary(
    name = "main",
    main = "bin/main.dart",
    deps = ["@deps//:path"],
)
EOF
module() {  # module <with 3.13.5: 0|1>
  cat > MODULE.bazel <<'EOF'
module(name = "scanner_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.from_lock(name = "deps", lock = "//:pubspec.lock")
use_repo(pub, "deps")
EOF
  if [[ "$1" == 1 ]]; then
    printf '\ndart = use_extension("@rules_dart//dart:extensions.bzl", "dart")\ndart.toolchain(dart_version = "3.13.5")\n' >> MODULE.bazel
  fi
}
first_failure() {  # first_failure <log>: a killed tool as an action, as a worker, or as the scanner
  grep -m1 -oE '(Compiling|Checking|Linking)[^(]*(failed: \(Killed\): dartaotruntime failed|failed: Worker process did not return a WorkResponse)|the header scanner failed \(exit [0-9]+\)' "$1" | sed 's/^/      /' || true
}
case_() {  # case_ <name> <with 3.13.5> <target> [bazel args...]
  local name="$1" sdk="$2" target="$3"; shift 3
  module "$sdk"
  rm -f MODULE.bazel.lock
  local ob="$OB_ROOT/ob-$name" rc=0
  "${BZ[@]}" --output_base="$ob" build --java_runtime_version=remotejdk_25 "$@" "$target" > "$WORK/$name.log" 2>&1 || rc=$?
  echo "  $name: exit $rc"
  first_failure "$WORK/$name.log"
  "${BZ[@]}" --output_base="$ob" shutdown > /dev/null 2>&1 || true
}
echo "== bazel build //:main"
case_ A_defaults 0 //:main
case_ B_sdk_3_13_5 1 //:main
case_ C_sdk_3_13_5_tools_from_source 1 //:main --repo_env=RULES_DART_TOOLS=source


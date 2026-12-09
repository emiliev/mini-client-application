#!/bin/bash
# On macOS arm64 the pub archive scanner of rules_dart-v0.44.0 is SIGKILLed (exit 137) under the
# default Dart SDK, so no pub package can be fetched.
#
#   run.sh [WORKDIR]
#
# Workspace: pure Dart, one `dart_binary` over the pub package `path` (resolved by `dart pub get`).
# Builds it three times, each on a fresh output base, and prints the result and the scanner error:
#   A. the defaults (no SDK request, prebuilt tools)
#   B. `dart.toolchain(dart_version = "3.13.5")` only
#   C. B plus `--repo_env=RULES_DART_TOOLS=source` (tools built from source on 3.13.5)
# Seen on macOS 26 / Apple silicon: A fails: the first action that runs a prebuilt AOT tool under
# Dart 3.14.2's `dartaotruntime` is killed (as a worker: no WorkResponse); B and C build.
# (In a workspace with a `flutter.pub` hub the pub archive scanner fails the same way at fetch
# time, "the header scanner failed (exit 137)", and there B fails too: only C builds.)
# Needs: bazelisk (BAZEL, default `bazelisk`; no --output_base: each case uses its own under
# OB_ROOT, default a fresh temporary directory) and a Dart SDK for `dart pub get` (DART, default
# `dart`; it runs --offline, so the pub cache must hold `path`).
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
case_() {  # case_ <name> <with 3.13.5> [bazel args...]
  local name="$1" sdk="$2"; shift 2
  module "$sdk"
  rm -f MODULE.bazel.lock
  local ob="$OB_ROOT/ob-$name" rc=0
  "${BZ[@]}" --output_base="$ob" build --java_runtime_version=remotejdk_25 "$@" //:main > "$name.log" 2>&1 || rc=$?
  echo "  $name: exit $rc"
  # The first failing action: a killed tool shows as "(Killed): dartaotruntime failed", or, when it
  # runs as a persistent worker, as "Worker process did not return a WorkResponse".
  grep -m1 -oE '(Compiling|Checking|Linking)[^:]*(failed: \(Killed\): dartaotruntime failed|failed: Worker process did not return a WorkResponse)|the header scanner failed \(exit [0-9]+\)' "$name.log" | sed 's/^/      /' || true
  "${BZ[@]}" --output_base="$ob" shutdown > /dev/null 2>&1 || true
}
echo "== bazel build //:main"
case_ A_defaults 0
case_ B_sdk_3_13_5 1
case_ C_sdk_3_13_5_tools_from_source 1 --repo_env=RULES_DART_TOOLS=source

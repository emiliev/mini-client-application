#!/bin/bash
# `dart/consumer.bazelrc` of rules_dart-v1.1.0 sets `test --@rules_dart//dart:analyzer_fix_outputs=false`. A
# Starlark flag that only `test` sets is a build option `build` and `test` disagree on, so every switch between
# the two commands discards Bazel's whole analysis cache ("Build option ... has changed, discarding analysis
# cache"), even with no aspect attached and nothing to build. The outputs are shared (no action re-runs); the
# cost is a full re-analysis of the requested targets on every switch.
#
# A workspace with one `dart_library` (no pub packages), the preset's settings copied verbatim from the release
# archive, and three commands: build, test, build. Then the same with the line under `common`.
#
#   run.sh [WORKDIR]
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), network (the release archive and the
# Dart SDK). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0017}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
mkdir -p "$WORK/lib"
cd "$WORK"
echo "== workspace: $WORK"
echo "9.3.0" > .bazelversion
cat > MODULE.bazel <<'EOF'
module(name = "u0017_repro")

bazel_dep(name = "ai_rules_dart", version = "1.1.0", repo_name = "rules_dart")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/SimpleSoftwareOrg/ai_rules_dart/releases/download/rules_dart-v1.1.0/rules_dart-v1.1.0.tar.gz"],
    integrity = "sha256-ghgASPT3WY5YxMl3CobaNkSVKx8nat32CeAX2LlZfk0=",
    strip_prefix = "rules_dart-1.1.0",
)
EOF
cat > BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "lib",
    srcs = ["lib/lib.dart"],
    package_name = "u0017",
)
EOF
echo 'int answer() => 42;' > lib/lib.dart

run_three() {  # build, test, build; print the analysis-cache lines of each
  local c
  for c in build test build; do
    echo "-- bazel $c //:lib"
    "${BZ[@]}" "$c" //:lib > out.log 2>&1 || true   # `test` with no test target exits 4: expected
    grep -E "discarding analysis cache|Build completed|No test targets" out.log | sed 's/^/   /' || true
  done
}

# The preset: the settings of the release's dart/consumer.bazelrc, copied as its header says.
"${BZ[@]}" build //:lib > /dev/null 2>&1 || true   # fetch, so the archive's consumer.bazelrc can be copied
OB="$("${BZ[@]}" info output_base 2>/dev/null)"
cp "$OB/external/ai_rules_dart+/dart/consumer.bazelrc" .bazelrc
echo "== 1. dart/consumer.bazelrc of rules_dart-v1.1.0, verbatim:"
grep -n "analyzer_fix_outputs" .bazelrc | grep -v "^[0-9]*:#"
run_three

echo "== 2. the same with the line under \`common\`:"
sed -i.bak 's/^test --@rules_dart\/\/dart:analyzer_fix_outputs=false$/common --@rules_dart\/\/dart:analyzer_fix_outputs=false/' .bazelrc
grep -n "analyzer_fix_outputs" .bazelrc | grep -v "^[0-9]*:#"
run_three

"${BZ[@]}" shutdown > /dev/null 2>&1 || true

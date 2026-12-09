#!/bin/bash
# With the `dart_analyze` aspect attached (`--aspects=@rules_dart//dart:analyze.bzl%dart_analyze`),
# a build that requests no analysis (no `dart_analyze` or `dart_format` output group) still builds
# the analyzer summary of every library in the closure: the aspect returns them in its `default`
# output group, which Bazel builds for every top-level target an aspect is applied to.
#
#   run.sh [WORKDIR]                 the cost on the release tag
#   PATCH=/abs/path/to/the/patch/of/this/folder run.sh  the same with the proposed change applied to rules_dart
#   U0006=1 run.sh [WORKDIR]         without the macOS settings below
#
# Workspace: pure Dart, no pub packages. A chain of N = 8 `dart_library` targets (l1 <- l2 <- ... <- l8)
# and a `dart_binary` over l8. For each case it prints the DartAnalyzerSummary / DartAnalyzerSdkSummary
# / DartAnalyze spawns of a build with a JSON execution log (no disk cache, fresh output base):
#   A. `build //...` with the aspect attached and no output group requested
#   B. `build //...` without the aspect
#   C. `build //... --output_groups=+dart_analyze` with the aspect (what a lint step asks for)
# Expected (fixed): A spawns no summary (as B); C runs the analysis, and its summaries, as before.
# Needs: bazelisk (BAZEL, default `bazelisk`; no --output_base: each case uses its own, under
# OB_ROOT, default a fresh temporary directory outside the workspace, and shuts its server down).
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0008}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
PATCH="${PATCH:-}"
OB_ROOT="${OB_ROOT:-$(mktemp -d)}"
N=8
mkdir -p "$WORK"
cd "$WORK"
echo "== workspace: $WORK"
echo "9.3.0" > .bazelversion
cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --incompatible_exclude_starlark_flags_from_exec_config
build --disk_cache=
common --@rules_dart//dart:analysis_config=//:analysis_config
EOF
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
patches=""
if [[ -n "$PATCH" ]]; then
  mkdir -p patches
  # The release archive ships no `dart/tests/`, so the patch's test files are left out here.
  python3 -I - "$PATCH" patches/0001-summaries-group.patch <<'PY'
import re, sys
text = open(sys.argv[1]).read()
parts = re.split(r"(?m)^(?=diff --git )", text)
keep = [parts[0]] + [p for p in parts[1:] if not p.startswith("diff --git a/rules_dart/dart/tests/")]
open(sys.argv[2], "w").write("".join(keep))
PY
  echo 'exports_files(glob(["*.patch"]))' > patches/BUILD.bazel
  patches='    patch_strip = 2,  # the patch is relative to the repository root, the archive is rules_dart/
    patches = ["//patches:0001-summaries-group.patch"],'
fi
cat > MODULE.bazel <<EOF
module(name = "u0008_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
$patches
)
EOF
if [[ -z "${U0006:-}" ]]; then
  printf '\ndart = use_extension("@rules_dart//dart:extensions.bzl", "dart")\ndart.toolchain(dart_version = "3.13.5")\n' >> MODULE.bazel
fi
cat > analysis_options.yaml <<'EOF'
analyzer:
  language:
    strict-casts: true
EOF
for i in $(seq 1 $N); do
  mkdir -p "l$i/lib"
  dep=""; [[ $i -gt 1 ]] && dep="deps = [\"//l$((i - 1))\"],"
  if [[ $i -gt 1 ]]; then
    printf "import 'package:l%d/l%d.dart';\n\nint f%d() => f%d() + 1;\n" $((i - 1)) $((i - 1)) $i $((i - 1)) > "l$i/lib/l$i.dart"
  else
    printf "int f1() => 1;\n" > "l1/lib/l1.dart"
  fi
  cat > "l$i/BUILD.bazel" <<EOF
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "l$i",
    srcs = ["lib/l$i.dart"],
    package_name = "l$i",
    visibility = ["//visibility:public"],
    $dep
)
EOF
done
mkdir -p bin
printf "import 'package:l%d/l%d.dart';\n\nvoid main() => print(f%d());\n" $N $N $N > bin/main.dart
cat > BUILD.bazel <<EOF
load("@rules_dart//dart:defs.bzl", "dart_analysis_config", "dart_analysis_options", "dart_binary")

dart_analysis_options(name = "options", src = "analysis_options.yaml")

dart_analysis_config(name = "analysis_config", options = [":options"])

dart_binary(
    name = "main",
    main = "bin/main.dart",
    deps = ["//l$N"],
)
EOF

count() {  # case label, bazel args...
  local name="$1"; shift
  local ob="$OB_ROOT/ob-$name"
  "${BZ[@]}" --output_base="$ob" build "$@" --execution_log_json_file="$WORK/$name.json" --noexecution_log_sort //... > "$WORK/$name.log" 2>&1 || { tail -20 "$WORK/$name.log"; exit 1; }
  python3 -I - "$WORK/$name.json" "$name" <<'PY'
import collections, json, sys
dec = json.JSONDecoder(); buf = open(sys.argv[1]).read(); i = 0; c = collections.Counter()
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    c[o.get("mnemonic")] += 1
print("  %-28s DartAnalyzerSummary=%d DartAnalyzerSdkSummary=%d DartAnalyze=%d (all spawns %d)" % (
    sys.argv[2], c["DartAnalyzerSummary"], c["DartAnalyzerSdkSummary"], c["DartAnalyze"], sum(c.values())))
PY
  "${BZ[@]}" --output_base="$ob" shutdown > /dev/null 2>&1 || true
}
ASPECT=--aspects=@rules_dart//dart:analyze.bzl%dart_analyze
echo "== spawns per build (fresh output base each, no disk cache)"
count A_aspect_no_groups "$ASPECT"
count B_no_aspect
count C_aspect_dart_analyze "$ASPECT" --output_groups=+dart_analyze

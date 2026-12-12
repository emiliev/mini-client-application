#!/bin/bash
# A package split across targets (one `dart_library` per library, all with the same
# `package_name`) turns off summary analysis for every target that reaches two of its targets:
# they are analyzed over the staged sources of their whole closure (every pub package and every
# workspace library), so any edit in that closure re-runs them.
# `kit` is one package in two targets, `kit_a` (lib/a.dart) and `kit_b` (lib/b.dart, imports
# a.dart). `whole` is the same two libraries in one target. `uses_split_test` depends on `kit_b`;
# `uses_whole_test` on `whole`.
# Prints, per DartAnalyze action of the aspect (`bazel aquery`, nothing is built): its target, the
# number of `.dart` inputs from pub packages and from the workspace, and of `.sum` inputs.
#
#   run.sh [WORKDIR]            on the release tag
#   U0006=1 run.sh [WORKDIR]    without the macOS setting below
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), a Dart 3.13 SDK for
# `pub get` (DART, default `dart`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0014}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a DART <<< "${DART:-dart}"
mkdir -p "$WORK"
cd "$WORK"
echo "== workspace: $WORK"
echo "9.3.0" > .bazelversion
cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --incompatible_exclude_starlark_flags_from_exec_config
common --@rules_dart//dart:analysis_config=//:analysis_config
build --disk_cache=
build --aspects=@rules_dart//dart:analyze.bzl%dart_analyze --output_groups=+dart_analyze
EOF
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "u0014_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")
dart.toolchain(dart_version = "3.13.5")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.from_lock(name = "deps", lock = "//:pubspec.lock")
pub.project(lock = "//:pubspec.lock")
use_repo(pub, "deps")
EOF
cat > pubspec.yaml <<'EOF'
name: u0014_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - kit
  - app
EOF
cat > analysis_options.yaml <<'EOF'
linter:
  rules:
    - always_declare_return_types
EOF
cat > BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_analysis_config", "dart_analysis_options")

exports_files(["pubspec.lock"])

dart_analysis_options(name = "options", src = "analysis_options.yaml")

dart_analysis_config(name = "analysis_config", options = [":options"])
EOF
mkdir -p kit/lib app/test
cat > kit/pubspec.yaml <<'EOF'
name: kit
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  test: any
EOF
echo "int one() => 1;" > kit/lib/a.dart
printf "import 'package:kit/a.dart';\n\nint two() => one() + 1;\n" > kit/lib/b.dart
cat > kit/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

package(default_visibility = ["//visibility:public"])

dart_library(
    name = "kit_a",
    srcs = ["lib/a.dart"],
    package_name = "kit",
    language_version = "3.13",
)

dart_library(
    name = "kit_b",
    srcs = ["lib/b.dart"],
    package_name = "kit",
    language_version = "3.13",
    deps = [":kit_a"],
)

dart_library(
    name = "whole",
    srcs = ["lib/a.dart", "lib/b.dart"],
    package_name = "kit",
    language_version = "3.13",
    tags = ["no-dart-analyze"],  # the same files as kit_a and kit_b, checked there
)
EOF
cat > app/pubspec.yaml <<'EOF'
name: app
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  kit: any
  test: any
EOF
for t in uses_split uses_whole; do
  printf "import 'package:kit/b.dart';\nimport 'package:test/test.dart';\n\nvoid main() => test('two', () => expect(two(), 2));\n" > "app/test/${t}_test.dart"
done
cat > app/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_test")

dart_test(
    name = "uses_split_test",
    main = "test/uses_split_test.dart",
    package_name = "app",
    language_version = "3.13",
    deps = ["//kit:kit_b", "@deps//:test"],
)

dart_test(
    name = "uses_whole_test",
    main = "test/uses_whole_test.dart",
    package_name = "app",
    language_version = "3.13",
    deps = ["//kit:whole", "@deps//:test"],
)
EOF
"${DART[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
"${BZ[@]}" aquery --color=no --curses=no 'mnemonic("DartAnalyze", //...)' --output=text > aquery.txt 2> aquery.err \
  || { tail -30 aquery.err; exit 1; }
python3 -I - aquery.txt <<'PY'
import re, sys
target = None
print("%-24s %10s %16s %6s" % ("target", "pub .dart", "workspace .dart", ".sum"))
for ln in open(sys.argv[1]):
    m = re.match(r"\s*Target: (\S+)", ln)
    if m:
        target = m.group(1)
    m = re.match(r"\s*Inputs: \[(.*)\]", ln)
    if m and target:
        ins = [x.strip() for x in m.group(1).split(",")]
        pub = sum(1 for x in ins if x.endswith(".dart") and "external/" in x and "/lib/_" not in x
                  and "dart-sdk" not in x and "dart_macos" not in x)
        ws = sum(1 for x in ins if x.endswith(".dart") and "external/" not in x)
        sums = sum(1 for x in ins if x.endswith(".sum"))
        print("%-24s %10d %16d %6d" % (target, pub, ws, sums))
        target = None
PY
echo "== expected: //app:uses_split_test against summaries (few .dart inputs), as //app:uses_whole_test"

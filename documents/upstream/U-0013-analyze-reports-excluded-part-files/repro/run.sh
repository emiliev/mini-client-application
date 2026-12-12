#!/bin/bash
# `dart_analyze` reports diagnostics in a part file that `analysis_options.yaml` excludes
# (`analyzer: exclude: ["**/*.g.dart"]`), where `dart analyze` reports none. A library
# `lib/a.dart` has `part 'a.g.dart';`; the part holds one lint (`always_declare_return_types`).
# A second, not excluded part `lib/b_part.dart` holds the same lint, as the control.
# Runs the aspect over the library, then `dart analyze` over the same directory, and prints what
# each reported.
#
#   run.sh [WORKDIR]
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options) and a Dart 3.13 SDK
# (DART, default `dart`). The Bazel server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0013}"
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
module(name = "u0013_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")
dart.toolchain(dart_version = "3.13.5")
EOF
# The shared ruleset lives in a package and is included by `package:` URI, as
# `include: package:lints/recommended.yaml` would be; the exclude is in the shared file.
mkdir -p lints/lib
cat > lints/pubspec.yaml <<'EOF'
name: lints
environment:
  sdk: ^3.13.0
EOF
cat > lints/lib/analysis_options.yaml <<'EOF'
analyzer:
  exclude:
    - "**/*.g.dart"
linter:
  rules:
    - always_declare_return_types
EOF
cat > lints/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "lints",
    package_name = "lints",
    language_version = "3.13",
    resources = ["lib/analysis_options.yaml"],
    visibility = ["//visibility:public"],
)
EOF
cat > analysis_options.yaml <<'EOF'
include: package:lints/analysis_options.yaml
EOF
cat > BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_analysis_config", "dart_analysis_options")

dart_analysis_options(name = "options", src = "analysis_options.yaml", deps = ["//lints"])

dart_analysis_config(name = "analysis_config", options = [":options"])
EOF
mkdir -p a/lib
cat > a/pubspec.yaml <<'EOF'
name: a
environment:
  sdk: ^3.13.0
dev_dependencies:
  lints:
    path: ../lints
EOF
cat > a/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "a",
    srcs = glob(["lib/**/*.dart"]),
    package_name = "a",
    language_version = "3.13",
)
EOF
cat > a/lib/a.dart <<'EOF'
part 'a.g.dart';
part 'b_part.dart';

int answer() => 42;
EOF
cat > a/lib/a.g.dart <<'EOF'
part of 'a.dart';

generated() => 1;
EOF
cat > a/lib/b_part.dart <<'EOF'
part of 'a.dart';

handWritten() => 2;
EOF

echo "== bazel build //a (the dart_analyze aspect)"
set +e
"${BZ[@]}" build --color=no --curses=no --symlink_prefix=/ //a > bazel.log 2>&1
echo "exit $?"
set -e
grep -E "^\s*(error|warning|info) - " bazel.log | sort -u || echo "(no diagnostics)"
echo "== dart analyze a (the SDK, same options)"
(cd a && "${DART[@]}" pub get --offline > /dev/null 2>&1 || true)
set +eo pipefail
"${DART[@]}" analyze --fatal-infos a > dart.log 2>&1
echo "exit $?"
grep -E "^\s*(error|warning|info) - " dart.log || echo "(no diagnostics)"
set -eo pipefail
"${BZ[@]}" shutdown > /dev/null 2>&1 || true
echo "== expected: both report b_part.dart:3 only; a.g.dart is excluded"

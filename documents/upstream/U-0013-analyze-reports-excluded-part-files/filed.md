## What happens
A workspace's `analysis_options.yaml` includes a shared ruleset by `package:` URI (the usual
`include: package:lints/recommended.yaml` shape), and the shared file excludes generated code:

```yaml
# lints/lib/analysis_options.yaml
analyzer:
  exclude:
    - "**/*.g.dart"
linter:
  rules:
    - always_declare_return_types
```

`dart analyze` honours the exclude: a lint in `lib/a.g.dart` (a part of `lib/a.dart`) is not
reported. The `dart_analyze` aspect reports it and fails the build:

```
== bazel build //a (the dart_analyze aspect)
exit 1
   info - a/lib/a.g.dart:3:1 - The function 'generated' should have a return type but doesn't. ... - always_declare_return_types
   info - a/lib/b_part.dart:3:1 - The function 'handWritten' should have a return type but doesn't. ... - always_declare_return_types
== dart analyze a (the SDK, same options)
exit 1
   info - lib/b_part.dart:3:1 - The function 'handWritten' should have a return type but doesn't. ... - always_declare_return_types
```

With the same `exclude:` written directly in the workspace's own `analysis_options.yaml` (no
include), the aspect honours it and reports only `b_part.dart`.

## Why it matters
Committed generated code (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, gen-l10n output) is
commonly excluded through the shared ruleset. Under the aspect it is checked anyway, so a generator
update that emits one lint-level construct fails the lint build while `dart analyze` and the IDE
stay quiet. It also makes the two checks disagree, which matters to a repository that wants the
aspect to replace `dart analyze` as its one analysis gate.

## Reproduction
`repro/run.sh` (Bazel 9.3.0, `rules_dart-v0.44.0`, Dart 3.13.5): one library with two parts, the
excluded `a.g.dart` and the control `b_part.dart`, each with one `always_declare_return_types`
lint; the shared options in a package `lints` listed in the `dart_analysis_options`' `deps`. It
runs the aspect over `//a`, then `dart analyze a`, and prints both.

## Where it may come from
`stage_config_project` (`dart/private/analyze_targets.bzl`) writes a wrapper
`analysis_options.yaml` at the staged project root, with its own `exclude:` of everything staged
that is not the target's own; the user's options sit below it under `src/`. The analyzer takes a
context root's excludes from that root's options file; an `exclude:` in a nested options file
appears to be honoured when it is written there, but not when it arrives through that file's
`include:` of a package. A fix could merge the governing options files' effective excludes
(include chain resolved) into the wrapper's list, rewritten under `src/`, or filter the findings by
them as `_analyzedPaths` does for the staged tree.

## Expected
The aspect reports what `dart analyze` reports for the same options: nothing in `a.g.dart`.

---
Checked on 2026-12-12 on `rules_dart-v0.44.0`, the newest release. Not re-run on `main`; the analyze changes after the release do not appear to touch `stage_config_project`'s excludes.

<details>
<summary>repro/run.sh</summary>

````bash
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
````

</details>
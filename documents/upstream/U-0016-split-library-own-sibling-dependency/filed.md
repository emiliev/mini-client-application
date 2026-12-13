Follow-up to #237, #283, #292 and their fixes #242, #291 and #295 (`//dart:analyzer_split_summaries`).

## What happens
With the flag on, every library target of a package split across targets now builds a summary, and its dependents
are analyzed against summaries, diamonds included. Thank you for the quick fixes. What is left is the
`DartAnalyze` action of a split library target **itself** when it depends on a sibling, another target of its own
package. It still runs in source mode and stages the sources of its whole closure, pub packages included.

`repro/run.sh` (Bazel 9.3.0, `rules_dart` at upstream `main` `e92518c8`, flag on, Dart 3.13.5; `bazel aquery`,
nothing built):

```
target                    pub .dart  workspace .dart   .sum
//app:uses_b_test                 0                1     52
//kit:kit_a                       0                1     50
//kit:kit_b                    1429                2      1
```

`kit` is one package in two targets. `kit_a` (`lib/a.dart`, imports `package:test`) is analyzed against
summaries. `kit_b` (`lib/b.dart`, imports `a.dart`, depends on `kit_a`) stages 1,429 pub `.dart` files with
only the SDK summary. Its dependent `uses_b_test` is analyzed against summaries.

## Why it matters
In the workspace that reported #237, the two split test-support packages have 65 library targets. With #242, #291
and #295 backported and the flag on, 13 of 721 `DartAnalyze` actions of a clean lint build still run in source
mode: the split libraries with a sibling dependency, each staging about 1,600 Flutter and pub files. Before the
fixes, 268 actions ran in source mode. These 13 actions are now 45 % of the analysis action time of a clean build.
After a body edit in a widely used library, they are 11 of the 12 analyses that re-run and 99.9 % of their action
time. The edit falls in the test-support package's closure, so each of these targets re-analyzes its
whole closure from source.

## Where it may come from
`_summaries_ready` in `dart/private/dart_analyze_aspect.bzl` returns False when a dependency's summary covers the
target's own package (`_own_keys_conflict`: "A package split across targets is analyzed from source when the target
stages `lib/` files of a covered package"). With `analyzer_split_summaries`, the dependency's summary of the package
holds only that sibling's libraries (`a.dart`), and the target stages only its own (`b.dart`). As in the summary
action since #242, the two sets are disjoint. The target could then be analyzed against the sibling's summary
plus its own sources.

## Expected
`//kit:kit_b` analyzed against summaries (no pub `.dart` inputs), as `//kit:kit_a` and `//app:uses_b_test` are.

---
Run on 2026-12-13 against `main` at `e92518c8`. The counts above are from backports of #242, #291 and #295 onto `rules_dart-v0.44.0`.

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# Follow-up to #237 / #242 / #291 / #295 (`//dart:analyzer_split_summaries`): with the flag on, every library
# target of a split package now gets a summary, and its dependents are analysed against summaries. The library
# target's own analysis is still in source mode when it depends on a sibling (another target of its package):
# a dependency's summary covers its own package (`_own_keys_conflict` in `dart_analyze_aspect.bzl`), so the
# whole closure, pub packages included, is staged as source.
# `kit` is one package in two targets: `kit_a` (lib/a.dart, imports package:test) and `kit_b` (lib/b.dart,
# imports a.dart, deps kit_a). `uses_b_test` depends on `kit_b`.
# Pinned to upstream `main` at e92518c8 (2026-12-13, after #291 and #295), the flag on. Prints, per DartAnalyze
# action of the aspect (`bazel aquery`, nothing is built): its target, the `.dart` inputs from pub packages and
# from the workspace, and the `.sum` inputs.
#
#   run.sh [WORKDIR]            on e92518c8
#   U0006=1 run.sh [WORKDIR]    without the macOS setting below
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), a Dart 3.13 SDK for `pub get` (DART,
# default `dart`; --offline), network for the git_override. The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0016}"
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
common --@rules_dart//dart:analyzer_split_summaries=true
EOF
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "u0016_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")

# Upstream main on 2026-12-13, after #242, #291 and #295 (summaries for split packages).
git_override(
    module_name = "ai_rules_dart",
    remote = "https://github.com/SimpleSoftwareOrg/ai_rules_dart.git",
    commit = "e92518c8f2c37a61c58df600d03e42a9e7345fcf",
    strip_prefix = "rules_dart",
)

dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")
dart.toolchain(dart_version = "3.13.5")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.from_lock(name = "deps", lock = "//:pubspec.lock")
pub.project(lock = "//:pubspec.lock")
use_repo(pub, "deps")
EOF
cat > pubspec.yaml <<'EOF'
name: u0016_root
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
printf "import 'package:test/test.dart';\n\nint one() => 1;\n\nvoid expectOne(int v) => expect(v, one());\n" > kit/lib/a.dart
printf "import 'package:kit/a.dart';\n\nint two() => one() + 1;\n" > kit/lib/b.dart
cat > kit/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

package(default_visibility = ["//visibility:public"])

dart_library(
    name = "kit_a",
    srcs = ["lib/a.dart"],
    package_name = "kit",
    language_version = "3.13",
    deps = ["@deps//:test"],
)

dart_library(
    name = "kit_b",
    srcs = ["lib/b.dart"],
    package_name = "kit",
    language_version = "3.13",
    deps = [":kit_a"],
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
printf "import 'package:kit/b.dart';\nimport 'package:test/test.dart';\n\nvoid main() => test('two', () => expect(two(), 2));\n" > app/test/uses_b_test.dart
cat > app/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_test")

dart_test(
    name = "uses_b_test",
    main = "test/uses_b_test.dart",
    package_name = "app",
    language_version = "3.13",
    deps = ["//kit:kit_b", "@deps//:test"],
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
echo "== expected: //kit:kit_b against summaries (no pub .dart inputs), as //kit:kit_a and //app:uses_b_test"
````

</details>
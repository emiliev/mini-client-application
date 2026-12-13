Follow-up to #237, after #242 (`//dart:analyzer_split_summaries`).

## What happens
With the flag on, a target that adds a library to a package split across targets gets a summary when it depends
on **one** target of that package (the case #242's tests cover). A target that depends on **two** targets of the
package still gets none, and everything that depends on it is analyzed from the staged sources of its whole closure.

`repro/run.sh` (Bazel 9.3.0, `rules_dart` at upstream `main` `24f61a7d`, the merge of #242, flag on, Dart 3.13.5;
`bazel aquery`, nothing built):

```
target                    pub .dart  workspace .dart   .sum
//app:uses_b_test                 0                1     52
//app:uses_c_test              1429                4      1
//kit:kit_a                       0                1      1
//kit:kit_b                       0                2      1
//kit:kit_c                       0                3      1
```

`kit` is one package in three targets: `kit_a` (`lib/a.dart`), `kit_b` (`lib/b.dart`, depends on `kit_a`) and
`kit_c` (`lib/c.dart`, imports both, depends on `kit_a` and `kit_b`). `uses_b_test` depends on `kit_b` and is
analyzed against summaries; `uses_c_test` depends on `kit_c` and stages 1,429 pub `.dart` files with only the SDK
summary.

## Why it matters
A split package's libraries depend on each other: in the workspace that reported #237, the test session helper
imports four other libraries of its package. Of the 65 library targets of its two split packages, 14 still have
no summary with the flag on (every one that depends on two or more siblings), and nearly every Flutter test depends
on one of them, so the analysis stays in source mode where #242 was meant to end it.

## Where it may come from
`_summary_sibling_conflicts` (`dart/private/dart_analyzer_summary.bzl`) marks a package `conflict:` when two
dependencies carry different file maps for it. `kit_a`'s map of `kit` is `{a.dart}` and `kit_b`'s is
`{a.dart, b.dart}`: different, although one contains the other and neither defines a library the other defines
differently. With `analyzer_split_summaries`, maps that agree on every file they share (here: a subset) could be
merged instead of marked.

## Expected
`//kit:kit_c` summarized and `//app:uses_c_test` analyzed against summaries, as `//app:uses_b_test` is.

---
Run on 2026-12-12 against `main` at `24f61a7d`; `_summary_sibling_conflicts` reads the same at `c556088b`. Downstream, a backport of #242 to `rules_dart-v0.44.0` with the flag on leaves 268 of 719 `DartAnalyze` actions in source mode (96 % of the analysis time), the same as without it; before the package was split, a clean lint build took 59.7 s and a body edit in a leaf library 0.8 s, against 424 s and 54 s now (timed, interleaved pairs, one Apple M4 Pro).

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# Follow-up to #237 / #242 (`//dart:analyzer_split_summaries`): with the flag on, a target that depends on two
# targets of one split package still gets no summary (the two dependencies' file maps of the package differ:
# `_summary_sibling_conflicts`), so its dependents are analysed from the sources of their whole closure.
# `kit` is one package in three targets: `kit_a` (lib/a.dart), `kit_b` (lib/b.dart, deps kit_a) and `kit_c`
# (lib/c.dart, imports a.dart and b.dart, deps kit_a and kit_b). `uses_b_test` depends on `kit_b` (the case
# #242 fixed); `uses_c_test` depends on `kit_c`.
# Pinned to upstream `main` at the merge of #242 (24f61a7d), the flag on. Prints, per DartAnalyze action of the
# aspect (`bazel aquery`, nothing is built): its target, the `.dart` inputs from pub packages and from the
# workspace, and the `.sum` inputs.
#
#   run.sh [WORKDIR]            on 24f61a7d
#   U0006=1 run.sh [WORKDIR]    without the macOS setting below
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), a Dart 3.13 SDK for `pub get` (DART,
# default `dart`; --offline), network for the git_override. The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0015}"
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
module(name = "u0015_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")

# Upstream main at the merge of #242 (opt-in summaries for split packages).
git_override(
    module_name = "ai_rules_dart",
    remote = "https://github.com/SimpleSoftwareOrg/ai_rules_dart.git",
    commit = "24f61a7d74f623d8c572b432f77018d13db59d75",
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
name: u0015_root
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
printf "import 'package:kit/a.dart';\nimport 'package:kit/b.dart';\n\nint three() => one() + two();\n" > kit/lib/c.dart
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
    name = "kit_c",
    srcs = ["lib/c.dart"],
    package_name = "kit",
    language_version = "3.13",
    deps = [":kit_a", ":kit_b"],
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
printf "import 'package:kit/c.dart';\nimport 'package:test/test.dart';\n\nvoid main() => test('three', () => expect(three(), 3));\n" > app/test/uses_c_test.dart
cat > app/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_test")

dart_test(
    name = "uses_b_test",
    main = "test/uses_b_test.dart",
    package_name = "app",
    language_version = "3.13",
    deps = ["//kit:kit_b", "@deps//:test"],
)

dart_test(
    name = "uses_c_test",
    main = "test/uses_c_test.dart",
    package_name = "app",
    language_version = "3.13",
    deps = ["//kit:kit_c", "@deps//:test"],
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
echo "== expected: //app:uses_c_test against summaries (few .dart inputs), as //app:uses_b_test"
````

</details>
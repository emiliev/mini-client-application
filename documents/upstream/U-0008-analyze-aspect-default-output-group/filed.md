## Summary
The `dart_analyze` aspect returns the analyzer summaries of the target's closure in its **`default` output group**. Bazel builds an aspect's `default` group for every top-level target the aspect is applied to. So with `--aspects=@rules_dart//dart:analyze.bzl%dart_analyze` on a command line or in a `.bazelrc`, every `bazel build` or `bazel test` builds a `DartAnalyzerSummary` per library of the closure, plus the SDK summaries. It does so even when neither `dart_analyze` nor `dart_format` is requested, and nothing reads them.

In a 144-package Flutter repository whose `.bazelrc` attached the aspect to every `build` (with the output groups only under a lint config), a clean `bazel test //...` ran 281 `DartAnalyzerSummary` and 4 `DartAnalyzerSdkSummary` spawns that no compile, link, import check or test read. That was 285 of 3,878 spawns, and about 6 % of the summed spawn time (relative only).

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), Bazel 9.3.0, Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh` writes a pure-Dart workspace pinned to the release archive, with no pub packages: a chain of 8 `dart_library` targets and a `dart_binary`. It counts the spawns of three builds, each on a fresh output base with no disk cache:

```
== spawns per build (fresh output base each, no disk cache)
  A_aspect_no_groups           DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=0 (all spawns 51)
  B_no_aspect                  DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
  C_aspect_dart_analyze        DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=9 (all spawns 60)
```

- **A** attaches the aspect and requests no output group: 11 spawns more than B, none of them read.
- **C** is the lint case: the analysis reads the summaries there.

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| `build --aspects=…dart_analyze //...`, no output group | `DartAnalyzerSummary` spawns | 0 (as without the aspect) | one per library, plus the SDK summary |
| `build … --output_groups=+dart_analyze` | `DartAnalyzerSummary` spawns | one per library | one per library (unchanged) |

## Analysis
- **Where** (`rules_dart-v0.44.0`):
  - `dart/private/dart_analyze_aspect.bzl` line 813: `default_outputs = closure_summary_outputs(target, ctx)`;
  - line 822, for a target with no files of its own: `return [OutputGroupInfo(default = default_outputs)]`;
  - line 898: `OutputGroupInfo(default = default_outputs, dart_fix_fixes = …, …)`.
  - `closure_summary_outputs` (`dart/private/analyze_targets.bzl` 18–36) is the target's and its closure attributes' `transitive_summaries` and `embedder_sdk_summaries`.
- **When it came in.** The `default` group was added in `bef9f255` ("fix(dart): declare worker programs and SDK runtime as action tools", 2026-10-17). Neither its message nor the docs say why. Every action that needs a summary takes it as an input: `DartAnalyze` in summary mode, the dependents' `DartAnalyzerSummary`. So requesting `dart_analyze` builds them anyway, and the `default` group adds them only where no one reads them.
- **Why users hit it.** `docs/fast-edit-loops.md` recommends putting the aspect under a `lint` config, and with that layout it does not show. But attaching the aspect once, unconditionally, is a natural layout. It avoids Bazel's "duplicate aspect" error when a lint config and a test config both add it. With that layout, every build pays for the summaries.
- **The aspect itself is also evaluated** for every target at analysis whenever it is attached. That is inherent to attaching an aspect and is not part of this report.

## Proposed change
Changelog: `dart_analyze` no longer builds analyzer summaries unless an analysis output group is requested

Rename the aspect's `default` output group to a named one, `dart_analyzer_summaries`, in the two places above, so that only a caller that asks for it builds it. The analysis keeps reading the summaries as action inputs, so `--output_groups=+dart_analyze` builds exactly what it builds today. The patch with the change and a test is attached at the end of this issue (it applies with `git am` to `rules_dart-v0.44.0`); dropping the group entirely would do as well. We can open it as a pull request if you prefer that.

**Workaround for users** until then: attach the aspect only under a lint config (`build:lint --aspects=…dart_analyze`, `build:lint --output_groups=+dart_analyze,+dart_format`), as `docs/fast-edit-loops.md` shows.

## Validation
- **The repro with the patch** (`PATCH=…`; the release archive has no `dart/tests/`, so the script leaves the patch's test file out):

  ```
  == spawns per build (fresh output base each, no disk cache)
    A_aspect_no_groups           DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
    B_no_aspect                  DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
    C_aspect_dart_analyze        DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=9 (all spawns 60)
  ```
- **Fork tests:** the new `//dart/tests:analyze_summary_group_test` fails on the release and passes with the change; `//dart/tests:all` passes (473).
- **Downstream,** the workaround alone took the summary spawns out of `bazel test //...`. Timed there on a later tree (one Apple M4 Pro, on mains power, nothing else building; 4 interleaved pairs in ABBA order on two private clones, clean `bazel test //...`, no disk cache; medians):

  | | Aspect attached to every build | Aspect under the lint config only |
  |---|---|---|
  | spawns | 3,762 | 3,432 |
  | wall | 128.2 s | 121.1 s |
  | CPU | 1,011 s | 918 s |
  | peak memory of the process tree | 7.4 GiB | 6.8 GiB |

  The wall-clock ratio was 0.92 to 0.99 over the four pairs, and the CPU ratio 0.91.

---
Checked on 2026-12-10: `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no change under `rules_dart/` since it.

<details>
<summary>repro/run.sh</summary>

````bash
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
````

</details>

<details>
<summary>The patch (0001-perf-analyze-keep-the-closure-s-summaries-out-of-the.patch)</summary>

````diff
From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: Downstream Contributor <noreply@example.invalid>
Date: Wed, 9 Dec 2026 18:53:12 +0200
Subject: [PATCH] perf(analyze): keep the closure's summaries out of the
 aspect's `default` group

`dart_analyze` returned the analyzer summaries of the target's closure in its
`default` output group. Bazel builds an aspect's `default` group for every
top-level target the aspect is applied to. So attaching the aspect, as a
`.bazelrc` does once for every command, built a `DartAnalyzerSummary` per
library and the SDK summaries in every build and test, even when neither
`dart_analyze` nor `dart_format` was requested and nothing read them.

They are now in a group of their own, `dart_analyzer_summaries`. The
analysis takes them as action inputs, so `--output_groups=+dart_analyze`
builds exactly what it built before.

Tests: `//dart/tests:analyze_summary_group_test` (the aspect returns no
`default` group, and `dart_analyzer_summaries` holds the closure's summaries).

Changelog: `dart_analyze` builds analyzer summaries only when an analysis output group is requested
---
 .../dart/private/dart_analyze_aspect.bzl      | 10 ++-
 rules_dart/dart/tests/BUILD.bazel             |  3 +
 .../dart/tests/analyze_summary_group_test.bzl | 61 +++++++++++++++++++
 3 files changed, 71 insertions(+), 3 deletions(-)
 create mode 100644 rules_dart/dart/tests/analyze_summary_group_test.bzl

diff --git a/rules_dart/dart/private/dart_analyze_aspect.bzl b/rules_dart/dart/private/dart_analyze_aspect.bzl
index ad8904df..6f44c719 100644
--- a/rules_dart/dart/private/dart_analyze_aspect.bzl
+++ b/rules_dart/dart/private/dart_analyze_aspect.bzl
@@ -810,7 +810,11 @@ def _dart_analyze_aspect_impl(target, ctx):
     if ctx.label.repo_name:
         return []
 
-    default_outputs = closure_summary_outputs(target, ctx)
+    # The closure's summaries, in a group of their own: an aspect's `default`
+    # group is built for every top-level target the aspect is applied to, so
+    # there they would be built even when no analysis is requested. The
+    # analysis reads them as action inputs, which builds them when it runs.
+    summaries = closure_summary_outputs(target, ctx)
 
     # A target's own files are its `DefaultInfo` Dart files — a library's
     # sources, which for a `flutter_library` are its package's `lib/` — plus an
@@ -819,7 +823,7 @@ def _dart_analyze_aspect_impl(target, ctx):
     info, entry, package_srcs = _analyze_target_info(target)
     own, generated_by_path = _analyze_own_files(target, entry, package_srcs)
     if own == None:
-        return [OutputGroupInfo(default = default_outputs)]
+        return [OutputGroupInfo(dart_analyzer_summaries = summaries)]
     own_paths = sorted([f.short_path for f in own.values()])
     generated = generated_by_path.values()
 
@@ -895,7 +899,7 @@ def _dart_analyze_aspect_impl(target, ctx):
 
     return [
         OutputGroupInfo(
-            default = default_outputs,
+            dart_analyzer_summaries = summaries,
             dart_fix_fixes = depset([fixes]),
             dart_fix_manifest = depset([manifest]),
             **groups
diff --git a/rules_dart/dart/tests/BUILD.bazel b/rules_dart/dart/tests/BUILD.bazel
index 8d1b6f7c..eab17228 100644
--- a/rules_dart/dart/tests/BUILD.bazel
+++ b/rules_dart/dart/tests/BUILD.bazel
@@ -14,6 +14,7 @@ load("//dart/pub/tests:pubspec_guard_test.bzl", "pubspec_guard_test_suite")
 load("//dart/pub/tests:semver_test.bzl", "semver_test_suite")
 load("//dart/pub/tests:yaml2json_test.bzl", "yaml2json_test_suite")
 load(":analyze_mode_parity_test.bzl", "analyze_mode_parity_test_suite")
+load(":analyze_summary_group_test.bzl", "analyze_summary_group_test_suite")
 load(":analyzer_summary_test.bzl", "analyzer_summary_test_suite")
 load(":analyzer_summary_tool_test.bzl", "analyzer_summary_tool_test_suite")
 load(":aot_tools_test.bzl", "aot_tools_test_suite")
@@ -242,6 +243,8 @@ refused_unpinned_sdk_test(
 
 analyze_mode_parity_test_suite(name = "analyze_mode_parity_test")
 
+analyze_summary_group_test_suite(name = "analyze_summary_group_test")
+
 aot_tools_test_suite(name = "aot_tools_test")
 
 dart_analysis_config_direct_test_suite(name = "dart_analysis_config_direct")
diff --git a/rules_dart/dart/tests/analyze_summary_group_test.bzl b/rules_dart/dart/tests/analyze_summary_group_test.bzl
new file mode 100644
index 00000000..5c8d2345
--- /dev/null
+++ b/rules_dart/dart/tests/analyze_summary_group_test.bzl
@@ -0,0 +1,61 @@
+"""Tests that `dart_analyze` puts the closure's summaries in a named output group, not `default`.
+
+Bazel builds an aspect's `default` group for every top-level target the
+aspect is applied to, so summaries there would be built whenever the aspect
+is attached, even when no analysis is requested. They are in
+`dart_analyzer_summaries`, which only a caller that asks for it builds; the
+analysis reads them as action inputs.
+"""
+
+load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")
+load("//dart/private:dart_analyze_aspect.bzl", "dart_analyze")
+
+visibility(["//dart/..."])
+
+_GroupsInfo = provider(
+    doc = "The output groups `dart_analyze` gave the probed target.",
+    fields = {
+        "has_default": "bool: whether there is a `default` group.",
+        "summaries": "list[str]: basenames in `dart_analyzer_summaries`.",
+    },
+)
+
+def _probe_impl(ctx):
+    groups = ctx.attr.dep[OutputGroupInfo]
+    summaries = getattr(groups, "dart_analyzer_summaries", depset())
+    return [_GroupsInfo(
+        has_default = hasattr(groups, "default"),
+        summaries = [f.basename for f in summaries.to_list()],
+    )]
+
+_probe = rule(
+    implementation = _probe_impl,
+    attrs = {"dep": attr.label(aspects = [dart_analyze])},
+)
+
+def _summary_group_test_impl(ctx):
+    env = analysistest.begin(ctx)
+    info = analysistest.target_under_test(env)[_GroupsInfo]
+    asserts.false(env, info.has_default, "dart_analyze must not return a `default` output group")
+    asserts.true(env, len(info.summaries) > 0, "dart_analyzer_summaries must hold the closure's summaries")
+    return analysistest.end(env)
+
+_summary_group_test = analysistest.make(_summary_group_test_impl)
+
+def analyze_summary_group_test_suite(name):
+    """Declares the output group test.
+
+    Args:
+      name: The test suite name.
+    """
+    _probe(
+        name = name + "_probe",
+        dep = "//dart/tests/analyze_mode_parity_fixture/consumer:consumer",
+        tags = ["manual"],
+    )
+    _summary_group_test(
+        name = name + "_no_default_group",
+        target_under_test = ":" + name + "_probe",
+        size = "small",
+    )
+    native.test_suite(name = name, tests = [":" + name + "_no_default_group"])
-- 
2.50.1 (Apple Git-155)
````

</details>
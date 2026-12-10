## Summary
`kernel_link_action` declares the exec SDK's `runtime_files` as inputs and tools of every `DartKernelLink`: 16 files, 232 MiB on macOS arm64 (Dart 3.13.5):
- `dart` and `dartvm`, with their `.sym` files;
- the `kernel-service`, `dartdev_aot`, `dartdevc` and `dartdevc_aot` snapshots;
- the three `vm_platform*.dill` files, `libraries.json` and a few small files.

But `kernel_link` has been an AOT snapshot run by `dartaotruntime` since `1ed775a5`, and `dartaotruntime` is the only SDK file it needs.

In a repository with 500 tests and 506 links, a clean `bazel test //...` declares **114.5 GiB** of SDK input across its links. With the change it declares **2.3 GiB** (one file, 4.6 MiB, per link), and every test passes with the links forced into the sandbox.

How much this costs depends on how links run:
- **Persistent workers, local, unsandboxed (the default):** little. Tool files are not staged per request, and their digests are cached. Links are about 0.3 % of summed spawn time there.
- **In the sandbox** (`--worker_sandboxing`, `--strategy=DartKernelLink=sandboxed`, or a strategy without workers): 15 more symlinks to create and remove per link. That is 7,590 for 506 links in a clean test build, and the same per link in every incremental build.
- **Remote execution:** each link's input root is 227 MiB larger. A remote worker must materialize those files for every link it runs, unless its cache keeps them.
- **Action keys:** every link's key covers the 16 SDK digests, so the inputs Bazel checks per action grow with no change in what the link reads.

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), Bazel 9.3.0, Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: pure Dart, no pub packages. 4 libraries in a chain and 4 `dart_binary` targets in `kernel` mode, so there is one `DartKernelLink` each. It prints the SDK files each link declares (aquery). Then it builds with links in the sandbox and runs each linked kernel with the SDK's `dart`.

```
== SDK files declared by each DartKernelLink (aquery)
  16 SDK files: bin/dart, bin/dart.sym, bin/dartaotruntime, bin/dartvm, bin/dartvm.sym, bin/snapshots/dartdev_aot.dart.snapshot, bin/snapshots/dartdevc.dart.snapshot, bin/snapshots/dartdevc_aot.dart.snapshot, bin/snapshots/kernel-service.dart.snapshot, lib/_internal/allowed_experiments.json, lib/_internal/vm_platform.dill, lib/_internal/vm_platform_product.dill, lib/_internal/vm_platform_strong.dill, lib/libraries.json, revision, version
  (the same for each of the 4 links)
== build and run with links in the sandbox (no worker)
main1: 1
main2: 2
main3: 3
main4: 4
```

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| any `DartKernelLink` with an AOT `kernel_link` | SDK files declared | 1 (`dartaotruntime`) | 16 (232 MiB) |
| clean `bazel test //...`, 506 links | SDK bytes declared over all links | 2.3 GiB | 114.5 GiB |

## Analysis
- **Where** (`rules_dart-v0.44.0`): `dart/private/dart_kernel.bzl` `kernel_link_action`, in the `exec_sdk != None` branch:

  ```starlark
  launch = aot_tool_launch(ctx, "_kernel_link", exec_sdk, exec_sdk.compile_files)
  ...
  link_tools.extend(launch.inputs)          # the tool and dartaotruntime
  ...
  transitive_inputs = [dep_kmods, exec_sdk.runtime_files]
  link_tool_depsets = [exec_sdk.runtime_files]
  ```

  `runtime_files` is, in the toolchain's own words, "the SDK files a test needs at run time to run a compiled kernel" (`dart/toolchain.bzl`). That is the VM and what it loads.
- **Why it is there.** Before `1ed775a5` ("perf(dart): run kernel_link and analyzer_summary as AOT snapshots", 2026-11-10), the link tool was a kernel started under `dart`, which needs exactly those files. That commit switched the executable to `aot_tool_launch`, whose `inputs` already hold `dartaotruntime`, but left the two `runtime_files` lines in place.
- **The kernel form still needs them:** `aot_tool_launch` returns `dart` as the executable when a tool is not an AOT snapshot. So the narrow fix keeps the runtime files for that case only.

## Proposed change
Changelog: `DartKernelLink` actions no longer take the Dart VM and SDK snapshots as inputs

Declare `exec_sdk.runtime_files` only when `launch.executable == exec_sdk.dart`:

```starlark
runtime = [exec_sdk.runtime_files] if launch.executable == exec_sdk.dart else []
transitive_inputs = [dep_kmods] + runtime
link_tool_depsets = runtime
```

A patch with a test (`//dart/tests:aot_tools_test_link_stages_no_vm`: a link declares `dartaotruntime` and none of the VM-only files) is attached at the end of this issue (it applies with `git am` to `rules_dart-v0.44.0`); we can open it as a pull request if you prefer that. The worker key changes once, because the tool files change; workers restart once after the upgrade.

## Validation
- **The repro with the patch:** 1 SDK file per link; the four binaries print the same output with the links in the sandbox.
- **Fork tests** (macOS, Dart 3.13.5):
  - the new test fails on the release and passes with the change;
  - `//dart/tests:all` passes (473 tests).
- **Downstream** (500 tests, 506 links, every link forced into the sandbox with `--strategy=DartKernelLink=sandboxed`): 500 of 500 tests pass, with the same JUnit case set (5,592 cases) as without the change. Each link declared 1 SDK file instead of 16.

---
Checked on 2026-12-10: `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no change under `rules_dart/` since it.

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# Every `DartKernelLink` declares the exec SDK's `runtime_files` (the Dart VM, its .sym files,
# the kernel-service / dartdev / dartdevc snapshots, the platform dills) as inputs and tools, although
# `kernel_link` runs as an AOT snapshot on `dartaotruntime` and reads none of them.
#
#   run.sh [WORKDIR]                 on the release tag
#   PATCH=/abs/path/to/the/patch/of/this/folder run.sh  with the proposed change applied to rules_dart
#   U0006=1 run.sh [WORKDIR]         without the macOS settings below
#
# Workspace: pure Dart, no pub packages: 4 `dart_library` targets in a chain and 4 `dart_binary`
# targets over them (`compile_mode = "kernel"`: modules plus one link each).
# Prints the SDK files and bytes each `DartKernelLink` declares (aquery), then builds and runs every
# binary with links forced into the sandbox (`--strategy=DartKernelLink=sandboxed`, no worker), so an
# undeclared read fails, and runs each linked kernel with the SDK's `dart`.
# Expected (fixed): one SDK file per link (`dartaotruntime`), and the same output.
# Needs: bazelisk (BAZEL, default `bazelisk`; no --output_base: the run uses OB_ROOT, default a fresh
# temporary directory outside the workspace) and python3. The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0009}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
PATCH="${PATCH:-}"
OB_ROOT="${OB_ROOT:-$(mktemp -d)}"
BZ+=(--output_base="$OB_ROOT/ob")
N=4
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
EOF
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
patches=""
if [[ -n "$PATCH" ]]; then
  mkdir -p patches
  # The release archive ships no `dart/tests/`, so the patch's test files are left out here.
  python3 -I - "$PATCH" patches/0001-link-inputs.patch <<'PY'
import re, sys
text = open(sys.argv[1]).read()
parts = re.split(r"(?m)^(?=diff --git )", text)
keep = [parts[0]] + [p for p in parts[1:] if not p.startswith("diff --git a/rules_dart/dart/tests/")]
open(sys.argv[2], "w").write("".join(keep))
PY
  echo 'exports_files(glob(["*.patch"]))' > patches/BUILD.bazel
  patches='    patch_strip = 2,  # the patch is relative to the repository root, the archive is rules_dart/
    patches = ["//patches:0001-link-inputs.patch"],'
fi
cat > MODULE.bazel <<EOF
module(name = "u0009_repro")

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
binaries=""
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
  mkdir -p bin
  printf "import 'package:l%d/l%d.dart';\n\nvoid main() => print('main%d: \${f%d()}');\n" $i $i $i $i > "bin/main$i.dart"
  binaries="$binaries
dart_binary(
    name = \"main$i\",
    main = \"bin/main$i.dart\",
    compile_mode = \"kernel\",
    link_modules = True,
    deps = [\"//l$i\"],
)
"
done
cat > BUILD.bazel <<EOF
load("@rules_dart//dart:defs.bzl", "dart_binary")
$binaries
EOF

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
echo "== SDK files declared by each DartKernelLink (aquery)"
"${BZ[@]}" aquery 'mnemonic("DartKernelLink", //...)' --output=jsonproto > aquery.json 2> aquery.log || { tail -20 aquery.log; exit 1; }
python3 -I - aquery.json <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
arts = {a["id"]: a for a in d.get("artifacts", [])}
frags = {f["id"]: f for f in d.get("pathFragments", [])}
def path(fid):
    parts = []
    while fid:
        f = frags[fid]; parts.append(f["label"]); fid = f.get("parentId")
    return "/".join(reversed(parts))
sets = {s["id"]: s for s in d.get("depSetOfFiles", [])}
def files(sid, seen):
    if sid in seen: return []
    seen.add(sid); s = sets[sid]; out = [path(arts[a]["pathFragmentId"]) for a in s.get("directArtifactIds", [])]
    for t in s.get("transitiveDepSetIds", []): out += files(t, seen)
    return out
for a in d.get("actions", []):
    ins = []
    for sid in a.get("inputDepSetIds", []): ins += files(sid, set())
    # The Dart SDK repository rules_dart downloads: external/ai_rules_dart++dart+dart_<platform>/.
    sdk = sorted({p.split("/", 2)[2] for p in ins
                  if p.startswith("external/") and "+dart+dart_" in p.split("/")[1]
                  and not p.split("/")[1].endswith(("_toolchains", "_module_compiler"))})
    print("  %d SDK files: %s" % (len(sdk), ", ".join(sdk)))
PY
echo "== build and run with links in the sandbox (no worker)"
"${BZ[@]}" build //... --strategy=DartKernelLink=sandboxed > build.log 2>&1 || { tail -20 build.log; exit 1; }
dart="$(ls "$OB_ROOT"/ob/external/ai_rules_dart++dart+dart_*/bin/dart 2>/dev/null | head -1)"
for i in $(seq 1 $N); do "$dart" "bazel-bin/main$i.dill"; done
````

</details>

<details>
<summary>The patch (0001-perf-kernel-stage-only-dartaotruntime-for-an-AOT-ker.patch)</summary>

````diff
From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: Downstream Contributor <noreply@example.invalid>
Date: Wed, 9 Dec 2026 18:53:12 +0200
Subject: [PATCH] perf(kernel): stage only `dartaotruntime` for an AOT
 `kernel_link`

Since `kernel_link` runs as an AOT snapshot under `dartaotruntime`
(`1ed775a5`), `kernel_link_action` still declared the exec SDK's
`runtime_files` as inputs and tools of every `DartKernelLink`: the VM, its
`.sym` files, the `kernel-service`, `dartdev` and `dartdevc` snapshots and
the platform dills, 16 files and 232 MiB per link, none of which the link
reads. The runtime it does read is already in `aot_tool_launch`'s inputs.

The runtime files are now declared only when the tool is a kernel run under
`dart`, which is the one case that needs them.

A persistent worker does not stage tool files per request, so a local build
with workers pays little for them. A link run in the sandbox (no worker,
`--worker_sandboxing`, or a strategy that disables workers) creates one link per
file, and with remote execution each link's input root names 232 MiB more.

Tests: `//dart/tests:aot_tools_test_link_stages_no_vm` (a link stages
`dartaotruntime` and none of the VM-only files).

Changelog: `DartKernelLink` actions no longer take the Dart VM and SDK snapshots as inputs
---
 rules_dart/dart/private/dart_kernel.bzl  |  9 +++++++--
 rules_dart/dart/tests/aot_tools_test.bzl | 19 +++++++++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/rules_dart/dart/private/dart_kernel.bzl b/rules_dart/dart/private/dart_kernel.bzl
index fb719d70..f86d502f 100644
--- a/rules_dart/dart/private/dart_kernel.bzl
+++ b/rules_dart/dart/private/dart_kernel.bzl
@@ -1292,8 +1292,13 @@ def kernel_link_action(
         link_tools.extend(launch.inputs)
         executable = launch.executable
         arguments = launch.prefix + [args]
-        transitive_inputs = [dep_kmods, exec_sdk.runtime_files]
-        link_tool_depsets = [exec_sdk.runtime_files]
+
+        # An AOT `kernel_link` runs on `dartaotruntime` alone, which `launch.inputs`
+        # holds. Only a kernel-form tool, started under `dart`, needs the SDK's
+        # runtime files (the VM and its snapshots).
+        runtime = [exec_sdk.runtime_files] if launch.executable == exec_sdk.dart else []
+        transitive_inputs = [dep_kmods] + runtime
+        link_tool_depsets = runtime
     else:
         link_tools.append(ctx.executable._kernel_link)
         executable = ctx.executable._kernel_link
diff --git a/rules_dart/dart/tests/aot_tools_test.bzl b/rules_dart/dart/tests/aot_tools_test.bzl
index 3985100e..7d1e960a 100644
--- a/rules_dart/dart/tests/aot_tools_test.bzl
+++ b/rules_dart/dart/tests/aot_tools_test.bzl
@@ -37,6 +37,19 @@ def _actions_run_aot_test_impl(env, target):
     for action in found:
         _check_action(env, action)
 
+# What only a kernel run under `dart` reads: the VM and the SDK's snapshots.
+_VM_ONLY = ["dartvm", "kernel-service.dart.snapshot", "dartdevc.dart.snapshot", "dartdev_aot.dart.snapshot"]
+
+def _link_stages_no_vm_test_impl(env, target):
+    """Asserts that a link, run by `dartaotruntime`, stages neither the VM nor the SDK's snapshots."""
+    found = [a for a in target.actions if a.mnemonic == "DartKernelLink"]
+    env.expect.that_int(len(found)).is_greater_than(0)
+    for action in found:
+        names = [f.basename for f in action.inputs.to_list()]
+        env.expect.that_bool("dartaotruntime" in names).equals(True)
+        for vm_file in _VM_ONLY:
+            env.expect.where(input = vm_file).that_bool(vm_file in names).equals(False)
+
 def aot_tools_test_suite(name):
     """Declares the AOT tool tests.
 
@@ -56,6 +69,12 @@ def aot_tools_test_suite(name):
         impl = _actions_run_aot_test_impl,
         target = "//dart/tests:kernel_test_modular_binary_fixture",
     )
+    analysis_test(
+        name = name + "_link_stages_no_vm",
+        attr_values = {"size": "small"},
+        impl = _link_stages_no_vm_test_impl,
+        target = "//dart/tests:kernel_test_modular_binary_fixture",
+    )
     analysis_test(
         name = name + "_sdk_summary_runs_aot",
         attr_values = {"size": "small"},
-- 
2.50.1 (Apple Git-155)
````

</details>
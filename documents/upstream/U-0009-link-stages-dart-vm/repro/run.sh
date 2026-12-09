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

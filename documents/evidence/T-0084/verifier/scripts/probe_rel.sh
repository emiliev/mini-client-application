#!/bin/bash
# probe_rel.sh <workspace> base|after : relative imports climbing from the staged file into
# another target's staging of a package (7 `..` = bazel-out/<cfg>/bin from .../X.proj/src/zz_verify/rN/lib).
set -eu
W="$1"; SIDE="$2"
D="$W/zz_verify"
UP=../../../../../../..
if [[ $SIDE == after ]]; then
  R1="$UP/external/+local_repository+zzv_ext/vfoo_ab.dart_analyze_pkg/vfoo/lib/b.dart"   # P in closure, another copy
  R2="$UP/external/ai_rules_flutter++flutter+pub_deps__collection/collection.dart_analyze_pkg/collection/lib/collection.dart"  # P outside closure
  R3="$UP/external/+local_repository+zzv_ext/vfoo_a.dart_analyze_pkg/vfoo/lib/a.dart"    # own copy (listed)
else
  R1="$UP/zz_verify/c_super/zzv_c_super.dart_analyze.extpkgs/vfoo/lib/b.dart"
  R2="$UP/zz_verify/ui/zzv_ui.dart_analyze.extpkgs/collection/lib/collection.dart"
  R3="$UP/zz_verify/r3/zzv_r3.dart_analyze.extpkgs/vfoo/lib/a.dart"
fi
for n in r1 r2 r3; do
  mkdir -p "$D/$n/lib"
  case $n in r1) R="$R1"; dep='"@zzv_ext//:vfoo_a"';; r2) R="$R2"; dep='"@pub_deps//:path"';; r3) R="$R3"; dep='"@zzv_ext//:vfoo_a"';; esac
  printf "import '%s';\n\nObject probe() => 0;\n" "$R" > "$D/$n/lib/zzv_$n.dart"
  cat > "$D/$n/BUILD.bazel" <<EOF
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "zzv_$n",
    srcs = ["lib/zzv_$n.dart"],
    language_version = "3.13",
    package_name = "zzv_$n",
    deps = [$dep],
)
EOF
done
echo "rel probes ($SIDE) written"

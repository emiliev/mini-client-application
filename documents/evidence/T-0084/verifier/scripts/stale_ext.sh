#!/bin/bash
# stale_ext.sh <logdir> <side>: per-file links -> fewer files, in one output base, unsandboxed.
#   1: deps vfoo_a + vfoo_b : {a,b} matches no record -> per-file links .extpkgs/vfoo/lib/{a,b}.dart
#   2: deps vfoo_a only     : after = shared {a} copy (no links); base = link a only.
#      A relative import of the now-stale .extpkgs/vfoo/lib/b.dart must be refused, or b pruned.
set -u
L="$1"; SIDE="$2"
W=/tmp/mc-verify-T-0084-probe-$SIDE
OB=/tmp/mc-ob-T-0084-verifier-probe-$SIDE
cd "$W" || exit 1
N=st3
D="$W/zz_verify/$N"
mkdir -p "$D/lib"
REL="../../../../../../../zz_verify/$N/zzv_$N.dart_analyze.extpkgs/vfoo/lib/b.dart"
printf "import 'package:vfoo/a.dart';\nimport '%s';\n\nint probe() => fooA();\n" "$REL" > "$D/lib/zzv_$N.dart"
EXT=$OB/execroot/_main/bazel-out/darwin_arm64-fastbuild/bin/zz_verify/$N/zzv_$N.dart_analyze.extpkgs
for step in 1:vfoo_a,vfoo_b 2:vfoo_a; do
  s="${step%%:*}"; deps="${step#*:}"
  dl=""; IFS=, read -ra ds <<< "$deps"; for d in "${ds[@]}"; do dl="$dl\"@zzv_ext//:$d\", "; done
  cat > "$D/BUILD.bazel" <<EOF
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "zzv_$N",
    srcs = ["lib/zzv_$N.dart"],
    language_version = "3.13",
    package_name = "zzv_$N",
    deps = [$dl],
)
EOF
  log="$L/stale-ext-$SIDE-$s.log"
  tool/bazelw --output_base=$OB build --config=lint --keep_going --disk_cache= --spawn_strategy=local \
    --@rules_dart//dart:analyzer_summaries=false \
    --output_groups=+dart_analyze,+dart_fix_fixes,+dart_fix_manifest //zz_verify/$N:zzv_$N > "$log" 2>&1
  echo "== $SIDE step $s (deps=$deps) exit=$?"
  echo "   .extpkgs on disk after the build: $(cd $EXT 2>/dev/null && find . \( -type l -o -type f \) | sort | tr '\n' ' ')"
  echo "   extpkgs_manifest: $(tr '\n' ' ' < $OB/execroot/_main/bazel-out/darwin_arm64-fastbuild/bin/zz_verify/$N/zzv_$N.dart_analyze.proj/.dart_tool/extpkgs_manifest.txt)"
  echo "   guard refusals: $(grep -c 'is not a declared input' "$log")"
  grep -E 'is not a declared input|zzv_st3.dart:' "$log" | sed "s#/private$OB#<OB>#g" | cut -c1-200 | sed 's/^/     > /'
done

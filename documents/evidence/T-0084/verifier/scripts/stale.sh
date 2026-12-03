#!/bin/bash
# stale.sh <logdir> <name> [extra bazel flags...]: the stale-manifest transitions on the patch side,
# one output base, unsandboxed (no --worker_sandboxing; local default).
#   A: deps vbar         -> manifest lists vbar's copy; relative import into it: guard accepts
#   B: no deps at all    -> manifest rewritten empty; same import: guard refuses (copy still on disk)
#   C: deps vbar again   -> manifest lists vbar again; guard accepts
#   D: deps vfoo_a only  -> manifest lists vfoo_a only; import into vbar's copy: guard refuses
set -u
L="$1"; N="$2"; shift 2
W=/tmp/mc-verify-T-0084-probe-after
cd "$W" || exit 1
D="$W/zz_verify/$N"
mkdir -p "$D/lib"
REL="../../../../../../../external/+local_repository+zzv_ext/vbar.dart_analyze_pkg/vbar/lib/secret.dart"
printf "import '%s';\n\nObject probe() => 0;\n" "$REL" > "$D/lib/zzv_$N.dart"
P=bazel-out/darwin_arm64-fastbuild/bin/zz_verify/$N/zzv_$N.dart_analyze.proj/.dart_tool/shared_pkgs_manifest.txt
OB=/tmp/mc-ob-T-0084-verifier-probe-after
COPY=$OB/execroot/_main/bazel-out/darwin_arm64-fastbuild/bin/external/+local_repository+zzv_ext/vbar.dart_analyze_pkg/vbar/lib/secret.dart
for step in A:vbar B: C:vbar D:vfoo_a; do
  s="${step%%:*}"; dep="${step#*:}"
  deps=""; [[ -n "$dep" ]] && deps="\"@zzv_ext//:$dep\""
  cat > "$D/BUILD.bazel" <<EOF
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "zzv_$N",
    srcs = ["lib/zzv_$N.dart"],
    language_version = "3.13",
    package_name = "zzv_$N",
    deps = [$deps],
)
EOF
  log="$L/stale-$N-$s.log"
  tool/bazelw --output_base=$OB build --config=lint --keep_going --disk_cache= \
    --@rules_dart//dart:analyzer_summaries=false \
    --output_groups=+dart_analyze,+dart_fix_fixes,+dart_fix_manifest "$@" //zz_verify/$N:zzv_$N > "$log" 2>&1
  rc=$?
  echo "== step $s (deps=[${dep}]) exit=$rc"
  echo "   manifest on disk ($(wc -c < "$OB/execroot/_main/$P" | tr -d ' ') bytes):"
  sed 's/^/     | /' "$OB/execroot/_main/$P"
  echo "   vbar copy's secret.dart on disk: $([[ -f $COPY ]] && echo yes || echo no)"
  echo "   guard refusals ('is not a declared input'): $(grep -c 'is not a declared input' "$log")"
  grep -E 'is not a declared input|uri_does_not_exist|processes:' "$log" | sed "s#$OB#<OB>#g;s#/private<OB>#<OB>#g;s#/private/tmp/mc-ob-T-0084-verifier-probe-after#<OB>#g" | cut -c1-220 | sed 's/^/     > /'
done

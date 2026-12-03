#!/bin/bash
# qux.sh <logdir>: an external package whose declared srcs omit a file its lib exports.
# Per-file links (base) point at the real repo dir; the shared copy (after) holds only declared files.
set -u
L="$1"
X=/tmp/mc-verify-T-0084-extrepo
printf "export 'hidden.dart';\n\nint q() => 1;\n" > "$X/lib/q.dart"
printf "int hidden() => 5;\n" > "$X/lib/hidden.dart"
if ! grep -q vqux "$X/BUILD.bazel"; then
  printf '\ndart_library(name = "vqux", srcs = ["lib/q.dart"], package_name = "vqux", language_version = "3.13")\n' >> "$X/BUILD.bazel"
fi
for SIDE in base after; do
  W=/tmp/mc-verify-T-0084-probe-$SIDE
  D="$W/zz_verify/c_qux"
  mkdir -p "$D/lib"
  printf "import 'package:vqux/q.dart';\n\nint useQux() => q() + hidden();\n" > "$D/lib/zzv_c_qux.dart"
  cat > "$D/BUILD.bazel" <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "zzv_c_qux",
    srcs = ["lib/zzv_c_qux.dart"],
    language_version = "3.13",
    package_name = "zzv_c_qux",
    deps = ["@zzv_ext//:vqux"],
)
EOF
  (cd "$W" && tool/bazelw --output_base=/tmp/mc-ob-T-0084-verifier-probe-$SIDE build --config=lint --keep_going --disk_cache= \
    --@rules_dart//dart:analyzer_summaries=false \
    --output_groups=+dart_analyze,+dart_fix_fixes,+dart_fix_manifest //zz_verify/c_qux:zzv_c_qux > "$L/qux-$SIDE.log" 2>&1)
  echo "== $SIDE exit=$?"
  grep -E "zzv_c_qux.dart|not a declared|ERROR" "$L/qux-$SIDE.log" | sed "s#/private/tmp/mc-ob-T-0084-verifier-probe-$SIDE#<OB>#g;s#/private/tmp/mc-verify-T-0084-probe-$SIDE#<WS>#g" | cut -c1-230
done

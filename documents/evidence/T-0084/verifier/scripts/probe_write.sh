#!/bin/bash
# probe_write.sh <workspace>: throwaway verifier probes (never committed).
#   /tmp/mc-verify-T-0084-extrepo : a local external repo with package `vfoo` owned by three libraries
#     (vfoo_a = {a}, vfoo_ab = {a,b}, vfoo_b = {b}) and package `vbar` = {bar, secret}.
#   <ws>/zz_verify/... : consumers with seeded lint/format errors and visibility probes.
set -eu
W="$1"
X=/tmp/mc-verify-T-0084-extrepo
mkdir -p "$X/lib"
: > "$X/REPO.bazel"
cat > "$X/BUILD.bazel" <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

package(default_visibility = ["//visibility:public"])

dart_library(name = "vfoo_a", srcs = ["lib/a.dart"], package_name = "vfoo", language_version = "3.13")

dart_library(name = "vfoo_ab", srcs = ["lib/a.dart", "lib/b.dart"], package_name = "vfoo", language_version = "3.13")

dart_library(name = "vfoo_b", srcs = ["lib/b.dart"], package_name = "vfoo", language_version = "3.13")

dart_library(name = "vbar", srcs = ["lib/bar.dart", "lib/secret.dart"], package_name = "vbar", language_version = "3.13")
EOF
echo "int fooA() => 1;" > "$X/lib/a.dart"
echo "int fooB() => 2;" > "$X/lib/b.dart"
echo "int bar() => 3;" > "$X/lib/bar.dart"
echo "int secret() => 4;" > "$X/lib/secret.dart"

if ! grep -q mc-verify-T-0084-extrepo "$W/MODULE.bazel"; then
  cat >> "$W/MODULE.bazel" <<'EOF'

# T-0084 verifier probe (throwaway, never committed)
local_repository = use_repo_rule("@bazel_tools//tools/build_defs/repo:local.bzl", "local_repository")
local_repository(name = "zzv_ext", path = "/tmp/mc-verify-T-0084-extrepo")
EOF
fi

D="$W/zz_verify"
mkdir -p "$D/ui/lib" "$D/pure/lib" "$D/c_sub/lib" "$D/c_split/lib" "$D/c_super/lib" "$D/c_bar/lib"

# Flutter library: lint errors, a format error, a transitive-only import (clock via intl),
# an import from outside the closure whose shared copy exists in the build (dio, used by the app).
cat > "$D/ui/lib/zzv_ui.dart" <<'EOF'
import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:vbar/secret.dart';
import 'dart:async';

class seedWidget extends StatelessWidget {
  seedWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('built');
    var unused = 1;
      return Text(NumberFormat.decimalPattern().format(clock.now().year + secret()),
        textDirection: TextDirection.ltr);
  }

  Dio get dio => Dio();
}
EOF
cat > "$D/ui/BUILD.bazel" <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "zzv_ui",
    srcs = ["lib/zzv_ui.dart"],
    language_version = "3.13",
    package_name = "zzv_ui",
    deps = [
        "@pub_deps//:flutter",
        "@pub_deps//:intl",
    ],
)
EOF

# Pure Dart: collection is outside its closure, although `collection`'s shared copy exists
# (the Flutter closure above holds it). vbar likewise (c_bar holds it).
cat > "$D/pure/lib/zzv_pure.dart" <<'EOF'
import 'package:collection/collection.dart';
import 'package:path/path.dart' as p;
import 'package:vbar/bar.dart';

String Join(List<String> parts) {
  final x = parts.firstOrNull;
  if (x == null) return '';
    return p.joinAll(parts) + '${bar()}'  ;
}

dynamic untyped(a) => a;
EOF
cat > "$D/pure/BUILD.bazel" <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "zzv_pure",
    srcs = ["lib/zzv_pure.dart"],
    language_version = "3.13",
    package_name = "zzv_pure",
    deps = ["@pub_deps//:path"],
)
EOF

# vfoo: c_sub sees {a} only (the {a,b} copy exists because c_super uses it): b must not resolve.
cat > "$D/c_sub/lib/zzv_c_sub.dart" <<'EOF'
import 'package:vfoo/a.dart';
import 'package:vfoo/b.dart';

int sub() => fooA() + fooB();
EOF
# c_split sees {a} from vfoo_a and {b} from vfoo_b: no record equals {a,b}, so per-file links.
cat > "$D/c_split/lib/zzv_c_split.dart" <<'EOF'
import 'package:vfoo/a.dart';
import 'package:vfoo/b.dart';

int split() => fooA() + fooB();
EOF
# c_super sees {a} and {a,b}: the {a,b} copy matches.
cat > "$D/c_super/lib/zzv_c_super.dart" <<'EOF'
import 'package:vfoo/a.dart';
import 'package:vfoo/b.dart';

int sup() => fooA() + fooB();
EOF
cat > "$D/c_bar/lib/zzv_c_bar.dart" <<'EOF'
import 'package:vbar/bar.dart';
import 'package:vbar/secret.dart';

int b() => bar() + secret();
EOF
cat > "$D/BUILD.bazel" <<'EOF'
EOF
for t in c_sub:vfoo_a c_split:vfoo_a,vfoo_b c_super:vfoo_a,vfoo_ab c_bar:vbar; do
  n="${t%%:*}"; deps="${t#*:}"
  dl=""
  IFS=, read -ra ds <<< "$deps"
  for d in "${ds[@]}"; do dl="$dl\"@zzv_ext//:$d\", "; done
  cat > "$D/$n/BUILD.bazel" <<EOF
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "zzv_$n",
    srcs = ["lib/zzv_$n.dart"],
    language_version = "3.13",
    package_name = "zzv_$n",
    deps = [$dl],
)
EOF
done
rm -f "$D/BUILD.bazel"
echo "probes written in $W"

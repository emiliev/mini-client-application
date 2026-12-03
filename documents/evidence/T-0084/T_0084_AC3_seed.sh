#!/bin/bash
# T-0084-AC3: writes (or removes) a seeded-error package `zz_t0084_seed` in a workspace.
# Usage: seed.sh <workspace> write|remove
# Nothing here is committed: the package exists only for the diagnostics comparison.
set -eu
W="$1"; MODE="$2"
D="$W/zz_t0084_seed"
if [[ "$MODE" == remove ]]; then rm -rf "$D"; exit 0; fi
mkdir -p "$D/ui/lib" "$D/pure/lib" "$D/test"

# A Flutter library: lint errors, a format error, an import of a package that is only a
# transitive dependency (clock, via intl) and of one outside the closure (dio).
cat > "$D/ui/lib/seed_ui.dart" <<'EOF'
import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'dart:async';

class seedWidget extends StatelessWidget {
  seedWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('built');
    var unused = 1;
      return Text(NumberFormat.decimalPattern().format(clock.now().year),
        textDirection: TextDirection.ltr);
  }

  Dio get dio => Dio();
}
EOF
cat > "$D/ui/BUILD.bazel" <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "seed_ui",
    srcs = ["lib/seed_ui.dart"],
    language_version = "3.13",
    package_name = "seed_ui",
    deps = [
        "@pub_deps//:flutter",
        "@pub_deps//:intl",
    ],
)
EOF

# A pure-Dart library with the same kinds of seeds over `path` and `meta`.
cat > "$D/pure/lib/seed_pure.dart" <<'EOF'
import 'package:collection/collection.dart';
import 'package:path/path.dart' as p;

String Join(List<String> parts) {
  final x = parts.firstOrNull;
  if (x == null) return '';
    return p.joinAll(parts)  ;
}

dynamic untyped(a) => a;
EOF
cat > "$D/pure/BUILD.bazel" <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "seed_pure",
    srcs = ["lib/seed_pure.dart"],
    language_version = "3.13",
    package_name = "seed_pure",
    deps = ["@pub_deps//:path"],
)
EOF

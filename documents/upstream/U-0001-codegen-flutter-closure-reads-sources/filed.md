## What happens
A `dart_build_runner` action takes every transitive source file of its `deps` as an action input. A body-only edit in any library of that closure therefore changes the action key and re-runs the generator, although nothing the builders see has changed and the generated file comes out byte-identical. Bazel stops there (the output did not change), so the cost is the generator runs themselves: one per package that has a generator and reaches the edited library.

The analysis actions of the same rules already have this cut-off: a dependency arrives as an analyzer summary, which a body edit leaves unchanged. The generator action takes the sources.

## Versions
`rules_dart-v0.44.0`, `rules_flutter-v0.49.0`, Bazel 9.3.0, Flutter 3.47.7 with Dart pinned to 3.13.5, macOS 26 on arm64. `rules_dart/dart/build_runner/` has no commit on `main` after `rules_dart-v0.44.0` (checked on 2026-12-14), so `main` behaves the same.

## Reproduction
`run.sh` (at the end of this issue) writes a self-contained workspace pinned to the release archives:

- `core`: a pure-Dart library with one function;
- `ui`: a `flutter_library` over `core`;
- `model_pure`: a `json_serializable` model with a `dart_build_runner` target whose deps are pure Dart (`core`, `json_annotation`);
- `model_ui`: the same model, whose deps also reach Flutter (`core`, `ui`, Flutter).

It builds both models, then changes only the string a function in `core` returns, three times, building after each edit with an execution log, and prints the `DartBuildRunner` spawns that executed.

```
== clean build
INFO: 142 processes: 23 internal, 11 darwin-sandbox, 50 local, 58 worker.
== body edit 1 in core:  return 'item v1 $n';
INFO: 3 processes: 1 internal, 2 worker.
  DartBuildRunner spawns executed: {'//model_pure:gen': 1, '//model_ui:gen': 1}
== body edit 2 in core:  return 'item v2 $n';
INFO: 3 processes: 1 internal, 2 worker.
  DartBuildRunner spawns executed: {'//model_pure:gen': 1, '//model_ui:gen': 1}
== body edit 3 in core:  return 'item v3 $n';
INFO: 3 processes: 1 internal, 2 worker.
  DartBuildRunner spawns executed: {'//model_pure:gen': 1, '//model_ui:gen': 1}
```

## Expected and actual
| | Expected | Actual |
|---|---|---|
| `DartBuildRunner` spawns per body edit in `core`, `//model_pure:gen` | 0 | 1 |
| `DartBuildRunner` spawns per body edit in `core`, `//model_ui:gen` | 0 | 1 |
| digest of the generated `item.g.dart` across the three edits | unchanged | unchanged (`cb8165afb6f5…` each time, both models) |
| inputs of the action, `//model_pure:gen` | its own sources and what describes its dependencies' API | 49 files, 16 of them `.dart`, `core/lib/core.dart` among them |
| inputs of the action, `//model_ui:gen` | the same | 929 files, 860 of them `.dart` (the Flutter framework's sources), `core/lib/core.dart` among them |

From the execution logs of the three edits: the only input whose digest changes is `core/lib/core.dart`.

## Where it comes from
`rules_dart/dart/build_runner/private/build_runner.bzl`, `_dart_build_runner_impl`:

```starlark
package_inputs = depset(
    ctx.files.srcs + ctx.files.data + [pubspec],
    transitive = [i.transitive_srcs for i in dep_infos] +
                 [i.transitive_resources for i in dep_infos],
)
args.add_all(package_inputs, before_each = "--in")

ctx.actions.run(
    executable = tool.runner,
    inputs = depset([tool.package_graph, summary.file], transitive = [package_inputs]),
    ...
```

Every dependency reaches the runner as source (`transitive_srcs`), and the action declares no `unused_inputs_list`. The SDK is already read from a summary (`--sdk-summary`); the packages are not.

## Why it matters
In a workspace where many packages have a generator (json_serializable, freezed, retrofit, injectable, go_router), a body edit in a shared library re-runs the generator of every package above it. In the repro one warm re-run costs 0.01 to 0.5 s; a real package with several builders and a Flutter closure costs more, and the runs are the critical path of the rebuild because everything that compiles the package waits for its generated files.

A measurement from an earlier release of these rules (v0.28, the former `dart_codegen` rule, which declared its inputs the same way): in a 69-package Flutter app, one body edit in a core pure-Dart utility re-ran 108 generator actions, none of which changed its output.

## Directions
Any of these would give the cut-off; we have no preference.

1. **Hand the dependencies to the runner's analyzer as summaries**, as the `dart_analyze` aspect does for its own actions, and declare the summaries as inputs in place of `transitive_srcs`. A body edit then leaves every input of the generator unchanged.
2. **Report what was not read:** have the runner record the files its analyzer and builders open, and write the dependency sources it never opened to an `unused_inputs_list`. This helps only where the analyzer does not read a dependency's source, so it needs 1 for the resolved closure, but it also prunes resources and data files.
3. **Outline inputs:** give the action a body-stripped copy of each dependency source. Builders that read a dependency's bodies are rare, but they exist, so this one would need an opt-out.

The second design was validated downstream on the former `dart_codegen` shim: every build output byte-identical with and without it, and seven dependency edits that must change a dependent's generated file (an enum value in another package, a part file, an annotation removed, a constructor, a route path) each re-ran the generator.


<details>
<summary>run.sh</summary>

````bash
#!/bin/bash
# Does a body-only edit in a library of a `dart_build_runner` target's closure re-run the generator?
# Releases: rules_dart-v0.44.0, rules_flutter-v0.49.0.
#
#   run.sh [WORKDIR]            the repro (with the two macOS settings below)
#   NO_MACOS=1 run.sh [WORKDIR] without them (Linux; on macOS arm64 the fetch then fails, issue #191)
#
# Workspace (one pub workspace, one lock):
#   core        pure-Dart library
#   ui          flutter_library over core
#   model_pure  json_serializable model whose deps are pure Dart (core)            (control)
#   model_ui    the same model; its deps also reach Flutter (core, ui, sky_engine)
# Three body-only edits in core, each followed by a build with a JSON execution log (no disk
# cache); prints the DartBuildRunner spawns that executed per edit.
# Expected: 0 per edit for both models (core's API did not change, the generated file is the same).
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options) and FVM with Flutter
# 3.47.7 (FLUTTER, default `fvm flutter`); pub get runs --offline (the pub cache must hold
# build_runner 2.16.2, json_serializable 6.14.1 and json_annotation 4.12.0).
set -euo pipefail
WORK="${1:-$(mktemp -d)/build-runner-body-edit}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-fvm flutter}"
mkdir -p "$WORK"/{core,ui,model_pure,model_ui}/lib
cd "$WORK"
echo "== workspace: $WORK"

echo "9.3.0" > .bazelversion
echo '{"flutter": "3.47.7"}' > .fvmrc
cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --incompatible_exclude_starlark_flags_from_exec_config
build --disk_cache=
EOF
# The two settings macOS arm64 needs with these releases (issue #191).
if [[ -z "${NO_MACOS:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "build_runner_body_edit_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")
bazel_dep(name = "ai_rules_flutter", version = "0.49.0", repo_name = "rules_flutter")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/SimpleSoftwareOrg/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

archive_override(
    module_name = "ai_rules_flutter",
    urls = ["https://github.com/SimpleSoftwareOrg/ai_rules_dart/releases/download/rules_flutter-v0.49.0/rules_flutter-v0.49.0.tar.gz"],
    integrity = "sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30=",
    strip_prefix = "rules_flutter-0.49.0",
)

EOF
if [[ -z "${NO_MACOS:-}" ]]; then
  printf 'dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")\ndart.toolchain(dart_version = "3.13.5")\n\n' >> MODULE.bazel
fi
cat >> MODULE.bazel <<'EOF'
flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(name = "deps", lock = "//:pubspec.lock")
use_repo(flutter, "deps", "flutter_sky_engine", "flutter_toolchains")

register_toolchains("@flutter_toolchains//:all")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.from_lock(name = "build_deps", lock = "//:pubspec.lock")
use_repo(pub, "build_deps")
EOF

cat > pubspec.yaml <<'EOF'
name: repro_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - core
  - ui
  - model_pure
  - model_ui
dev_dependencies:
  build_runner: 2.16.2
  json_serializable: 6.14.1
  # json_serializable 6.14.1 does not compile against source_helper 1.4.0 (duplicate extension
  # members); pin the version that does.
  source_helper: 1.3.13
  analyzer: 14.5.0
EOF
cat > BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "build_runner_sdk_summary")

exports_files(["pubspec.lock"])

build_runner_sdk_summary(
    name = "flutter_sdk_summary",
    embedder = "@flutter_sky_engine//:sky_engine",
    runner = "@build_deps//build_runner:runner",
    visibility = ["//visibility:public"],
)
EOF

# core: a pure-Dart library whose body the edits change.
cat > core/pubspec.yaml <<'EOF'
name: core
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
EOF
cat > core/lib/core.dart <<'EOF'
/// The edited library: only the body of [label] changes between builds.
String label(int n) {
  return 'item $n';
}
EOF
cat > core/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "core",
    srcs = glob(["lib/**/*.dart"]),
    package_name = "core",
    visibility = ["//visibility:public"],
)
EOF

cat > ui/pubspec.yaml <<'EOF'
name: ui
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  core: any
  flutter:
    sdk: flutter
EOF
cat > ui/lib/ui.dart <<'EOF'
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';

/// A widget over core, so ui's closure reaches Flutter.
class ItemLabel extends StatelessWidget {
  const ItemLabel(this.n, {super.key});
  final int n;
  @override
  Widget build(BuildContext context) => Text(label(n));
}
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "ui",
    srcs = glob(["lib/**/*.dart"]),
    data = ["pubspec.yaml"],
    package_name = "ui",
    visibility = ["//visibility:public"],
    deps = ["//core", "@deps//:flutter"],
)
EOF

model() {  # model <dir> <with_ui: 0|1>
  local d="$1" ui="$2"
  cat > "$d/pubspec.yaml" <<EOF
name: $d
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  core: any
  json_annotation: 4.12.0
$([[ $ui == 1 ]] && printf '  ui: any\n  flutter:\n    sdk: flutter\n')
dev_dependencies:
  build_runner: 2.16.2
  json_serializable: 6.14.1
EOF
  cat > "$d/lib/item.dart" <<EOF
import 'package:core/core.dart';
import 'package:json_annotation/json_annotation.dart';
$([[ $ui == 1 ]] && echo "import 'package:ui/ui.dart';")

part 'item.g.dart';

@JsonSerializable()
class Item {
  Item(this.id, this.count);
  factory Item.fromJson(Map<String, dynamic> json) => _\$ItemFromJson(json);
  final String id;
  final int count;
  Map<String, dynamic> toJson() => _\$ItemToJson(this);
  String get title => label(count);
$([[ $ui == 1 ]] && echo "  Object get widget => ItemLabel(count);")
}
EOF
  local summary="" deps='"//core", "@deps//:json_annotation"' lib_rule=dart_library lib_load='load("@rules_dart//dart:defs.bzl", "dart_build_runner", "dart_library")'
  if [[ $ui == 1 ]]; then
    summary='    sdk_summary = "//:flutter_sdk_summary",'
    deps='"//core", "//ui", "@deps//:json_annotation", "@deps//:flutter"'
    lib_rule=flutter_library
    lib_load='load("@rules_dart//dart:defs.bzl", "dart_build_runner")
load("@rules_flutter//flutter:defs.bzl", "flutter_library")'
  fi
  cat > "$d/BUILD.bazel" <<EOF
$lib_load

dart_build_runner(
    name = "gen",
    outs = ["lib/item.g.dart"],
    runner = "@build_deps//build_runner",
$summary
    deps = [$deps],
)

$lib_rule(
    name = "$d",
    srcs = glob(["lib/**/*.dart"], exclude = ["lib/item.g.dart"]) + [":lib/item.g.dart"],
    package_name = "$d",
    deps = [$deps],
)
EOF
}
model model_pure 0
model model_ui 1

echo "== pub get"
"${FLUTTER[@]}" pub get --offline >/dev/null

TARGETS=(//model_pure:model_pure //model_ui:model_ui)
echo "== clean build"
"${BZ[@]}" build --lockfile_mode=update "${TARGETS[@]}" 2>&1 | tail -2

count() {  # count <exec log>: executed DartBuildRunner spawns per target
  python3 -I - "$1" <<'PY'
import json, sys
dec, s, i, n = json.JSONDecoder(), open(sys.argv[1]).read(), 0, {}
while i < len(s):
    while i < len(s) and s[i].isspace():
        i += 1
    if i >= len(s):
        break
    o, i = dec.raw_decode(s, i)
    if o.get('mnemonic') == 'DartBuildRunner':
        t = o.get('targetLabel', '?')
        n[t] = n.get(t, 0) + 1
print('  DartBuildRunner spawns executed:', dict(sorted(n.items())) or 'none')
PY
}

for k in 1 2 3; do
  sed -i.bak "s/return 'item[^']*'/return 'item v$k \$n'/" core/lib/core.dart && rm -f core/lib/core.dart.bak
  echo "== body edit $k in core: $(grep return core/lib/core.dart | tr -s ' ')"
  "${BZ[@]}" build --lockfile_mode=update --execution_log_json_file="$WORK/exec-$k.json" --noexecution_log_sort "${TARGETS[@]}" 2>&1 | grep -E 'processes|ERROR' | tail -2
  count "$WORK/exec-$k.json"
done
"${BZ[@]}" shutdown >/dev/null 2>&1 || true
````

</details>

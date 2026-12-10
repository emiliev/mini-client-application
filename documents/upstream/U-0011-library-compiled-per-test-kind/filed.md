## Summary
A `dart_library` that a `dart_test` and a `flutter_test` both reach is compiled as two kernel modules:
- `<name>.kmod`, rules_dart's VM module, in the configuration `dart_test`'s rule transition creates;
- `<name>.flutter.kmod`, rules_flutter's module, in the top-level configuration.

Both use the same module compiler, from the same Dart SDK.

In a 144-package repository on `rules_dart-v0.44.0` / `rules_flutter-v0.49.0`, 55 labels are compiled in both test configurations, 23 of them first-party (a second count, with other tooling, gives 56), in a clean `bazel test //...` of 819 `DartKernel` spawns. Every body edit in such a library compiles both modules: a body edit in a core utility runs 2 `DartKernel` spawns where 1 would do.

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: a pure-Dart `core` with a `dart_test`, and a Flutter `ui` over `core` with a `flutter_test`. It runs `bazel test //...` with an execution log and prints the compiles of `//core`:

```
Executed 2 out of 2 tests: 2 tests pass.
== DartKernel spawns of //core: 2
  darwin_arm64-fastbuild  dills: core.flutter.kmod/0.dill, core.flutter.koutline.raw/outline.dill  sha256 f757c04efc283aab
  darwin_arm64-fastbuild-ST-5d9b44f4dbf9  dills: core.kmod/0.dill, core.koutline.raw/outline.dill  sha256 94889d4018172dae
== arguments only in the first: ['flutter', '…/patched-sdk/flutter_patched_sdk/platform_strong.dill', 'org-dartlang-app']
== arguments only in the second: ['vm', '…/dart-sdk/lib/_internal/vm_platform_strong.dill', 'bazel-out/CFG/bin', 'org-dartlang-root', '-Ddart.vm.product=false', '-Ddart.vm.asan=false', '-Ddart.vm.msan=false', '-Ddart.vm.tsan=false', '--check-imports', '--target-label', '//core:core', '--own-package', 'core']
```

## Analysis
- **The second configuration.** `rules_dart/dart/private/dart_test.bzl` (476–482, `cfg = _test_vm_transition` at 536) sets `//dart/private:vm_product` to `False` on every `dart_test`. Its `deps` edge (`executable_defines_transition`) adds the test's defines. A `flutter_test` stays in the top-level configuration; its `deps` take rules_flutter's `defines_transition`.
- **What differs in the compile** (the module params, paths normalised):
  - target `vm` against `flutter`;
  - the SDK summary: the VM platform `vm_platform_strong.dill` against Flutter's patched `platform_strong.dill`;
  - the multi-root scheme and roots (`org-dartlang-root` with `bazel-out/<cfg>/bin` as a root, against `org-dartlang-app`);
  - `-Ddart.vm.product=false` and the three sanitizer defines;
  - `--check-imports` with the target label, on the VM side only.
- **The outputs are not byte-identical.** In the repro and downstream they are the same size, but they differ in every source URI (the scheme) and in what follows from the URI lengths. Comparing the string tables of the dills of the 52 duplicate pairs downstream (the URI scheme and the length byte before each URI normalised):
  - 46 are the same in every string;
  - 6 (all pub packages: `async`, `collection`, `intl`, `material_color_utilities`, `test_api`, `typed_data`) differ further.

  That comparison is evidence, not proof of equal kernels.
- **So neither path mapping nor configuration trimming merges them.** The two actions differ in their command lines and in an input (the platform dill), not only in the output directory. Sharing would take one compile whose output both variants accept:
  - one URI scheme for both;
  - modules compiled against one platform and linked against the other. `dart:core` and the other shared libraries have the same canonical names in both platforms of one SDK, but `dart:ui` exists only in Flutter's.
  - The environment record (`--output-env-record`, `c31cbd36`; `dart.vm.product` recorded only where it is read, `79149042`) is the groundwork for the defines part. The release does not wire it for `dart_test`, and it does not cover the platform or the scheme.

## Proposed change
Changelog: A pure-Dart library that `dart_test` and `flutter_test` both reach compiles once

For a library whose closure imports no Flutter library, compile one module that both test kinds link:
- one multi-root scheme;
- the defines fixed up through the environment record, as the debug-app flavours do (`68af96b8`);
- against one platform, after checking that the library references nothing outside the libraries both platforms share.

We cannot judge the platform question from outside, so this is an issue without a patch.

**Cost today, for scale.** 55 of 819 `DartKernel` spawns in a clean test build (7 %). One extra compile per body edit in a shared library. Downstream that is the core utilities, whose body edits re-run 300 or more tests, so the extra compile is small next to the test runs.

---
Checked against the newest releases on 2026-12-10: `rules_flutter-v0.50.0` changes none of the source files named above (it re-lists a Flutter 3.44 patch version), `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no rules_dart change since it.

<details>
<summary>repro/run.sh</summary>

````bash
#!/bin/bash
# A pure-Dart `dart_library` that both a `dart_test` and a `flutter_test` reach is compiled
# twice: a VM module (`<name>.kmod`) in the configuration `dart_test`'s transition sets
# (`//dart/private:vm_product=False`) and a Flutter module (`<name>.flutter.kmod`) in the
# top-level configuration. Prints, per compile of `//core`, the configuration and the arguments
# that differ, and whether the module dills are byte-identical.
#
#   run.sh [WORKDIR]            on the release tags
#   U0006=1 run.sh [WORKDIR]    without the macOS settings below
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), Flutter 3.47.7 for
# `pub get` (FLUTTER, default `fvm flutter`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0011}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-fvm flutter}"
mkdir -p "$WORK"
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
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "u0011_repro")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")
bazel_dep(name = "ai_rules_flutter", version = "0.49.0", repo_name = "rules_flutter")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

archive_override(
    module_name = "ai_rules_flutter",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_flutter-v0.49.0/rules_flutter-v0.49.0.tar.gz"],
    integrity = "sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30=",
    strip_prefix = "rules_flutter-0.49.0",
)

EOF
if [[ -z "${U0006:-}" ]]; then
  printf 'dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")\ndart.toolchain(dart_version = "3.13.5")\n\n' >> MODULE.bazel
fi
cat >> MODULE.bazel <<'EOF'
flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(name = "deps", lock = "//:pubspec.lock")
use_repo(flutter, "deps", "flutter_toolchains")

register_toolchains("@flutter_toolchains//:all")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.project(lock = "//:pubspec.lock")
EOF
cat > pubspec.yaml <<'EOF'
name: u0011_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - core
  - ui
EOF
echo 'exports_files(["pubspec.lock"])' > BUILD.bazel
mkdir -p core/lib core/test ui/lib ui/test
cat > core/pubspec.yaml <<'EOF'
name: core
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dev_dependencies:
  test: any
EOF
echo "int twice(int n) => n * 2;" > core/lib/core.dart
cat > core/test/core_test.dart <<'EOF'
import 'package:core/core.dart';
import 'package:test/test.dart';

void main() => test('twice', () => expect(twice(2), 4));
EOF
cat > core/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library", "dart_test")

dart_library(
    name = "core",
    srcs = ["lib/core.dart"],
    package_name = "core",
    data = ["pubspec.yaml"],
    visibility = ["//visibility:public"],
)

dart_test(
    name = "core_test",
    main = "test/core_test.dart",
    deps = [":core", "@deps//:test"],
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
dev_dependencies:
  flutter_test:
    sdk: flutter
EOF
cat > ui/lib/ui.dart <<'EOF'
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';

Widget label(int n) => Text('${twice(n)}', textDirection: TextDirection.ltr);
EOF
cat > ui/test/ui_test.dart <<'EOF'
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

void main() {
  testWidgets('label', (tester) async {
    await tester.pumpWidget(label(2));
    expect(find.text('4'), findsOneWidget);
  });
}
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")

flutter_library(
    name = "ui",
    srcs = ["lib/ui.dart"],
    package_name = "ui",
    data = ["pubspec.yaml"],
    deps = ["//core", "@deps//:flutter"],
)

flutter_test(
    name = "ui_test",
    main = "test/ui_test.dart",
    package_name = "ui",
    deps = [":ui", "@deps//:flutter_test"],
)
EOF
"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
"${BZ[@]}" test //... --execution_log_json_file="$WORK/exec.json" --noexecution_log_sort > test.log 2>&1 || { tail -20 test.log; exit 1; }
grep -E "^Executed" test.log
python3 -I - "$WORK/exec.json" "$("${BZ[@]}" info execution_root 2>/dev/null)" <<'PY'
import hashlib, json, os, re, sys
dec = json.JSONDecoder(); buf = open(sys.argv[1]).read(); i = 0; compiles = []
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    if o.get("mnemonic") == "DartKernel" and o.get("targetLabel") == "//core:core":
        compiles.append(o)
print("== DartKernel spawns of //core: %d" % len(compiles))
root = sys.argv[2]
norm = lambda s: re.sub(r"bazel-out/[^/]+/", "bazel-out/CFG/", s).replace(".flutter.", ".")
args = []
for c in compiles:
    out = [o["path"] for o in c["actualOutputs"] if o["path"].endswith(".dill")]
    params = [a[1:] for a in c["commandArgs"] if a.startswith("@")]
    lines = open(os.path.join(root, params[0])).read().split("\n") if params else c["commandArgs"]
    args.append([norm(l) for l in lines])
    digest = hashlib.sha256(b"".join(open(os.path.join(root, p), "rb").read() for p in sorted(out))).hexdigest()[:16]
    print("  %s  dills: %s  sha256 %s" % (out[0].split("/")[1], ", ".join(p.rsplit("/", 2)[-2] + "/" + p.rsplit("/", 1)[-1] for p in sorted(out)), digest))
if len(args) == 2:
    a, b = args
    print("== arguments only in the first: %s" % [x for x in a if x not in b])
    print("== arguments only in the second: %s" % [x for x in b if x not in a])
PY
````

</details>
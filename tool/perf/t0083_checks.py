"""T-0083 correctness checks for rules patch 0004 (codegen `unused_inputs_list`). Counts and bytes only,
so they are valid without AC power or an exclusive window.

  python3 -I tool/perf/t0083_checks.py o4 [--base origin/main] [--builds B1 B2 B4]
      T_0083_AC3_byte_identity_<B>: every first-party output of a clean build is byte-identical between
      a checkout of --base and this tree.
  python3 -I tool/perf/t0083_checks.py adversarial
      T_0083_AC3_adversarial_<case>: a temporary fixture (written, built, deleted) where each edit to a
      dependency must re-run the dependent's codegen; the incremental outputs must equal a clean build
      of the same tree (O3), and a body-only control edit must not re-run the summarised codegen.

Bazel runs through tool/bazelw with output bases under /tmp/mc-ob-T-0083-*, every server is shut down,
and the tree is restored byte for byte (checked).
"""
import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import buildstats  # noqa: E402
import oracles  # noqa: E402
import run_matrix as rm  # noqa: E402

REPO = os.path.dirname(os.path.dirname(HERE))
OB = "/tmp/mc-ob-T-0083-"
OUT = os.path.join(HERE, "perf-out", "t0083")
# New outputs of the patch by design: excluded from the byte-identity comparison, with this reason.
NEW_BY_DESIGN = (".codegen_unused_inputs", ".codegen_prunable_inputs")


def rm_tree(path):
    if path and os.path.lexists(path):
        assert path.startswith(OB) or path.startswith("/private" + OB), path
        subprocess.run(["/bin/chmod", "-R", "u+w", path], capture_output=True)
        subprocess.run(["/bin/rm", "-rf", path], capture_output=True)


def bazel(repo, ob, *args, timeout=3600):
    return subprocess.run([os.path.join(repo, "tool", "bazelw"), "--output_base=" + ob] + list(args),
                          cwd=repo, capture_output=True, text=True, timeout=timeout)


def shutdown(repo, ob):
    bazel(repo, ob, "shutdown", timeout=300)


def build_args(build):
    command, target_args = rm.BUILDS[build]
    if command == "test":  # B3's outputs are B4's minus the test runs; byte identity needs the build
        command = "build"
    return [command, "--lockfile_mode=error", "--disk_cache=", "--color=no", "--curses=no"] + \
        [a for a in target_args if not a.startswith("--build_tests_only")
         and not a.startswith("--test_tag_filters")]


def filtered(manifest):
    return {k: v for k, v in manifest.items() if not k.endswith(NEW_BY_DESIGN)}


NEW_FLAGS = ("--prunable-inputs", "--unused-inputs-list")


def normalise_params(ob, manifest):
    """A codegen action's `*-0.params` file is its command line, not a build output: the patch adds
    exactly NEW_FLAGS (and their values) to it. Re-hash every params file with those lines removed,
    so a params file differs only if anything else on the command line changed."""
    root = os.path.join(ob, "execroot", "_main", "bazel-out")
    out = dict(manifest)
    n = 0
    for rel in manifest:
        if not rel.endswith("-0.params"):
            continue
        with open(os.path.join(root, rel), "rb") as f:
            lines = f.read().split(b"\n")
        kept, skip = [], False
        for ln in lines:
            if skip:
                skip = False
                continue
            if ln.decode(errors="replace") in NEW_FLAGS:
                skip = True
                n += 1
                continue
            kept.append(ln)
        out[rel] = hashlib.sha256(b"\n".join(kept)).hexdigest()
    return out, n


def check_o4(base_ref, builds):
    sha = subprocess.run(["git", "rev-parse", base_ref], cwd=REPO, capture_output=True,
                         text=True).stdout.strip()
    base_src = OB + "base-src"
    rm_tree(base_src)
    subprocess.run(["git", "clone", "-q", "--no-hardlinks", REPO, base_src], check=True)
    subprocess.run(["git", "checkout", "-q", sha], cwd=base_src, check=True)
    os.makedirs(OUT, exist_ok=True)
    results = {}
    try:
        for b in builds:
            mans = {}
            for name, repo in (("base", base_src), ("branch", REPO)):
                ob = OB + "o4-%s-%s" % (name, b)
                rm_tree(ob)
                try:
                    r = bazel(repo, ob, *build_args(b))
                    if r.returncode:
                        raise SystemExit("%s build %s failed:\n%s" % (name, b, r.stderr[-3000:]))
                    raw = rm.manifest(ob)
                    mans[name + "_raw"] = raw
                    mans[name], mans[name + "_flags"] = normalise_params(ob, raw)
                finally:
                    shutdown(repo, ob)
                    rm_tree(ob)
            new = sorted(k for k in mans["branch"] if k.endswith(NEW_BY_DESIGN))
            res = oracles.o4(mans["base"], filtered(mans["branch"]))
            raw = oracles.o4(mans["base_raw"], filtered(mans["branch_raw"]))
            outputs_only = {k: v for k, v in filtered(mans["branch_raw"]).items()
                            if not k.endswith("-0.params")}
            res_out = oracles.o4({k: v for k, v in mans["base_raw"].items() if not k.endswith("-0.params")},
                                 outputs_only)
            res["new_by_design"] = len(new)
            res["params_differing_raw"] = raw["differing"]
            res["new_flag_lines_removed"] = mans["branch_flags"]
            res["outputs_excluding_params"] = {"compared": res_out["compared"],
                                               "differing": res_out["differing"],
                                               "identical": res_out["identical"]}
            res["base"] = sha
            results[b] = res
            print("T_0083_AC3_byte_identity_%s %s: %d build outputs (no params files) compared, %d "
                  "differ; %d codegen params files differ raw and %d after removing the %d new flag "
                  "lines; only_in_base %d, only_in_branch %d, new by design %d" % (
                      b, "PASS" if res["identical"] and res_out["identical"] else "FAIL",
                      res_out["compared"], res_out["differing"], raw["differing"], res["differing"],
                      mans["branch_flags"], len(res["only_in_1"]), len(res["only_in_2"]), len(new)),
                  flush=True)
    finally:
        rm_tree(base_src)
    with open(os.path.join(OUT, "o4.json"), "w") as f:
        json.dump(results, f, indent=1)
    return all(r["identical"] for r in results.values())


# --- adversarial fixture -------------------------------------------------------------------------
FIX = "zz_t0083_fixture"  # a temporary top-level package dir, deleted afterwards

FILES = {
    "dep/BUILD.bazel": '''load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "dep",
    package_name = "zz_dep",
    srcs = ["lib/dep.dart"],
    language_version = "3.13",
    visibility = ["//visibility:public"],
    deps = ["@pub_deps//:json_annotation"],
)
''',
    "dep/lib/dep.dart": '''import 'package:json_annotation/json_annotation.dart';

/// A colour the dependents serialise; its wire values are in their generated code.
enum Color {
  @JsonValue('r')
  red,
  @JsonValue('g')
  green,
}

/// A service the dependents inject.
abstract class Service {
  /// A body the control edit changes.
  String greet() {
    return 'hello';
  }
}
''',
    "app/BUILD.bazel": '''load("@rules_dart//dart:defs.bzl", "dart_codegen", "dart_library")
load("@rules_dart//dart/ext/injectable:defs.bzl", "injectable_package")

_DEPS = [
    "//%(fix)s/dep",
    "@pub_deps//:freezed_annotation",
    "@pub_deps//:injectable",
    "@pub_deps//:json_annotation",
]

dart_library(
    name = "_stage",
    package_name = "zz_app",
    srcs = glob(["lib/**/*.dart"], exclude = ["lib/**/*.g.dart", "lib/**/*.freezed.dart", "lib/**/*.config.dart"]),
    language_version = "3.13",
    deps = _DEPS,
)

# json over a model whose fields use a cross-package enum (summary) and a same-package enum (staged).
dart_codegen(
    name = "model_json",
    package_name = "zz_app",
    src = "lib/src/model.dart",
    generator_bin = "@rules_dart//dart/ext/json_serializable:shim",
    language_version = "3.13",
    output_suffixes = [".json_serializable.g.part"],
    deps = [":_stage"],
)

# freezed over a class that embeds a same-package class: its copyWith depends on whether that
# class is itself freezed.
dart_codegen(
    name = "box_freezed",
    package_name = "zz_app",
    src = "lib/src/box.dart",
    generator_bin = "@rules_dart//dart/ext/freezed:shim",
    language_version = "3.13",
    output_suffixes = [".freezed.dart"],
    deps = [":_stage"],
)

dart_codegen(
    name = "content_freezed",
    package_name = "zz_app",
    src = "lib/src/content.dart",
    generator_bin = "@rules_dart//dart/ext/freezed:shim",
    language_version = "3.13",
    output_suffixes = [".freezed.dart"],
    deps = [":_stage"],
)

injectable_package(
    name = "di",
    srcs = ["lib/src/repo.dart"],
    init = "lib/src/di.dart",
    init_deps = ["@pub_deps//:get_it"],
    language_version = "3.13",
    package_name = "zz_app",
    shard_deps = [":_stage"],
)
''',
    "ui/BUILD.bazel": '''load("@rules_dart//dart:defs.bzl", "dart_codegen")
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "_stage",
    package_name = "zz_ui",
    srcs = ["lib/src/routes.dart", "lib/src/ui_model.dart"],
    language_version = "3.13",
    deps = [
        "//%(fix)s/dep",
        "@pub_deps//:flutter",
        "@pub_deps//:go_router",
        "@pub_deps//:json_annotation",
    ],
)

# json in a Flutter closure (no summaries): its output depends on an enum read from source.
dart_codegen(
    name = "ui_model_json",
    package_name = "zz_ui",
    src = "lib/src/ui_model.dart",
    generator_bin = "@rules_dart//dart/ext/json_serializable:shim",
    language_version = "3.13",
    output_suffixes = [".json_serializable.g.part"],
    deps = [
        ":_stage",
        "@flutter_sky_engine//:sky_engine",
    ],
)

# go_router over typed routes: the closure holds Flutter, so no summaries; the shim reads sources.
dart_codegen(
    name = "routes_go_router",
    package_name = "zz_ui",
    src = "lib/src/routes.dart",
    generator_bin = "@rules_dart//dart/ext/go_router:shim",
    language_version = "3.13",
    output_suffixes = [".go_router.g.part"],
    deps = [
        ":_stage",
        "//%(fix)s/dep",
        "@flutter_sky_engine//:sky_engine",
        "@pub_deps//:flutter",
        "@pub_deps//:go_router",
    ],
)
''',
    "ui/lib/src/routes.dart": '''import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:zz_dep/dep.dart';

part 'routes.g.dart';

/// A typed route with a query parameter of a dependency's enum type.
@TypedGoRoute<ColorRoute>(path: '/color')
class ColorRoute extends GoRouteData with $ColorRoute {
  /// Creates the route.
  const ColorRoute({required this.color});

  /// The colour, from the query string.
  final Color color;

  @override
  Widget build(BuildContext context, GoRouterState state) => const SizedBox();
}
''',
    "ui/lib/src/ui_model.dart": '''import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:zz_dep/dep.dart';

part 'ui_model.g.dart';

/// A Flutter-side model: its closure holds Flutter, so its codegen gets no summaries.
@immutable
@JsonSerializable()
class UiModel {
  /// Creates a model.
  const UiModel(this.color);

  /// Reads a model.
  factory UiModel.fromJson(Map<String, dynamic> json) => _$UiModelFromJson(json);

  /// The colour.
  final Color color;

  /// Writes the model.
  Map<String, dynamic> toJson() => _$UiModelToJson(this);
}
''',
    "app/lib/src/shade.dart": '''import 'package:json_annotation/json_annotation.dart';

/// A same-package enum the model serialises.
enum Shade {
  @JsonValue('l')
  light,
  @JsonValue('d')
  dark,
}
''',
    "app/lib/src/model.dart": '''import 'package:json_annotation/json_annotation.dart';
import 'package:zz_dep/dep.dart';
import 'package:zz_app/src/shade.dart';

part 'model.g.dart';
part 'model_extra.dart';

/// A model whose generated code depends on two enums defined elsewhere.
@JsonSerializable()
class Model {
  /// Creates a model.
  Model(this.color, this.shade, this.extra);

  /// Reads a model.
  factory Model.fromJson(Map<String, dynamic> json) => _$ModelFromJson(json);

  /// The colour.
  final Color color;

  /// The shade.
  final Shade shade;

  /// A class declared in a part file.
  final Extra extra;

  /// Writes the model.
  Map<String, dynamic> toJson() => _$ModelToJson(this);
}
''',
    "app/lib/src/model_extra.dart": '''part of 'model.dart';

/// Declared in a part file of the model's library.
@JsonSerializable()
class Extra {
  /// Creates an extra.
  Extra(this.note);

  /// Reads an extra.
  factory Extra.fromJson(Map<String, dynamic> json) => _$ExtraFromJson(json);

  /// A note.
  final String note;

  /// Writes the extra.
  Map<String, dynamic> toJson() => _$ExtraToJson(this);
}
''',
    "app/lib/src/content.dart": '''import 'package:freezed_annotation/freezed_annotation.dart';

part 'content.freezed.dart';

/// Embedded by Box.
@freezed
abstract class Content with _$Content {
  /// Creates a content.
  const factory Content({required int value}) = _Content;
}
''',
    "app/lib/src/box.dart": '''import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zz_app/src/content.dart';

part 'box.freezed.dart';

/// Embeds Content; freezed generates a deep copyWith only while Content is freezed.
@freezed
abstract class Box with _$Box {
  /// Creates a box.
  const factory Box({required Content content}) = _Box;
}
''',
    "app/lib/src/repo.dart": '''import 'package:injectable/injectable.dart';
import 'package:zz_dep/dep.dart';

/// Injected with a Service.
@injectable
class Repo {
  /// Creates a repo.
  Repo(this.service);

  /// The service.
  final Service service;
}
''',
    "app/lib/src/di.dart": '''import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:zz_app/src/di.config.dart';

/// Configures the fixture's container.
@InjectableInit()
FutureOr<GetIt> configure(GetIt getIt, String? environment) =>
    getIt.init(environment: environment);
''',
}

# Each case: (name, files to rewrite, the codegen labels that must re-run).
CONTENT_PLAIN = '''/// Embedded by Box; no longer freezed.
class Content {
  /// Creates a content.
  const Content({required this.value});

  /// The value.
  final int value;
}
'''

CASES = [
    ("enum_value_in_a_dependency_package",
     {"dep/lib/dep.dart": ("@JsonValue('g')\n  green,", "@JsonValue('g')\n  green,\n  @JsonValue('b')\n  blue,")},
     ["model_json", "routes_go_router", "ui_model_json"],
     ["model.json_serializable.g.part", "routes.go_router.g.part",
      "ui_model.json_serializable.g.part"]),
    ("route_path_change",
     {"ui/lib/src/routes.dart": ("path: '/color'", "path: '/colour'")},
     ["routes_go_router"], ["routes.go_router.g.part"]),
    ("enum_wire_value_in_the_same_package",
     {"app/lib/src/shade.dart": ("@JsonValue('d')", "@JsonValue('D')")},
     ["model_json"], ["model.json_serializable.g.part"]),
    ("field_in_a_part_file",
     {"app/lib/src/model_extra.dart": ("  Extra(this.note);\n\n",
                                       "  Extra(this.note, this.count);\n\n  /// A count.\n  final int count;\n\n")},
     ["model_json"], ["model.json_serializable.g.part"]),
    ("annotation_removed_from_an_embedded_class",
     {"app/lib/src/content.dart": None},  # whole-file rewrite, see CONTENT_PLAIN
     ["box_freezed", "content_freezed"], ["box.freezed.dart", "content.freezed.dart"]),
    ("injectable_constructor_signature",
     {"app/lib/src/repo.dart": ("  Repo(this.service);\n", "  Repo(this.service, this.color);\n\n  /// A colour.\n  final Color color;\n")},
     ["_di_src_repo_inj"], ["repo.injectable.json"]),
]
CONTROL = ("body_only_edit_in_a_dependency",
           {"dep/lib/dep.dart": ("return 'hello';", "return 'hello there';")})


def write_fixture(root):
    for rel, text in FILES.items():
        p = os.path.join(root, FIX, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        with open(p, "w") as f:
            f.write(text % {"fix": FIX} if rel.endswith("BUILD.bazel") else text)


def apply_case(root, changes):
    for rel, change in changes.items():
        p = os.path.join(root, FIX, rel)
        if change is None:
            with open(p, "w") as f:
                f.write(CONTENT_PLAIN)
            continue
        with open(p) as f:
            s = f.read()
        old, new = change
        assert s.count(old) == 1, (rel, old)
        with open(p, "w") as f:
            f.write(s.replace(old, new))


def codegen_outputs(ob):
    """path -> sha256 of every fixture output under bazel-out/*/bin/<FIX>."""
    m = {}
    root = os.path.join(ob, "execroot", "_main", "bazel-out")
    for cfg in os.listdir(root) if os.path.isdir(root) else []:
        base = os.path.join(root, cfg, "bin", FIX)
        for dp, dns, fns in os.walk(base):
            dns[:] = [d for d in dns if ".pkg_roots." not in d and not d.endswith(".runfiles")]
            for fn in fns:
                p = os.path.join(dp, fn)
                if os.path.islink(p) or fn.endswith(NEW_BY_DESIGN) or fn.endswith(".runfiles_manifest"):
                    continue
                with open(p, "rb") as f:
                    m[os.path.relpath(p, root).split("/", 1)[1]] = hashlib.sha256(f.read()).hexdigest()
    return m


def executed_codegen(exec_log):
    out = set()
    for sp in buildstats.iter_spawns(exec_log):
        if not sp.get("cacheHit") and sp.get("mnemonic") in ("DartCodegen", "DartAggregateCodegen") \
                and sp.get("targetLabel", "").startswith("//" + FIX):
            out.add(sp["targetLabel"].split(":")[-1])
    return out


def check_adversarial():
    target = "//%s/..." % FIX
    root = os.path.join(OB + "adv-src")
    rm_tree(root)
    # A private copy of the tree, so the checkout is never edited.
    subprocess.run(["git", "clone", "-q", "--no-hardlinks", REPO, root], check=True)
    for rel in ("MODULE.bazel", "third_party/rules_patches/ai_rules_dart"):
        src = os.path.join(REPO, rel)
        dst = os.path.join(root, rel)
        if os.path.isdir(src):
            shutil.rmtree(dst)
            shutil.copytree(src, dst)
        else:
            shutil.copy2(src, dst)
    write_fixture(root)
    os.makedirs(OUT, exist_ok=True)
    results = []
    ok = True
    inc = OB + "adv-inc"
    rm_tree(inc)
    common = ["--lockfile_mode=error", "--disk_cache=", "--color=no", "--curses=no"]
    try:
        r = bazel(root, inc, "build", *common, target)
        if r.returncode:
            raise SystemExit("fixture base build failed:\n" + r.stderr[-4000:])
        prev_out = codegen_outputs(inc)
        # The control first: a body-only edit in the dependency must not re-run summarised codegen.
        for name, changes, expect, must_change in [(CONTROL[0], CONTROL[1], [], [])] + CASES:
            apply_case(root, changes)
            log = os.path.join(OUT, "%s.exec.json" % name)
            r = bazel(root, inc, "build", *common, "--execution_log_json_file=" + log,
                      "--noexecution_log_sort", target)
            if r.returncode:
                raise SystemExit("%s: incremental build failed:\n%s" % (name, r.stderr[-4000:]))
            ran = executed_codegen(log)
            inc_out = codegen_outputs(inc)
            clean = OB + "adv-clean"
            rm_tree(clean)
            try:
                r = bazel(root, clean, "build", *common, target)
                if r.returncode:
                    raise SystemExit("%s: clean build failed:\n%s" % (name, r.stderr[-4000:]))
                clean_out = codegen_outputs(clean)
            finally:
                shutdown(root, clean)
                rm_tree(clean)
            same = inc_out == clean_out
            differ = sorted(k for k in set(inc_out) | set(clean_out) if inc_out.get(k) != clean_out.get(k))
            # The edit must change a generated output, otherwise "incremental == clean" proves
            # nothing about staleness.
            changed = sorted(k for k in set(inc_out) | set(prev_out)
                             if inc_out.get(k) != prev_out.get(k))
            prev_out = inc_out
            gen_changed = [k for k in changed if k.endswith((".g.part", ".freezed.dart", ".json"))]
            if expect:
                reran = all(e in ran for e in expect)
                changed_names = {os.path.basename(k) for k in gen_changed}
                meaningful = bool(gen_changed) and all(m in changed_names for m in must_change)
            else:  # control: the summarised json and freezed actions must stay cut off
                reran = not ({"model_json", "box_freezed", "content_freezed"} & ran)
                meaningful = True
            passed = same and reran and meaningful
            ok = ok and passed
            rec = {"case": name, "expected_rerun": expect, "must_change": must_change,
                   "codegen_ran": sorted(ran),
                   "incremental_equals_clean": same, "differing": differ[:20],
                   "generated_outputs_changed_by_the_edit": gen_changed,
                   "outputs_compared": len(clean_out), "pass": passed}
            results.append(rec)
            print("T_0083_AC3_adversarial_%s %s: codegen ran %s (expected %s); generated outputs the "
                  "edit changed: %s; incremental == clean: %s over %d outputs" % (
                      name, "PASS" if passed else "FAIL", sorted(ran),
                      expect or "none of the summarised", [os.path.basename(c) for c in gen_changed],
                      same, len(clean_out)))
    finally:
        shutdown(root, inc)
        rm_tree(inc)
        rm_tree(root)
    with open(os.path.join(OUT, "adversarial.json"), "w") as f:
        json.dump(results, f, indent=1)
    return ok


def main(argv=None):
    ap = argparse.ArgumentParser(prog="t0083_checks.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("o4")
    a.add_argument("--base", default="origin/main")
    a.add_argument("--builds", nargs="+", default=["B1", "B2", "B4"])
    sub.add_parser("adversarial")
    ns = ap.parse_args(argv)
    if ns.cmd == "o4":
        return 0 if check_o4(ns.base, ns.builds) else 1
    return 0 if check_adversarial() else 1


if __name__ == "__main__":
    sys.exit(main())

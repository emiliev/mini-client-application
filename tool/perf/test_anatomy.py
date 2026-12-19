"""Kernel anatomy of `bazel test //...` from an execution log (T-0094 step 1, question 1).

  python3 -I tool/perf/test_anatomy.py EXEC_LOG [--app-log B1_EXEC_LOG] [--json OUT] [--md OUT]

Reads one JSON execution log (`--execution_log_json_file`, plain or .gz) of a test build: counts only,
no timing. It reports:
 - every kernel-family spawn, classified by kind (library module, test entry point, link, tool
   build), configuration (the `bazel-out/<config>/` of its outputs) and variant (`.flutter.*` from
   rules_flutter, plain `.kmod` from rules_dart);
 - every library compiled more than once in the build, with the reason (two configurations, two
   variants, or both), for first-party libraries and for external ones (the Flutter framework, pub
   packages, tools);
 - per test target: its entry-point compile, its link (number of input modules and their bytes),
   its runner and the other per-test actions (assets, library tags), and which per-test outputs
   are byte-identical across tests (could be shared);
 - with `--app-log`: which libraries the app build (`build --config=sim`) compiles again although
   the test build compiled them (plan 04 X-17), and whether any of those outputs are identical.
"""
import argparse
import collections
import gzip
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import execlog  # noqa: E402

# T-0094 after T-0093 (rules_dart-v0.44.0): DartOutlineStable copies each module's outline
# (`.koutline.raw` -> `.koutline`), DartKernelBig is the module compile of a 2,048+ source library,
# DartLinkCheck a binary's dart:mirrors check.
# T-0098 (rules_dart 1.1.0, read from `aquery --output=summary` of the test, lint and app graphs): no
# DartOutlineStable any more (kept for trees on the old rules); the one-off tool builds DartPatchSnapshot and
# FlutterAssetsToolKernel/Snapshot (present on 0.44 too) are counted with the other tool builds.
KERNEL = ("DartKernel", "DartKernelBig", "DartKernelLink", "DartOutlineStable", "DartLinkCheck",
          "DartModuleCompilerKernel", "DartModuleCompilerSnapshot", "FlutterKernelCompile",
          "DartTestRunnerSnapshot", "DartCompile", "DartPatchSnapshot", "FlutterAssetsToolKernel",
          "FlutterAssetsToolSnapshot")
PER_TEST = ("TestRunner", "FlutterAssets", "FlutterExtractLibraryTags")
CFG = re.compile(r"^bazel-out/([^/]+)/bin/")


def open_log(path):
    return gzip.open(path, "rt") if path.endswith(".gz") else open(path)


def config_of(paths):
    for p in paths:
        m = CFG.match(p)
        if m:
            return m.group(1)
    return "?"


def short_config(cfg):
    """A readable name: the transitioned pure-Dart test config ends in -ST-<hash>."""
    if "-opt-exec" in cfg:
        return "exec"
    if cfg.startswith("ios_"):
        return "app-ios"
    if "-dbg" in cfg:
        return "app-dbg"
    if "-ST-" in cfg:
        return "dart-test(ST)"
    return "flutter-test"


def is_flutter_output(path):
    """rules_flutter's kernel outputs: `<name>.flutter.kmod`, `<name>.flutter_entry.kmod`,
    `<name>.flutter_base.dill`, … Only the output's own base name (the first segment below its
    package that carries the target name) is looked at, never a package or repository name such
    as `flutter_darwin-arm64` or `mc_flutter_x`."""
    for seg in path.split("/"):
        if ".flutter." in seg or ".flutter_entry." in seg or ".flutter_base." in seg:
            return True
    return False


def kernel_kind(sp):
    """(kind, variant) of a kernel-family spawn from its outputs."""
    outs = sp.get("listedOutputs") or [o.get("path", "") for o in sp.get("actualOutputs") or []]
    m = sp.get("mnemonic")
    joined = " ".join(outs)
    variant = "flutter" if any(is_flutter_output(o) for o in outs) else "dart"
    if m == "DartOutlineStable":
        return "outline", variant
    if m in ("DartKernel", "DartKernelBig"):
        # Exec first: since v0.44.0 the rules' own tools compile their closures as modules plus
        # an `.entry.kmod` too, which is no test entry.
        if "-opt-exec/" in joined:
            return "tool", variant
        if ".flutter_entry.kmod" in joined or ".entry.kmod" in joined:
            return "entry", variant
        if "app_debug" in joined:
            return "lib", "app_debug"
        return "lib", variant
    if m == "DartKernelLink":
        if "base.dill" in joined:
            return "base-link", variant
        if ".linked.dill" in joined or "-opt-exec/" in joined:
            return "tool", variant  # a dart_binary's link (v0.44.0), not a test's
        return "link", variant
    return "tool", variant


def input_class(path):
    """sdk: the Dart SDK and Flutter engine files a tool needs; module: kernel modules and dills;
    other: sources, params, package configs, assets."""
    if "/dart-sdk/" in path or "flutter_darwin-arm64/" in path and not path.startswith("bazel-out/"):
        return "sdk"
    if path.endswith((".dill", ".koutline", ".koutline.raw")) or ".kmod/" in path or ".klib/" in path:
        return "module"
    return "other"


def input_bytes(sp, by_class=None):
    n = b = 0
    for i in sp.get("inputs") or []:
        n += 1
        try:
            s = int(((i.get("digest") or {}).get("sizeBytes")) or 0)
        except ValueError:
            s = 0
        b += s
        if by_class is not None:
            c = by_class.setdefault(input_class(i.get("path", "")), [0, 0])
            c[0] += 1
            c[1] += s
    return n, b


def output_digest(sp, suffix=None):
    """A digest over the spawn's actual outputs, for identity checks across targets: each path is
    taken relative to the target's package, with the target's own name replaced, so two tests'
    outputs compare equal when only their names and packages differ."""
    lab = sp.get("targetLabel", "")
    pkg, _, name = lab.lstrip("@").partition(":")
    pkg = pkg.split("//", 1)[-1]
    parts = []
    for o in sp.get("actualOutputs") or []:
        p = CFG.sub("", o.get("path", ""))
        if suffix and not p.endswith(suffix):
            continue
        if pkg and p.startswith(pkg + "/"):
            p = p[len(pkg) + 1:]
        if name:  # the target's name as a whole path-segment prefix (`t_flutter_assets`, `t.dill`)
            p = re.sub(r"(^|/)%s(?=[._/]|$)" % re.escape(name), r"\1<target>", p)
        parts.append((p, (o.get("digest") or {}).get("hash")))
    return tuple(sorted(parts))


def scan(path):
    """One pass over the log: the records the reports need (kept small)."""
    kern, per_test, other = [], [], collections.Counter()
    for sp in execlog.iter_json_objects(open_log(path)):
        m = sp.get("mnemonic", "")
        outs = sp.get("listedOutputs") or [o.get("path", "") for o in sp.get("actualOutputs") or []]
        lab = sp.get("targetLabel", "")
        cfg = config_of(outs)
        if m in KERNEL:
            kind, variant = kernel_kind(sp)
            cls = {}
            n_in, b_in = input_bytes(sp, cls)
            kern.append({"m": m, "label": lab, "cfg": cfg, "kind": kind, "variant": variant,
                         "inputs": n_in, "input_bytes": b_in, "runner": sp.get("runner"), "by_class": cls,
                         "out": output_digest(sp, ".dill") if kind in ("lib", "entry") else (),
                         "cache_hit": bool(sp.get("cacheHit"))})
        elif m in PER_TEST:
            cls = {}
            n_in, b_in = input_bytes(sp, cls)
            per_test.append({"m": m, "label": lab, "cfg": cfg, "inputs": n_in, "input_bytes": b_in,
                             "by_class": cls,
                             "runner": sp.get("runner"), "out": output_digest(sp)})
        else:
            other[m] += 1
    return {"kernel": kern, "per_test": per_test, "other": dict(other)}


def duplicates(kern, first_party=True):
    """Labels whose library module is compiled more than once, with the reason."""
    by = collections.defaultdict(list)
    for k in kern:
        if k["kind"] != "lib":
            continue
        if first_party != k["label"].startswith("//"):
            continue
        by[k["label"]].append((short_config(k["cfg"]), k["variant"]))
    out = {}
    for lab, cv in by.items():
        if len(cv) < 2:
            continue
        cfgs, variants = {c for c, _v in cv}, {v for _c, v in cv}
        if len(cfgs) > 1 and len(variants) > 1:
            reason = "configuration and variant"
        elif len(cfgs) > 1:
            reason = "configuration"
        elif len(variants) > 1:
            reason = "variant"
        else:
            reason = "same configuration and variant"
        out[lab] = {"compiles": len(cv), "where": sorted(cv), "reason": reason}
    return out


def anatomy(scan_res):
    kern = scan_res["kernel"]
    counts = collections.Counter((k["m"], k["kind"], short_config(k["cfg"]), k["variant"],
                                  "first-party" if k["label"].startswith("//") else "external")
                                 for k in kern)
    libs = collections.defaultdict(set)
    for k in kern:
        if k["kind"] == "lib":
            libs[k["label"].startswith("//")].add(k["label"])
    dup_first = duplicates(kern, True)
    dup_ext = duplicates(kern, False)
    reasons = collections.Counter(d["reason"] for d in dup_first.values())
    reasons_ext = collections.Counter(d["reason"] for d in dup_ext.values())
    where = collections.Counter(tuple(d["where"]) for d in dup_first.values())
    # Per test target.
    tests = collections.defaultdict(dict)
    for k in kern:
        if k["kind"] in ("entry", "link") and k["label"].startswith("//"):
            tests[k["label"]][k["kind"]] = k
    for p in scan_res["per_test"]:
        if p["label"].startswith("//"):
            tests[p["label"]][p["m"]] = p
    test_rows = {}
    for lab, d in tests.items():
        if "TestRunner" not in d and "link" not in d:
            continue
        link = d.get("link") or {}
        lc = link.get("by_class") or {}
        rc = (d.get("TestRunner") or {}).get("by_class") or {}
        test_rows[lab] = {"config": short_config((link or d.get("TestRunner", {})).get("cfg", "?")),
                          "link_modules": (lc.get("module") or [0, 0])[0],
                          "link_module_bytes": (lc.get("module") or [0, 0])[1],
                          "link_sdk_files": (lc.get("sdk") or [0, 0])[0],
                          "link_sdk_bytes": (lc.get("sdk") or [0, 0])[1],
                          "runner_sdk_bytes": (rc.get("sdk") or [0, 0])[1],
                          "runner_module_bytes": (rc.get("module") or [0, 0])[1],
                          "entry_inputs": (d.get("entry") or {}).get("inputs"),
                          "link_inputs": link.get("inputs"), "link_input_bytes": link.get("input_bytes"),
                          "runner_inputs": (d.get("TestRunner") or {}).get("inputs"),
                          "assets": "FlutterAssets" in d, "library_tags": "FlutterExtractLibraryTags" in d}
    # Identical per-test outputs: could one action serve every test?
    identical = {}
    for m in ("FlutterExtractLibraryTags", "FlutterAssets"):
        outs = [p["out"] for p in scan_res["per_test"] if p["m"] == m]
        identical[m] = {"actions": len(outs), "distinct_outputs": len(set(outs))}
    ents = [k["out"] for k in kern if k["kind"] == "entry"]
    identical["entry_kmod"] = {"actions": len(ents), "distinct_outputs": len(set(ents))}

    def dist(vals):
        v = sorted(x for x in vals if x is not None)
        if not v:
            return None
        return {"n": len(v), "min": v[0], "median": v[len(v) // 2], "max": v[-1], "sum": sum(v)}
    by_cfg = collections.defaultdict(list)
    for r in test_rows.values():
        by_cfg[r["config"]].append(r)
    per_test_summary = {c: {"tests": len(rs), "link_inputs": dist(r["link_inputs"] for r in rs),
                            "link_input_bytes": dist(r["link_input_bytes"] for r in rs),
                            "entry_inputs": dist(r["entry_inputs"] for r in rs),
                            "link_modules": dist(r["link_modules"] for r in rs),
                            "link_module_bytes": dist(r["link_module_bytes"] for r in rs),
                            "link_sdk_files": dist(r["link_sdk_files"] for r in rs),
                            "link_sdk_bytes": dist(r["link_sdk_bytes"] for r in rs),
                            "runner_module_bytes": dist(r["runner_module_bytes"] for r in rs),
                            "runner_inputs": dist(r["runner_inputs"] for r in rs)}
                        for c, rs in by_cfg.items()}
    return {"kernel_counts": [{"mnemonic": a, "kind": b, "config": c, "variant": d, "origin": e, "n": n}
                              for (a, b, c, d, e), n in sorted(counts.items())],
            "libraries": {"first_party": len(libs[True]), "external": len(libs[False])},
            "duplicates": {"first_party": len(dup_first), "external": len(dup_ext),
                           "first_party_by_reason": dict(reasons), "external_by_reason": dict(reasons_ext),
                           "first_party_by_where": {" + ".join("%s/%s" % x for x in k): v
                                                    for k, v in where.most_common()},
                           "first_party_list": dup_first, "external_list": dup_ext},
            "tests": per_test_summary, "per_test_identical": identical,
            "test_rows": test_rows, "other_mnemonics": scan_res["other"]}


def app_overlap(test_scan, app_scan):
    """X-17: libraries the app build compiles that the test build compiled too."""
    def libs(s):
        d = collections.defaultdict(list)
        for k in s["kernel"]:
            if k["kind"] == "lib":
                d[k["label"]].append(k)
        return d
    t, a = libs(test_scan), libs(app_scan)
    both = sorted(set(t) & set(a))
    same_out = [lab for lab in both
                if {k["out"] for k in a[lab]} & {k["out"] for k in t[lab]} - {()}]
    return {"app_libraries": len(a), "test_libraries": len(t), "compiled_by_both": len(both),
            "first_party_by_both": len([x for x in both if x.startswith("//")]),
            "external_by_both": len([x for x in both if not x.startswith("//")]),
            "app_configs": sorted({short_config(k["cfg"]) + "/" + k["variant"]
                                   for ks in a.values() for k in ks}),
            "identical_outputs": len(same_out), "examples": both[:8]}


def markdown(rep, overlap=None):
    L = ["# Kernel anatomy of `bazel test //...` (counts only)", "",
         "`variant` is read from the output's base name: `flutter` for rules_flutter's `.flutter.*` "
         "outputs, `dart` otherwise. A link writes a plain `.dill`, so every link reads `dart`; its "
         "configuration says which test kind it is.", ""]
    L.append("| mnemonic | kind | configuration | variant | origin | spawns |")
    L.append("|---|---|---|---|---|---|")
    for r in rep["kernel_counts"]:
        L.append("| %(mnemonic)s | %(kind)s | %(config)s | %(variant)s | %(origin)s | %(n)d |" % r)
    d = rep["duplicates"]
    L += ["", "Library modules compiled more than once: %d first-party (of %d), %d external (of %d)." % (
        d["first_party"], rep["libraries"]["first_party"], d["external"], rep["libraries"]["external"]),
        "First-party by reason: %s; by where: %s." % (d["first_party_by_reason"], d["first_party_by_where"]),
        "External by reason: %s." % d["external_by_reason"], ""]
    L.append("| test config | tests | link inputs: modules (min/median/max) | module MiB (median/max) | "
             "SDK files / MiB per link (median) | runner inputs (median) |")
    L.append("|---|---|---|---|---|---|")
    mib = lambda v: (v or 0) / 2 ** 20  # noqa: E731
    for c, s in sorted(rep["tests"].items()):
        lm, lmb = s["link_modules"] or {}, s["link_module_bytes"] or {}
        sf, sb, ri = s["link_sdk_files"] or {}, s["link_sdk_bytes"] or {}, s["runner_inputs"] or {}
        L.append("| %s | %d | %s / %s / %s | %.1f / %.1f | %s / %.1f | %s |" % (
            c, s["tests"], lm.get("min"), lm.get("median"), lm.get("max"), mib(lmb.get("median")),
            mib(lmb.get("max")), sf.get("median"), mib(sb.get("median")), ri.get("median")))
    L += ["", "Per-test actions and their outputs: %s." % json.dumps(rep["per_test_identical"])]
    if overlap:
        L += ["", "App build (X-17): %s." % json.dumps(overlap)]
    return "\n".join(L) + "\n"


def main(argv=None):
    ap = argparse.ArgumentParser(prog="test_anatomy.py")
    ap.add_argument("exec_log")
    ap.add_argument("--app-log", default=None)
    ap.add_argument("--json", default=None)
    ap.add_argument("--md", default=None)
    a = ap.parse_args(argv)
    s = scan(a.exec_log)
    rep = anatomy(s)
    ov = app_overlap(s, scan(a.app_log)) if a.app_log else None
    if ov:
        rep["app_overlap"] = ov
    if a.json:
        with open(a.json, "w") as f:
            json.dump(rep, f, indent=1, sort_keys=True)
    text = markdown(rep, ov)
    if a.md:
        with open(a.md, "w") as f:
            f.write(text)
    print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())

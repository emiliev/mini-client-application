"""The edit matrix against two baselines (T-0094 step 1, question 2). Counts only.

  python3 -I tool/perf/edit_baselines.py QUERY_DIR RUN_DIR [RUN_DIR…] [--json OUT] [--md OUT]

QUERY_DIR holds blast_radius.py's query output plus `tests_build.txt`
(`query 'tests(//...)' --output=build`, for each test's `main`). For every edit of the corpus that a
run in RUN_DIR measured on B3:
 - measured: the test actions (TestRunner) and kernel actions (DartKernel, DartKernelLink) the edit's
   build executed (the runner's record of that variant);
 - floor (Bazel's): the tests whose dependency closure contains the edited file (`bazel query`);
   nothing below it can be achieved without changing the graph;
 - ideal: the tests that could observe the change. For a Dart file, the tests whose entry point
   reaches it through Dart imports, exports and parts (a body edit can only matter to them); for an
   edit that regenerates, the importers of the files the regeneration changed (a `.feature`'s suite
   imports its regenerated test); for a BUILD comment, none; for data, not analysed.
The gap measured − ideal is what dependency hygiene or the rules could still remove.
"""
import argparse
import collections
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import blast_radius as br  # noqa: E402
import edits as editsmod  # noqa: E402

REPO = editsmod.REPO
DIRECTIVE = re.compile(r"""^\s*(?:import|export|part)\s+['"]([^'"]+)['"]""", re.M)
# T-0098: DartOutlineStable is gone on rules_dart 1.x and kept for trees on the old rules; the tool builds
# (DartModuleCompiler*, DartPatchSnapshot, DartTestRunnerSnapshot, FlutterAssetsTool*) never re-run on an edit.
KERNEL = ("DartKernel", "DartKernelBig", "DartKernelLink", "DartOutlineStable")  # + v0.44.0's two


def packages(repo=REPO):
    """package name -> repo-relative directory, from every pubspec.yaml under the code trees."""
    out = {}
    for top in ("app", "feature", "utility", "third_party", "spike"):
        for dp, dns, fns in os.walk(os.path.join(repo, top)):
            dns[:] = [d for d in dns if not d.startswith((".", "build")) and d != "node_modules"]
            if "pubspec.yaml" in fns:
                with open(os.path.join(dp, "pubspec.yaml")) as f:
                    m = re.search(r"^name:\s*([A-Za-z0-9_]+)", f.read(), re.M)
                if m:
                    out[m.group(1)] = os.path.relpath(dp, repo)
    return out


def resolve(uri, from_file, pkgs):
    """A directive's URI -> repo-relative file, or None (dart:, external packages)."""
    if uri.startswith("dart:"):
        return None
    if uri.startswith("package:"):
        name, _, rest = uri[len("package:"):].partition("/")
        d = pkgs.get(name)
        return os.path.normpath(os.path.join(d, "lib", rest)) if d else None
    return os.path.normpath(os.path.join(os.path.dirname(from_file), uri))


class Imports:
    def __init__(self, repo=REPO, pkgs=None, read=None):
        self.repo = repo
        self.pkgs = pkgs if pkgs is not None else packages(repo)
        self.read = read or self._read
        self.edges = {}

    def _read(self, rel):
        try:
            with open(os.path.join(self.repo, rel), encoding="utf-8", errors="replace") as f:
                return f.read()
        except OSError:
            return None

    def deps(self, rel):
        if rel not in self.edges:
            text = self.read(rel)
            self.edges[rel] = [] if text is None else [
                r for r in (resolve(u, rel, self.pkgs) for u in DIRECTIVE.findall(text)) if r]
        return self.edges[rel]

    def closure(self, start):
        seen, stack = set(), [start]
        while stack:
            x = stack.pop()
            if x in seen:
                continue
            seen.add(x)
            stack.extend(self.deps(x))
        return seen


def test_mains(build_text):
    """test label -> its main file (repo-relative), from `query --output=build`."""
    out, pkg, name = {}, None, None
    for ln in build_text.splitlines():
        m = re.match(r"^# (.+)/BUILD(?:\.bazel)?:\d+", ln)
        if m:
            pkg, name = None, None
        m = re.match(r'^  name = "([^"]+)"', ln)
        if m:
            name = m.group(1)
        m = re.match(r'^  main = "//([^:]*):([^"]+)"', ln)
        if m and name:
            pkg = m.group(1)
            out["//%s:%s" % (pkg, name)] = os.path.join(pkg, m.group(2))
    return out


def label_of(rel, root=REPO):
    """A repo-relative file -> its source-file label (the package is the nearest BUILD dir in the
    tree at `root`)."""
    d = os.path.dirname(rel)
    while d and not (os.path.exists(os.path.join(root, d, "BUILD.bazel"))
                     or os.path.exists(os.path.join(root, d, "BUILD"))):
        d = os.path.dirname(d)
    return "//%s:%s" % (d, os.path.relpath(rel, d))


def baselines(edit, g, mains, imports, closures, changed=(), root=REPO):
    """floor and ideal for an edit; `changed` = the generated files its regeneration rewrote (the
    run's record), which are what the build sees. `root` is the tree the run measured (a moved
    file is at its old path in a tree from before the move)."""
    rel = edit.path_in(root)
    if rel.endswith("BUILD.bazel"):
        return {"floor": 0, "ideal": 0, "note": "a BUILD file is no input of an action"}
    files = [rel] + [c for c in changed if c != rel]
    labs = [label_of(f, root) for f in files]
    floor = g.tests_of([lab for lab in labs if lab in g.nodes])
    darts = [f for f in files if f.endswith(".dart")]
    if darts:
        # A .feature's regenerated `_test.dart` is imported by its suite main
        # (bdd_test_main.dart), so the importer rule covers it too.
        ideal = {t for t, c in closures.items() if set(darts) & c}
        note = "importers of the changed Dart files" + (" (regenerated)" if changed else "")
    else:
        return {"floor": len(floor), "ideal": None,
                "note": "data: the tests that list it; who reads it at run time is not analysed"}
    return {"floor": len(floor), "ideal": len(ideal & floor) if floor else len(ideal), "note": note}


def measured(run_dirs, side=None):
    """edit id -> {tests, kernel, spawns, run} from the first measured B3 variant of each edit.
    With `side` ("A" or "B"), from that side of a `run_matrix.py ab` run (cells `AB-B3-<edit>`)."""
    out = {}
    for rd in run_dirs:
        with open(os.path.join(rd, "results.jsonl")) as f:
            for ln in f:
                r = json.loads(ln)
                if side is None:
                    m = re.match(r"^B3-D-(E\d+)$", r.get("cell", ""))
                else:
                    m = re.match(r"^AB-B3-(E\d+)$", r.get("cell", ""))
                    if (r.get("ab") or {}).get("side") != side:
                        continue
                if not m or "stats" not in r or r.get("discarded") or m.group(1) in out:
                    continue
                ex = (r["stats"].get("exec_by_mnemonic") or {})
                out[m.group(1)] = {"changed": (r.get("regen") or {}).get("changed", []),
                    "tests": (ex.get("TestRunner") or {}).get("executed", 0),
                    "kernel": sum((ex.get(k) or {}).get("executed", 0) for k in KERNEL
                                  if k != "DartOutlineStable"),
                    "pairs": [tuple(x) for x in r["stats"].get("pairs_executed") or []],
                    "spawns": r["stats"].get("executed_spawns"), "run": os.path.basename(rd)}
    return out


def table(qdir, run_dirs, root=REPO, side=None):
    """`qdir` and `root` must both be of the measured tree: its `bazel query` output and a checkout
    of its commit (labels and imports are read there)."""
    def read(n):
        with open(os.path.join(qdir, n)) as f:
            return f.read()
    nodes, edges = br.parse_graph(read("graph.txt"))
    tests = [ln.strip() for ln in read("tests.txt").splitlines() if ln.startswith("//")]
    g = br.Graph(nodes, edges, tests)
    mains = test_mains(read("tests_build.txt"))
    imp = Imports(repo=root)
    closures = {t: imp.closure(m) for t, m in mains.items()}
    meas = measured(run_dirs, side)
    rows = []
    for eid, e in sorted(editsmod.EDITS.items()):
        if "B3" not in e.builds or eid not in meas:
            continue
        b = baselines(e, g, mains, imp, closures, meas[eid]["changed"], root=root)
        rel = e.path_in(root)
        mrow = dict(meas[eid])
        pairs = mrow.pop("pairs")
        # The outline cut-off: does a body edit stop at the library? Library compiles are
        # DartKernel spawns on non-test labels; entry compiles and links are per test.
        # DartKernelBig is the same compile for a 2,048+ source library (v0.44.0); the outline
        # copy (DartOutlineStable) is no compile and has its own column.
        comp = ("DartKernel", "DartKernelBig")
        mrow["kernel_libs"] = len({l for m, l in pairs if m in comp and l not in g.tests})
        mrow["kernel_entries"] = len({l for m, l in pairs if m in comp and l in g.tests})
        mrow["outline_copies"] = len({l for m, l in pairs if m == "DartOutlineStable"})
        mrow["links"] = len({l for m, l in pairs if m == "DartKernelLink"})
        # Soundness of tool/ci/affected_tests.sh: a re-run test outside the floor would be a test
        # the script misses.
        files = [rel] + list(meas[eid]["changed"])
        floor = g.tests_of([lab for lab in (label_of(f, root) for f in files) if lab in g.nodes])
        if rel.endswith("BUILD.bazel"):
            floor = {t for t in g.tests if br.pkg_of(t) == os.path.dirname(rel)}
        mrow["outside_floor"] = sorted({l for m, l in pairs if m == "TestRunner"} - floor)
        rows.append(dict({"edit": eid, "what": e.desc, "file": rel}, **b, **mrow))
    return {"rows": rows, "mains": len(mains)}


def markdown(rep):
    L = ["# Edit matrix on B3 (`test //...`), counts only", "",
         "| edit | what | test actions re-run | floor (depend on the file) | ideal (could observe) | "
         "library compiles | test entry compiles | links | spawns | re-runs outside the floor |",
         "|---|---|---|---|---|---|---|---|---|---|"]
    for r in rep["rows"]:
        L.append("| %s | %s | %d | %d | %s | %d | %d | %d | %s | %d |" % (
            r["edit"], r["what"], r["tests"], r["floor"], "n/a" if r["ideal"] is None else r["ideal"],
            r["kernel_libs"], r["kernel_entries"], r["links"], r["spawns"], len(r["outside_floor"])))
    L += ["", "Ideal: %s." % "; ".join(sorted({"%s: %s" % (r["edit"], r["note"]) for r in rep["rows"]}))]
    return "\n".join(L) + "\n"


def main(argv=None):
    ap = argparse.ArgumentParser(prog="edit_baselines.py")
    ap.add_argument("qdir")
    ap.add_argument("runs", nargs="+")
    ap.add_argument("--json", default=None)
    ap.add_argument("--md", default=None)
    ap.add_argument("--tree-root", default=REPO,
                    help="a checkout of the measured commit (default: this checkout)")
    ap.add_argument("--side", choices=("A", "B"), default=None,
                    help="read side A or B of a run_matrix.py ab run")
    a = ap.parse_args(argv)
    rep = table(a.qdir, a.runs, root=os.path.abspath(a.tree_root), side=a.side)
    if a.json:
        with open(a.json, "w") as f:
            json.dump(rep, f, indent=1)
    text = markdown(rep)
    if a.md:
        with open(a.md, "w") as f:
            f.write(text)
    print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())

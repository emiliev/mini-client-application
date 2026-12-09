"""Blast radius of every package and of chosen files: which test targets re-run when it changes
(T-0094 step 1, question 2). Reads `bazel query` output, so no build and no timing.

  python3 -I tool/perf/blast_radius.py query --output-base /tmp/mc-ob-T-0094-x --out DIR
      runs the three queries below in this checkout (tool/bazelw) and writes their text to DIR
  python3 -I tool/perf/blast_radius.py report DIR [--json OUT] [--md OUT]

Inputs (in DIR):
  graph.txt   `query 'deps(//...)' --noimplicit_deps --output=graph --nograph:factored`
  tests.txt   `query 'tests(//...)'`
  kinds.txt   `query 'kind(rule, //...)' --output=label_kind`

For each Bazel package that holds a library rule: the test targets in the reverse closure of its
targets and files (Bazel's floor for "what re-runs when something here changes"), split into
direct (a test with an edge into the package, the package's own tests included) and transitive;
and the edges that carry the most: for each dependent package one hop up, how many of the tests
it brings in. For chosen files: the same count at file level.
"""
import argparse
import collections
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
EDGE = re.compile(r'^\s*"([^"]+)"\s*->\s*"([^"]+)"')
NODE = re.compile(r'^\s*"([^"]+)"\s*$')
LIB_KINDS = ("flutter_library", "dart_library")


def pkg_of(label):
    """//a/b:c -> a/b (source files are labels too: //a/b:lib/x.dart -> a/b)."""
    return label[2:].split(":", 1)[0] if label.startswith("//") else None


def parse_graph(text):
    """(nodes, edges) over first-party labels only: edges are (from, to) = from depends on to."""
    nodes, edges = set(), []
    for ln in text.splitlines():
        m = EDGE.match(ln)
        if m:
            a, b = m.groups()
            if a.startswith("//") and b.startswith("//"):
                edges.append((a, b))
                nodes.update((a, b))
            continue
        m = NODE.match(ln)
        if m and m.group(1).startswith("//"):
            nodes.add(m.group(1))
    return nodes, edges


def parse_kinds(text):
    kinds = {}
    for ln in text.splitlines():
        parts = ln.split()
        if len(parts) >= 3 and parts[1] == "rule":
            kinds[parts[2]] = parts[0]
    return kinds


class Graph:
    def __init__(self, nodes, edges, tests):
        self.nodes = set(nodes)
        self.rev = collections.defaultdict(set)
        self.fwd = collections.defaultdict(set)
        for a, b in edges:
            self.rev[b].add(a)
            self.fwd[a].add(b)
        self.tests = set(tests)
        self._memo = {}

    def rclosure(self, start):
        """Every label that depends on any of `start` (transitively), `start` included."""
        seen, stack = set(start), list(start)
        while stack:
            x = stack.pop()
            for y in self.rev.get(x, ()):
                if y not in seen:
                    seen.add(y)
                    stack.append(y)
        return seen

    def tests_of(self, start):
        return self.rclosure(start) & self.tests


def package_rows(g, kinds):
    """One row per package with a library rule."""
    by_pkg = collections.defaultdict(set)
    for n in g.nodes:
        p = pkg_of(n)
        if p is not None:
            by_pkg[p].add(n)
    lib_pkgs = sorted({pkg_of(l) for l, k in kinds.items() if k in LIB_KINDS})
    rows = []
    for p in lib_pkgs:
        members = by_pkg.get(p, set())
        affected = g.tests_of(members)
        direct = {t for t in affected if pkg_of(t) == p or (g.fwd.get(t, set()) & members)}
        # Edges that carry the most: dependent packages one hop up, and the tests each brings in.
        up = collections.defaultdict(set)
        for m in members:
            for d in g.rev.get(m, ()):
                dp = pkg_of(d)
                if dp and dp != p:
                    up[dp].add(d)
        carriers = sorted(((len(g.tests_of(ds) - {t for t in affected if pkg_of(t) == p}), dp)
                           for dp, ds in up.items()), reverse=True)[:5]
        rows.append({"package": p, "tests": len(affected), "direct": len(direct),
                     "transitive": len(affected) - len(direct),
                     "own_tests": len({t for t in affected if pkg_of(t) == p}),
                     "dependent_packages": len(up), "top_carriers": [[dp, n] for n, dp in carriers]})
    rows.sort(key=lambda r: (-r["tests"], r["package"]))
    return rows


FILE_PATTERNS = [
    ("test utility", re.compile(r"^//utility/mc_test_utils:lib/")),
    ("test step", re.compile(r"^//utility/mc_test_steps:lib/")),
    ("fixture data", re.compile(r"^//utility/mc_fixtures_[a-z_]+:(fixtures|assets|lib)/")),
    ("barrel", re.compile(r"^//(utility|feature/[a-z_]+)/([a-z_]+):lib/\2\.dart$")),
    ("pubspec.yaml", re.compile(r":pubspec\.yaml$")),
    ("BUILD file", re.compile(r":BUILD(\.bazel)?$")),
    ("wiring", re.compile(r"^//app/wiring/[a-z_]+:lib/")),
    ("app test", re.compile(r"^//app/mini_client:test/")),
]


def file_rows(g, limit_per_class=12):
    """For source files of the classes above: tests in their reverse closure (the worst first)."""
    out = {}
    for name, rx in FILE_PATTERNS:
        files = [n for n in g.nodes if rx.search(n) and n not in g.tests]
        rows = sorted(((len(g.tests_of([f])), f) for f in files), reverse=True)
        out[name] = {"files": len(files),
                     "max": rows[0][0] if rows else 0,
                     "median": rows[len(rows) // 2][0] if rows else 0,
                     "worst": [[f, n] for n, f in rows[:limit_per_class]]}
    return out


def data_edges(g, kinds):
    """Tests that list source files of another package directly (srcs or data), by package: the
    edges that carry source lists (architecture_test) and pubspecs into tests."""
    c = collections.Counter()
    for t in g.tests:
        for d in g.fwd.get(t, ()):
            if d not in kinds and pkg_of(d) != pkg_of(t):
                c[pkg_of(d)] += 1
    return c.most_common(15)


def report(qdir):
    def read(name):
        with open(os.path.join(qdir, name)) as f:
            return f.read()
    nodes, edges = parse_graph(read("graph.txt"))
    tests = [ln.strip() for ln in read("tests.txt").splitlines() if ln.startswith("//")]
    kinds = parse_kinds(read("kinds.txt"))
    g = Graph(nodes, edges, tests)
    rows = package_rows(g, kinds)
    n = len(rows)
    tot = len(g.tests)
    hist = collections.Counter()
    for r in rows:
        share = r["tests"] / tot if tot else 0
        hist["<=1%" if share <= .01 else "<=5%" if share <= .05 else "<=20%" if share <= .2
             else "<=50%" if share <= .5 else ">50%"] += 1
    return {"tests": tot, "packages": n, "histogram": dict(hist),
            "median_tests": sorted(r["tests"] for r in rows)[n // 2] if rows else 0,
            "rows": rows, "files": file_rows(g), "cross_package_file_deps": data_edges(g, kinds)}


def markdown(rep, top=25):
    L = ["# Blast radius of every package (`bazel query`, counts only)", "",
         "%d test targets; %d packages with a library rule; median package reaches %d tests." % (
             rep["tests"], rep["packages"], rep["median_tests"]),
         "Share of all tests a change in the package re-runs: %s." % json.dumps(rep["histogram"]), "",
         "| package | tests | direct | transitive | own | dependent packages | top carriers (tests) |",
         "|---|---|---|---|---|---|---|"]
    for r in rep["rows"]:
        L.append("| %s | %d | %d | %d | %d | %d | %s |" % (
            r["package"], r["tests"], r["direct"], r["transitive"], r["own_tests"],
            r["dependent_packages"], ", ".join("%s (%d)" % (p, n) for p, n in r["top_carriers"][:3])))
    L += ["", "## Files", "", "| class | files | worst | median | the worst files |", "|---|---|---|---|---|"]
    for name, f in rep["files"].items():
        L.append("| %s | %d | %d | %d | %s |" % (name, f["files"], f["max"], f["median"],
                                                  ", ".join("`%s` (%d)" % (x, n) for x, n in f["worst"][:4])))
    L += ["", "Tests that list another package's files directly, by package: %s" %
          ", ".join("%s (%d)" % (p, n) for p, n in rep["cross_package_file_deps"])]
    return "\n".join(L) + "\n"


QUERIES = {
    "graph.txt": ["deps(//...)", "--noimplicit_deps", "--output=graph", "--nograph:factored"],
    "tests.txt": ["tests(//...)"],
    "kinds.txt": ["kind(rule, //...)", "--output=label_kind"],
}


def run_queries(output_base, out_dir, repo=REPO):
    os.makedirs(out_dir, exist_ok=True)
    bazelw = os.path.join(repo, "tool", "bazelw")
    try:
        for name, args in QUERIES.items():
            with open(os.path.join(out_dir, name), "w") as f:
                p = subprocess.run([bazelw, "--output_base=" + output_base, "query",
                                    "--lockfile_mode=error"] + args, cwd=repo, stdout=f,
                                   stderr=subprocess.PIPE, text=True)
            if p.returncode:
                raise RuntimeError("query %s failed: %s" % (args[0], p.stderr[-600:]))
    finally:
        subprocess.run([bazelw, "--output_base=" + output_base, "shutdown"], cwd=repo,
                       capture_output=True)


def main(argv=None):
    ap = argparse.ArgumentParser(prog="blast_radius.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    q = sub.add_parser("query")
    q.add_argument("--output-base", required=True)
    q.add_argument("--out", required=True)
    r = sub.add_parser("report")
    r.add_argument("dir")
    r.add_argument("--json", default=None)
    r.add_argument("--md", default=None)
    a = ap.parse_args(argv)
    if a.cmd == "query":
        run_queries(a.output_base, a.out)
        return 0
    rep = report(a.dir)
    if a.json:
        with open(a.json, "w") as f:
            json.dump(rep, f, indent=1, sort_keys=True)
    text = markdown(rep)
    if a.md:
        with open(a.md, "w") as f:
            f.write(text)
    print(text[:6000])
    return 0


if __name__ == "__main__":
    sys.exit(main())

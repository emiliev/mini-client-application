"""The tests an edit can affect: the test targets in the reverse closure of the changed files
(T-0094, AC6). The logic behind tool/ci/affected_tests.sh.

  python3 -I tool/perf/affected.py [--base REF] [--files F…] [--output-base OB] [--explain]

Changed files come from `git diff --name-only BASE...HEAD` (plus the working tree's changes), or
from --files. Each maps to its source-file label (the nearest directory with a BUILD file). Then
one `bazel query` gives `tests(rdeps(//..., set(labels)))` (minus `manual` tests, which `//...` skips);
`--kind all` gives every rule target of the closure (the lint gate), `--kind app` what of the change lies in the
closure of the simulator app target (empty: the app build can be skipped).

Falls back to every test (`//...`) when a change can alter the build graph itself, or when a file
cannot be placed:
 - MODULE.bazel, MODULE.bazel.lock, .bazelrc, .bazelversion, WORKSPACE files, pubspec.lock;
 - any *.bzl, and anything under tool/bazel/ or third_party/rules_patches/;
 - the CI mechanism itself (CI_MECHANISM_*): tool/bazelw, tool/ci/, tool/checks/, .github/, the selector;
 - a file outside every Bazel package.
A changed BUILD file, a deleted file (or the old side of a rename), or a file that no target declares (new,
or not in any glob), maps
to every target of its package (`//pkg:all`), so the tests of anything defined or changed there
are included. The result is Bazel's floor, never less: the tests a warm `bazel test //...` could
re-run after the same change.
"""
import argparse
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
GRAPH_FILES = ("MODULE.bazel", "MODULE.bazel.lock", ".bazelrc", ".bazelversion", "WORKSPACE",
               "WORKSPACE.bazel", "pubspec.lock", "BUILD.bazel", "BUILD")
GRAPH_PREFIXES = ("tool/bazel/", "third_party/rules_patches/")
# T-0081 (code review): files that belong to no test's closure but decide what CI runs and how (the Bazel
# wrapper, the gates and their scripts, the selector itself, the workflow). A branch that changes one of them
# must run everything, or it would be judged by the very mechanism it changed. One place, one unit test per path
# (tool/perf/tests/test_t0081_ac5.py).
CI_MECHANISM_FILES = ("tool/bazelw", "tool/rules_fork.sh", "tool/perf/affected.py")
CI_MECHANISM_PREFIXES = (".github/", "tool/ci/", "tool/checks/")
APP_TARGET = "//app/mini_client:mini_client_ios"
MANUAL = "attr(tags, '\\bmanual\\b', //...)"
# kind -> the query over the reverse closure `{rd}`; `manual` targets are left out because `//...` skips them.
KINDS = {
    "tests": "tests({rd}) except " + MANUAL,
    "all": "kind('.* rule', {rd}) except " + MANUAL,
    "app": "{rd}",
}
IGNORED_PREFIXES = ("documents/",)


class Everything(Exception):
    """A change that can affect any test."""


def package_of(rel, exists=None):
    """The nearest directory (repo-relative) holding a BUILD file, or None."""
    exists = exists or (lambda p: os.path.exists(os.path.join(REPO, p)))
    d = os.path.dirname(rel)
    while True:
        if exists(os.path.join(d, "BUILD.bazel")) or exists(os.path.join(d, "BUILD")):
            return d
        if not d:
            return None
        d = os.path.dirname(d)


def classify(files, exists=None, present=None):
    """(labels, package patterns, reasons) for the changed files; raises Everything.
    `present(rel)` says whether a changed path is still in the tree; a path that is gone (deleted or the
    old side of a rename) maps to its package's targets, never to its own label: a BUILD file that still
    lists it leaves the label dangling, and a query from a dangling label reaches (almost) nothing."""
    labels, pkgs, notes = set(), set(), []
    for rel in sorted(set(files)):
        if rel.startswith(IGNORED_PREFIXES):
            notes.append("%s: not a build input (ignored)" % rel)
            continue
        base = os.path.basename(rel)
        if (rel in GRAPH_FILES and "/" not in rel) or rel.endswith(".bzl") or \
                rel.startswith(GRAPH_PREFIXES) or rel in CI_MECHANISM_FILES or \
                rel.startswith(CI_MECHANISM_PREFIXES):
            raise Everything("%s can change the build graph" % rel)
        pkg = package_of(rel, exists)
        if pkg is None:
            raise Everything("%s is outside every Bazel package" % rel)
        if base in ("BUILD.bazel", "BUILD") or (present is not None and not present(rel)):
            pkgs.add("//%s:all" % pkg)
            notes.append("%s: its package's targets" % rel)
            continue
        labels.add("//%s:%s" % (pkg, os.path.relpath(rel, pkg) if pkg else rel))
    return labels, pkgs, notes


def changed_files(base, repo=REPO, run=subprocess.run):
    """Every path changed since `base`, the working tree included. `--no-renames`: a file moved
    from package A to package B is listed under both, so A's tests are never left out."""
    out = set()
    for args in (["diff", "--name-only", "--no-renames", "%s...HEAD" % base],
                 ["diff", "--name-only", "--no-renames", "HEAD"],
                 ["ls-files", "--others", "--exclude-standard"]):
        r = run(["git"] + args, cwd=repo, capture_output=True, text=True)
        if r.returncode:
            raise RuntimeError("git %s failed: %s" % (" ".join(args), r.stderr.strip()))
        out.update(ln for ln in r.stdout.splitlines() if ln.strip())
    return sorted(out)


def query_tests(labels, pkgs, run_query, kind="tests"):
    """KINDS[kind] over rdeps(//..., set(…)) (for `app`: rdeps of the app target), with a retry per label
    for labels no target declares (their package's targets stand in)."""
    if not labels and not pkgs:
        return []
    known, unknown = set(labels), set()
    while True:
        universe = APP_TARGET if kind == "app" else "//..."
        rd = "rdeps(%s, set(%s))" % (universe, " ".join(sorted(known | pkgs)))
        expr = KINDS[kind].format(rd=rd)
        r = run_query(expr)
        if r.returncode == 0:
            return sorted(ln for ln in r.stdout.splitlines() if ln.startswith("//"))
        missing = [l for l in known if "'%s'" % l in r.stderr]
        if not missing:
            raise RuntimeError("query failed: %s" % r.stderr[-600:])
        for l in missing:
            known.discard(l)
            unknown.add(l)
            pkgs.add(l.split(":", 1)[0] + ":all")


def main(argv=None):
    ap = argparse.ArgumentParser(prog="affected.py")
    ap.add_argument("--base", default="origin/main")
    ap.add_argument("--files", nargs="*", default=None, help="the changed files (else from git)")
    ap.add_argument("--output-base", default=None)
    ap.add_argument("--kind", choices=sorted(KINDS), default="tests",
                    help="tests: the tests; all: every rule target (lint); app: what of the changed files "
                         "is in the closure of %s (empty: nothing to build)" % APP_TARGET)
    ap.add_argument("--bazel-startup", action="append", default=[],
                    help="one Bazel startup option, repeatable (the same server as the caller's)")
    ap.add_argument("--query-arg", action="append", default=[],
                    help="one extra `bazel query` option, repeatable (e.g. the repository cache)")
    ap.add_argument("--explain", action="store_true", help="say why, on stderr")
    a = ap.parse_args(argv)
    files = a.files if a.files is not None else changed_files(a.base)
    bazelw = [os.path.join(REPO, "tool", "bazelw")] + (
        ["--output_base=" + a.output_base] if a.output_base else []) + a.bazel_startup

    def run_query(expr):
        return subprocess.run(bazelw + ["query", "--lockfile_mode=error"] + a.query_arg + [expr], cwd=REPO,
                              capture_output=True, text=True)
    try:
        labels, pkgs, notes = classify(files, present=lambda rel: os.path.exists(os.path.join(REPO, rel)))
    except Everything as e:
        if a.explain:
            print("affected: every test: %s" % e, file=sys.stderr)
        print("//...")
        return 0
    if a.explain:
        for n in notes:
            print("affected: %s" % n, file=sys.stderr)
        print("affected: %d changed file(s), %d label(s)" % (len(files), len(labels)), file=sys.stderr)
    tests = query_tests(labels, pkgs, run_query, a.kind)
    print("\n".join(tests))
    if a.explain:
        print("affected: %d %s target(s)" % (len(tests), a.kind), file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""The tests an edit can affect: the test targets in the reverse closure of the changed files
(T-0094, AC6). The logic behind tool/ci/affected_tests.sh.

  python3 -I tool/perf/affected.py [--base REF] [--files F…] [--output-base OB] [--explain]

Changed files come from `git diff --name-only BASE...HEAD` (plus the working tree's changes), or
from --files. Each maps to its source-file label (the nearest directory with a BUILD file). Then
one `bazel query` gives `tests(rdeps(//..., set(labels)))`.

Falls back to every test (`//...`) when a change can alter the build graph itself, or when a file
cannot be placed:
 - MODULE.bazel, MODULE.bazel.lock, .bazelrc, .bazelversion, WORKSPACE files, pubspec.lock;
 - any *.bzl, and anything under tool/bazel/ or third_party/rules_patches/;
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
                rel.startswith(GRAPH_PREFIXES):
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


def query_tests(labels, pkgs, run_query):
    """tests(rdeps(//..., set(…))) with a retry per label for labels no target declares (their
    package's targets stand in)."""
    if not labels and not pkgs:
        return []
    known, unknown = set(labels), set()
    while True:
        expr = "tests(rdeps(//..., set(%s)))" % " ".join(sorted(known | pkgs))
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
    ap.add_argument("--explain", action="store_true", help="say why, on stderr")
    a = ap.parse_args(argv)
    files = a.files if a.files is not None else changed_files(a.base)
    bazelw = [os.path.join(REPO, "tool", "bazelw")] + (
        ["--output_base=" + a.output_base] if a.output_base else [])

    def run_query(expr):
        return subprocess.run(bazelw + ["query", "--lockfile_mode=error", expr], cwd=REPO,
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
    tests = query_tests(labels, pkgs, run_query)
    print("\n".join(tests))
    if a.explain:
        print("affected: %d test target(s)" % len(tests), file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Correctness checks for a staging change (T-0084, plan 04 KD-1, O4).

Python 3.9 stdlib; run as `python3 -I`. Two subcommands:

    staging_ab.py manifest <output_base> > m.json
        path -> SHA-256 of every first-party regular file under
        bazel-out/*/bin/{app,feature,utility}, like run_matrix's O4 manifest,
        except the staged analysis projects (see STAGING_EXCLUDES). Exits 1
        when the output base holds no such file (nothing to compare).

    staging_ab.py o4 <m1.json> <m2.json>
        oracles.o4 over two manifests (identical bytes and identical file sets);
        exits 1 unless identical, and when nothing was compared.

    staging_ab.py diagnostics <log> [<checkout root>...] > d.txt
        The diagnostics of a `bazel build --keep_going` log, normalised so two
        output bases (and two staging layouts) compare equal when the
        analyzer, formatter and import check said the same thing: output-base
        paths, sandbox paths and staged-project prefixes are rewritten, progress
        lines and timings are dropped, and the lines are sorted.

The staged projects are excluded from the manifest because they are the
layout the change is about, not outputs: an action reads them, nothing ships
or caches them as a result. What the analyzer and formatter concluded from
them is in the stamps and fix outputs (`.analyzed`, `.formatted`, `.fixes/`,
`.fix_manifest.json`), which stay in the manifest.
"""

import hashlib
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import oracles  # noqa: E402

# Excluded, each with its reason:
STAGING_EXCLUDES = (
    # Staged-project trees and their manifests: action inputs, the layout under test.
    re.compile(r"\.dart_analyze(\.[^/]+)?\.(proj|extpkgs)/"),
    re.compile(r"\.dart_analyze_pkg/"),
    # `dart fix`'s writable copy of its staged project (declared so the fixer
    # writes nowhere else): the same layout again. Its results are `.fixes/`
    # and `.fix_manifest.json`, which stay.
    re.compile(r"\.dart_analyze(\.[^/]+)?\.scratch/"),
    # Maps runfiles to absolute output-base paths by design (as run_matrix's O4).
    re.compile(r"\.runfiles_manifest$"),
    # Written only by a spawn that runs locally: a disk-cache hit restores the
    # action's outputs but not its params file or its unused-inputs list, so
    # their presence says which side hit the cache, not what the action produced.
    re.compile(r"-\d+\.params$"),
    re.compile(r"\.unused_inputs$"),
)


def excluded(rel):
    return any(p.search(rel) for p in STAGING_EXCLUDES)


class EmptyTreeError(Exception):
    """The output base holds no first-party outputs: there is nothing to compare."""


def manifest(output_base, subdirs=("app", "feature", "utility")):
    """path -> SHA-256 of the first-party outputs; raises EmptyTreeError if there are none."""
    execroot = os.path.join(output_base, "execroot", "_main", "bazel-out")
    out = {}
    if not os.path.isdir(execroot):
        raise EmptyTreeError("no bazel-out under %s" % output_base)
    for cfg in sorted(os.listdir(execroot)):
        for sub in subdirs:
            base = os.path.join(execroot, cfg, "bin", sub)
            for dp, dns, fns in os.walk(base):
                dns[:] = [x for x in dns if not x.endswith(".runfiles")]
                for fn in fns:
                    p = os.path.join(dp, fn)
                    rel = os.path.relpath(p, execroot)
                    if excluded(rel) or os.path.islink(p) or not os.path.isfile(p):
                        continue
                    h = hashlib.sha256()
                    with open(p, "rb") as f:
                        for b in iter(lambda: f.read(1 << 20), b""):
                            h.update(b)
                    out[rel] = h.hexdigest()
    if not out:
        raise EmptyTreeError("no first-party outputs under %s (%s)" % (execroot, ", ".join(subdirs)))
    return out


def compare(m1, m2):
    """oracles.o4, which in addition fails when nothing was compared."""
    res = oracles.o4(m1, m2)
    if res["compared"] == 0:
        res["identical"] = False
        res["error"] = "nothing compared"
    return res


_DROP = re.compile(
    r"^(INFO:|Loading:|Analyzing:|Computing main repo mapping|\[\d[\d,]* / \d[\d,]*\]|"
    r"Target //|  bazel-bin/|Use --sandbox_debug|Starting local Bazel server|"
    r"Extracting Bazel installation|WARNING: Build options|ERROR: Build did NOT complete)"
)
_REWRITES = (
    # Output base and exec root prefixes (a sandbox path ends in the same
    # `/execroot/_main/`, so this one rule covers both).
    (re.compile(r"/[^\s:'\"]*?/execroot/_main/"), "<execroot>/"),
    # The configuration hash in bazel-out paths.
    (re.compile(r"bazel-out/[^/\s]+/bin/"), "bazel-out/<cfg>/bin/"),
    # A staged project file is the workspace file it stages.
    (re.compile(r"bazel-out/<cfg>/bin/\S*?\.dart_analyze(\.[^/\s]+)?\.proj/src/"), ""),
    # A staged external package file is that package's file: the package
    # name stays, only the staging directory (per target or shared) goes.
    (re.compile(r"\S*?\.dart_analyze(\.[^/\s]+)?\.extpkgs/([^/\s]+)/"), r"<pkg:\2>/"),
    (re.compile(r"\S*?\.dart_analyze_pkg/([^/\s]+)/"), r"<pkg:\1>/"),
    # The aspect list (the change adds a required aspect).
    (re.compile(r"\(from aspects \[[^\]]*\]"), "(from aspects [<aspects>]"),
    # The formatter's own timing line, and nothing else: a number in a
    # diagnostic is part of what is compared.
    (re.compile(r"^(Formatted \d+ files? \(\d+ changed\) in )\d+(\.\d+)?( seconds\.)$"), r"\1<t>\3"),
)


def diagnostics(lines, workspaces=()):
    """Normalised, sorted diagnostic lines; `workspaces` are checkout roots to strip."""
    out = []
    for raw in lines:
        line = raw.rstrip("\n")
        if not line.strip() or _DROP.match(line):
            continue
        for ws in workspaces:
            line = line.replace(ws.rstrip("/") + "/", "<ws>/")
        for pat, rep in _REWRITES:
            line = pat.sub(rep, line)
        out.append(line)
    return sorted(out)


def main(argv=None):
    argv = list(sys.argv[1:] if argv is None else argv)
    if not argv:
        sys.stderr.write(__doc__)
        return 2
    cmd, rest = argv[0], argv[1:]
    if cmd == "manifest" and len(rest) == 1:
        try:
            m = manifest(rest[0])
        except EmptyTreeError as e:
            sys.stderr.write("staging_ab: %s\n" % e)
            return 1
        json.dump(m, sys.stdout, indent=0, sort_keys=True)
        sys.stdout.write("\n")
        return 0
    if cmd == "o4" and len(rest) == 2:
        with open(rest[0]) as f:
            m1 = json.load(f)
        with open(rest[1]) as f:
            m2 = json.load(f)
        res = compare(m1, m2)
        json.dump(res, sys.stdout, indent=1)
        sys.stdout.write("\n")
        return 0 if res["identical"] else 1
    if cmd == "diagnostics" and len(rest) >= 1:
        with open(rest[0], encoding="utf-8", errors="replace") as f:
            for line in diagnostics(f, rest[1:]):
                sys.stdout.write(line + "\n")
        return 0
    sys.stderr.write(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main())

"""T-0097: every tracked .dart file is analysed by Bazel, or allow-listed with a reason.

    python3 -I dart_files_in_targets.py ALLOWLIST TRACKED ANALYSED [VIA_TEST [RULES ROOT]]

TRACKED: `git ls-files '*.dart'`, one path per line. ANALYSED: the labels of the files the analysis aspect
checks (`bazel query` of `srcs` and `main` of every target `//...` reaches, plus those `dart_analysis_test`
names, less `no-dart-analyze`), one label per line (`//pkg:path` or `//:path`). ALLOWLIST: lines
`<glob>  <reason>` (`#` comments, blank lines ignored; `**` spans directories, `*` stays inside one).
Prints one line per problem, then a summary, and exits 1 if there is any:
  UNLISTED <path>             a tracked .dart file that is neither analysed nor allow-listed
  NOREASON <glob>             an allow-list entry without a reason
  STALE <glob>                an entry that matches no tracked .dart file
  ANALYSED <glob> <path>      an entry that matches a file Bazel analyses (the entry hides nothing: drop it
                              or narrow it)
  CROSSPART <library> <part>  (with RULES ROOT) a `part` listed by other targets than its library

With RULES (`bazel query --output=build` of the rules) and the tree's ROOT after VIA_TEST,
it also checks that every `part '...';` of a tracked library is listed by exactly the targets that list the
library (T-0097 step 3). `//dart:analyzer_split_summaries` (rules_dart >= 0.45.0, experimental) summarizes a
target that adds libraries to a package split across targets; a part listed in another target than its
library looks the same in Starlark and would be in neither summary, so a dependent that uses what the
part declares would get an error the stock analyzer does not give (upstream kept the flag opt-in for that).
VIA_TEST (optional): the labels of the files only a `dart_analysis_test` reaches (its targets are `manual`).
Which command checks a file (printed per file as `COVERED <path> <how>`, information, not a problem):
  - a source of a target `//...` reaches: `build --config=lint` (gate 3), `build --config=analyze`
    (tool/analyze.sh), and nothing in `bazel test` (the test gate runs no analysis, T-0094);
  - a source of a `manual` target a `dart_analysis_test` names: `build --config=lint` and `bazel test` (both
    build the test's runfiles, which carry the checks), and tool/analyze.sh, which names the manual target
    (`--config=analyze` builds no runfiles).
"""
import os
import re
import sys


def glob_re(pattern):
    """A path glob as a regex: `**/` any number of directories, `**` anything, `*` and `?` one segment."""
    out, i = "", 0
    while i < len(pattern):
        if pattern.startswith("**/", i):
            out += "(?:.*/)?"
            i += 3
        elif pattern.startswith("**", i):
            out += ".*"
            i += 2
        elif pattern[i] == "*":
            out += "[^/]*"
            i += 1
        elif pattern[i] == "?":
            out += "[^/]"
            i += 1
        else:
            out += re.escape(pattern[i])
            i += 1
    return re.compile(out + r"\Z")


def parse_allowlist(text):
    """[(glob, reason)] from the allow-list text."""
    out = []
    for ln in text.splitlines():
        ln = ln.strip()
        if not ln or ln.startswith("#"):
            continue
        parts = ln.split(None, 1)
        out.append((parts[0], parts[1].strip() if len(parts) > 1 else ""))
    return out


def label_path(label):
    """`//pkg:path/to/f.dart` -> `pkg/path/to/f.dart`; `//:f.dart` -> `f.dart`; None if not first-party."""
    if not label.startswith("//"):
        return None
    pkg, _, name = label[2:].partition(":")
    return (pkg + "/" + name) if pkg else name


def verdict(allow, tracked, analysed):
    """(problems, summary) for the allow-list entries, the tracked paths and the analysed paths."""
    tracked = sorted({p for p in tracked if p.endswith(".dart")})
    analysed = set(analysed)
    compiled = [(g, r, glob_re(g)) for g, r in allow]
    problems = []
    for g, r, _rx in compiled:
        if not r:
            problems.append("NOREASON %s" % g)
    hits = {g: 0 for g, _r, _rx in compiled}
    unlisted = allowed = 0
    for p in tracked:
        matched = [g for g, _r, rx in compiled if rx.match(p)]
        for g in matched:
            hits[g] += 1
        if p in analysed:
            for g in matched:
                problems.append("ANALYSED %s %s" % (g, p))
        elif matched:
            allowed += 1
        else:
            unlisted += 1
            problems.append("UNLISTED %s" % p)
    for g, n in hits.items():
        if n == 0:
            problems.append("STALE %s" % g)
    covered = sum(1 for p in tracked if p in analysed)
    summary = "%d tracked .dart files: %d analysed by Bazel, %d allow-listed, %d unlisted; %d problem(s)" % (
        len(tracked), covered, allowed, unlisted, len(problems))
    return problems, summary


_RULE = re.compile(r"^[a-z_]+\(\s*$")
_NAME = re.compile(r'^\s*name = "([^"]+)",?\s*$')
_LABEL = re.compile(r'"(//[^":]*:[^"]+\.dart)"')
_PKG = re.compile(r"^# (.+?)/BUILD(?:\.bazel)?:\d+:\d+")  # the rule's BUILD file (its package)


def file_targets(build_text):
    """{workspace path of a .dart file: {<BUILD dir>:<rule name>}} from `query --output=build`: every .dart label a rule
    names in `srcs` or `main` (data lists hold no .dart that the analysis reads)."""
    out, pkg, name, attr = {}, None, None, None
    for ln in build_text.splitlines():
        m = _PKG.match(ln)
        if m:
            pkg, name, attr = m.group(1), None, None
            continue
        m = _NAME.match(ln)
        if m:
            name = m.group(1)
            continue
        st = ln.strip()
        if "=" in st and not st.startswith('"'):
            attr = st.split("=", 1)[0].strip()
        if attr in ("srcs", "main") and name is not None:
            for lab in _LABEL.findall(ln):
                path = label_path(lab)
                if path:
                    out.setdefault(path, set()).add("%s:%s" % (pkg, name))
    return out


_PART = re.compile(r"""^part\s+(?:'([^']+)'|"([^"]+)")\s*;""", re.M)  # either quote style


def cross_target_parts(files, read, targets):
    """[(library, part)] where the targets listing the part differ from those listing its library.
    files: tracked .dart paths; read(path) -> text; targets: file_targets()."""
    import posixpath
    bad = []
    for lib in sorted(files):
        if lib not in targets:
            continue
        for rel in (a or b for a, b in _PART.findall(read(lib))):
            part = posixpath.normpath(posixpath.join(posixpath.dirname(lib), rel))
            if targets.get(part, set()) != targets[lib]:
                bad.append((lib, part))
    return bad


def main(argv):
    if len(argv) == 7:
        rc = main(argv[:5])
        with open(argv[5]) as f:
            targets = file_targets(f.read())
        with open(argv[2]) as f:
            tracked = [ln.strip() for ln in f if ln.strip().endswith(".dart")]
        root = argv[6]

        def read(p):
            with open(os.path.join(root, p), errors="replace") as f:
                return f.read()
        bad = cross_target_parts(tracked, read, targets)
        for lib, part in bad:
            print("CROSSPART %s %s" % (lib, part))
        print("%d part directive(s) checked across targets; %d listed apart from their library" % (
            sum(len(_PART.findall(read(p))) for p in tracked if p in targets), len(bad)))
        return 1 if (rc or bad) else 0
    if len(argv) not in (4, 5):
        print(__doc__, file=sys.stderr)
        return 2
    with open(argv[1]) as f:
        allow = parse_allowlist(f.read())
    with open(argv[2]) as f:
        tracked = [ln.strip() for ln in f if ln.strip()]
    with open(argv[3]) as f:
        analysed = {label_path(ln.strip()) for ln in f if ln.strip()} - {None}
    via_test = set()
    if len(argv) == 5:
        with open(argv[4]) as f:
            via_test = {label_path(ln.strip()) for ln in f if ln.strip()} - {None}
    problems, summary = verdict(allow, tracked, analysed | via_test)
    for p in problems:
        print(p)
    only_test = sorted(p for p in via_test - analysed if p in set(tracked))
    for p in only_test:
        print("COVERED %s lint build, test gate (dart_analysis_test), tool/analyze.sh (names the manual target)" % p)
    if via_test:
        summary += "; of the analysed, %d only through a dart_analysis_test (lint build, test gate, tool/analyze.sh)" % (
            len(only_test))
    print(summary)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

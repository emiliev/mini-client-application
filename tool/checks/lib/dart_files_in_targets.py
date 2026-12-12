"""T-0097: every tracked .dart file is analysed by Bazel, or allow-listed with a reason.

    python3 -I dart_files_in_targets.py ALLOWLIST TRACKED ANALYSED [VIA_TEST]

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
VIA_TEST (optional): the labels of the files only a `dart_analysis_test` reaches (its targets are `manual`).
Which command checks a file (printed per file as `COVERED <path> <how>`, information, not a problem):
  - a source of a target `//...` reaches: `build --config=lint` (gate 3), `build --config=analyze`
    (tool/analyze.sh), and nothing in `bazel test` (the test gate runs no analysis, T-0094);
  - a source of a `manual` target a `dart_analysis_test` names: `build --config=lint` and `bazel test` (both
    build the test's runfiles, which carry the checks), and tool/analyze.sh, which names the manual target
    (`--config=analyze` builds no runfiles).
"""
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


def main(argv):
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

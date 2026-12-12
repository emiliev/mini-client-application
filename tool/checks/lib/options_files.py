"""T-0097: no package-level analysis_options.yaml says anything the root one does not.

    python3 -I -B options_files.py ROOT TRACKED

The Bazel analyzer reads only the options files `//:analysis_config` lists, which is the root's
(F-0100, question 4, difference 1). A rule, a severity, a language setting or an exclude in a
package's own file is honoured by the IDE and `flutter analyze` and silently ignored by CI gate 3. So a
package-level file may hold only: the shared include (`include: package:mc_analysis/analysis_options.yaml`),
and `analyzer: exclude:` entries the root's excludes already cover. Exempt (EXEMPT): the standalone tool
packages (no Bazel target; CI gate 6 runs `dart analyze` with their own files), the shared ruleset itself,
and vendored `no-dart-analyze` code.
A non-exempt file must also include the shared rules: without the include it replaces the root options for the
stock analyzer and the IDE (`NOINCLUDE <file>`).
TRACKED: `git ls-files '*analysis_options.yaml'`. Prints `EXTRA <file>: <line>` per offending line and a
summary; exits 1 if there is any.
"""
import os
import re
import sys

ROOT_FILE = "analysis_options.yaml"
SHARED_INCLUDE = "include: package:mc_analysis/analysis_options.yaml"
EXEMPT = ("tool/gen/", "tool/loc/", "tool/mcgen/", "third_party/", "utility/mc_analysis/lib/")


def significant(text):
    """(indent, content) of each line without comments and blank lines."""
    out = []
    for ln in text.splitlines():
        ln = re.sub(r"\s+#.*$", "", ln) if not ln.lstrip().startswith("#") else ""
        if ln.strip():
            out.append((len(ln) - len(ln.lstrip()), ln.strip()))
    return out


def excludes(lines):
    """The `analyzer: exclude:` items of significant lines, unquoted."""
    out, section, in_ex = [], None, False
    for ind, c in lines:
        if ind == 0:
            section, in_ex = c, False
            continue
        if section == "analyzer:" and c == "exclude:":
            in_ex = True
            continue
        if in_ex and c.startswith("- "):
            out.append(c[2:].strip().strip("\"'"))
        elif in_ex:
            in_ex = False
    return out


def glob_re(pattern):
    out, i = "", 0
    while i < len(pattern):
        if pattern.startswith("**/", i):
            out, i = out + "(?:.*/)?", i + 3
        elif pattern.startswith("**", i):
            out, i = out + ".*", i + 2
        elif pattern[i] == "*":
            out, i = out + "[^/]*", i + 1
        else:
            out, i = out + re.escape(pattern[i]), i + 1
    return re.compile(out + r"\Z")


def covered(pkg_dir, pattern, root_excludes):
    """True when every path the package's pattern names is excluded by a root pattern: checked on a sample
    path (each `**` and `*` of the package pattern replaced by a made-up name)."""
    sample = pkg_dir + "/" + pattern.replace("**", "zz/zz").replace("*", "zz.dart")
    return any(glob_re(r).match(sample) for r in root_excludes)


def verdict(files):
    """files: {path: text}, the root's among them. Returns (problems, summary)."""
    root_ex = excludes(significant(files.get(ROOT_FILE, "")))
    problems, checked = [], 0
    for path in sorted(files):
        if path == ROOT_FILE or path.startswith(EXEMPT) or os.path.basename(path) != "analysis_options.yaml":
            continue
        checked += 1
        pkg = os.path.dirname(path)
        lines = significant(files[path])
        # A file without the shared include replaces the root options entirely for the stock analyzer and the
        # IDE (an empty file included): every rule of the ruleset is off there, and Bazel still applies them.
        if not any(c == SHARED_INCLUDE and ind == 0 for ind, c in lines):
            problems.append("NOINCLUDE %s: it does not include the shared rules (%s)" % (path, SHARED_INCLUDE))
        ex = set(excludes(lines))
        for ind, c in lines:
            if c == SHARED_INCLUDE and ind == 0:
                continue
            if (ind == 0 and c == "analyzer:") or (ind > 0 and c == "exclude:"):
                continue
            if c.startswith("- ") and c[2:].strip().strip("\"'") in ex:
                pat = c[2:].strip().strip("\"'")
                if covered(pkg, pat, root_ex):
                    continue
            problems.append("EXTRA %s: %s" % (path, c))
    return problems, "%d package-level options file(s) checked, %d exempt; %d line(s) the root file does not say" % (
        checked, sum(1 for p in files if p != ROOT_FILE and p.startswith(EXEMPT)), len(problems))


def main(argv):
    if len(argv) != 3:
        print(__doc__, file=sys.stderr)
        return 2
    root = argv[1]
    with open(argv[2]) as f:
        paths = [ln.strip() for ln in f if ln.strip()]
    files = {}
    for p in paths:
        with open(os.path.join(root, p)) as f:
            files[p] = f.read()
    problems, summary = verdict(files)
    for p in problems:
        print(p)
    print(summary)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

"""T-0097 (question 4): is the Bazel analyzer the same check as the stock one? Python 3.9 stdlib.

    python3 -I tool/perf/analyzer_parity.py run [--ref HEAD] [--out FILE.md] [--json FILE.json]
                                                [--keep-logs DIR]

On a private clone of REF (never the checkout) under /tmp/mc-T-0097-parity-*, with its own Bazel
output base, the perf lock held shared:
  1. `fvm flutter pub get --offline` at the root and in the standalone tool packages (as CI gate 6);
  2. baseline: `fvm flutter analyze --no-pub` at the root and `tool/bazelw build --config=lint
     --keep_going //...`; every diagnostic of either, file by file;
  3. exit codes: one info-level lint in one package, checked by `flutter analyze` (default and
     `--no-fatal-infos`), `dart analyze` (default and `--fatal-infos`) and the Bazel lint build;
  4. the seeds (SEEDS: an error, a severity override, a warning, lints, infos, an unused import, a
     suppressed lint; in a library, a test, committed generated code, a file in no Bazel target,
     tool packages, an excluded fixture, a package-level options file); both checks again;
  5. the table: each seed with what each check reported on its lines, and every diagnostic outside
     the seeds that only one check reported, with its cause.
The clone, the output base and the server are removed whatever happens. Bazel runs with
`--symlink_prefix=/` so that no `bazel-*` link in the clone is walked by the stock analyzer, and with
`--disk_cache=` (nothing from the shared cache, nothing written to it).

The parsers, the seed placement and the table are plain functions, tested in
tests/test_t0097_ac2_parity.py.
"""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)

SEVERITIES = ("error", "warning", "info")
STANDALONE_TOOLS = ("tool/gen", "tool/mcgen", "tool/loc")  # pub get'd as CI gate 6 does


class Diag(tuple):
    """(severity, path, line, col, code): one diagnostic, path relative to the workspace root."""
    __slots__ = ()

    def __new__(cls, severity, path, line, col, code):
        return tuple.__new__(cls, (severity, path, int(line), int(col), code))

    severity = property(lambda s: s[0])
    path = property(lambda s: s[1])
    line = property(lambda s: s[2])
    col = property(lambda s: s[3])
    code = property(lambda s: s[4])


# `flutter analyze`:   "  error • Message • path/to/file.dart:12:3 • code"
_FLUTTER = re.compile(r"^\s*(error|warning|info) • .* • (\S+?):(\d+):(\d+) • ([a-z0-9_]+)\s*$")
# rules_dart's analyzer_summary: "  error - path/to/file.dart:12:3 - Message - code"
_BAZEL = re.compile(r"^\s*(error|warning|info) - (\S+?):(\d+):(\d+) - .* - ([a-z0-9_]+)\s*$")


def parse_flutter(text):
    """Diagnostics of `flutter analyze` (text output), in order, duplicates kept."""
    out = []
    for ln in text.splitlines():
        m = _FLUTTER.match(ln)
        if m:
            out.append(Diag(*m.groups()))
    return out


def parse_dart_machine(text, root):
    """Diagnostics of `dart analyze --format=machine`: SEVERITY|TYPE|CODE|PATH|LINE|COL|LEN|MSG."""
    out = []
    root = os.path.realpath(root)
    for ln in text.splitlines():
        parts = ln.split("|")
        if len(parts) < 8 or parts[0].lower() not in SEVERITIES:
            continue
        path = parts[3].replace("\\|", "|")
        real = os.path.realpath(path)
        rel = os.path.relpath(real, root) if real.startswith(root + os.sep) else path
        out.append(Diag(parts[0].lower(), rel, parts[4], parts[5], parts[2].lower()))
    return out


def parse_bazel(text):
    """Diagnostics the Bazel analyzer printed (any number of failing targets), de-duplicated: a file
    that two targets list is reported by both."""
    seen, out = set(), []
    for ln in text.splitlines():
        m = _BAZEL.match(ln)
        if m:
            d = Diag(*m.groups())
            if d not in seen:
                seen.add(d)
                out.append(d)
    return out


def dedup(diags):
    seen, out = set(), []
    for d in diags:
        if d not in seen:
            seen.add(d)
            out.append(d)
    return out


# --- seeds -----------------------------------------------------------------------------------------
class Seed:
    """One seeded change. `how`: "append" (text at the end), "top" (text before line 1), "after"
    (text after the unique `anchor`), "new" (a new file), "options" (text appended to an options
    file: it carries no diagnostic of its own, `region` is empty). `expect`: the codes a correct
    check reports on the seed's lines (empty: none). `marker`: a unique string in `text`, used to
    find the seed's first line after placement; the seed's lines are the lines of `text`."""

    def __init__(self, sid, what, where, path, how, text, expect, anchor=None):
        self.id = sid
        self.what = what
        self.where = where
        self.path = path
        self.how = how
        self.text = text
        self.expect = tuple(expect)
        self.anchor = anchor


T_LIB = "feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart"
T_FLUTTER = "feature/trivia/trivia_quiz/lib/src/presentation/widget/trivia_common.dart"
T_DEP = "utility/mc_ds_charts/lib/mc_ds_charts.dart"
T_TEST = "utility/mc_formatters/test/formatters_test.dart"
T_GEN = "feature/trivia/trivia_quiz/lib/src/domain/model/trivia_dto.g.dart"
T_GEN_BDD = "feature/trivia/trivia_quiz/test/feature/trivia_quiz_timer_test.dart"
T_UNLISTED = "feature/trivia/trivia_quiz/tool/mc_seed_unlisted.dart"
T_TOOL_STANDALONE = "tool/gen/lib/src/since.dart"
T_TOOL_BAZEL = "tool/mc_arch_check/lib/src/arch_check.dart"
T_FIXTURE = "utility/mc_analysis/test/fixtures/lints/unnecessary_overrides.dart"
T_PKG_OPTIONS = "utility/mc_media/analysis_options.yaml"
T_PKG_LIB = "utility/mc_media/lib/src/image_resolver.dart"
INFO_PKG = "utility/mc_formatters"
INFO_FILE = INFO_PKG + "/lib/src/money.dart"

NO_RETURN = ("always_declare_return_types", "inference_failure_on_function_return_type")

SEEDS = [
    Seed("S01", "error (undefined function)", "library", T_LIB, "append",
         "\n// mc-seed S01\nvoid mcSeedError() {\n  mcSeedUndefined();\n}\n", ["undefined_function"]),
    Seed("S02", "error demoted to warning by `errors:` (invalid_assignment)", "library", T_LIB,
         "append", "\n// mc-seed S02\nint mcSeedAssign() {\n  final int x = 'a';\n  return x;\n}\n",
         ["invalid_assignment"]),
    Seed("S03", "warning (unused local variable)", "library", T_LIB, "append",
         "\n// mc-seed S03\nvoid mcSeedUnusedLocal() {\n  final unused = 1;\n}\n",
         ["unused_local_variable"]),
    Seed("S04", "lint from analysis_options.yaml, plus strict-inference", "library", T_LIB, "append",
         "\n// mc-seed S04\nmcSeedNoReturnType() => 1;\n", NO_RETURN),
    Seed("S05", "info: deprecated member of the same package", "library", T_LIB, "append",
         "\n// mc-seed S05\n@Deprecated('mc-seed')\nvoid mcSeedOldLocal() {}\n\n"
         "void mcSeedUseOldLocal() => mcSeedOldLocal();\n",
         ["deprecated_member_use_from_same_package"]),
    Seed("S06", "unused import", "library", T_LIB, "top", "import 'dart:collection'; // mc-seed S06\n",
         ["unused_import"]),
    Seed("S07", "lint suppressed by `// ignore:`", "library", T_LIB, "append",
         "\n// mc-seed S07\n// ignore: always_declare_return_types, inference_failure_on_function_return_type\n"
         "mcSeedIgnored() => 2;\n", []),
    Seed("S08", "info: deprecated member of another first-party package (declaration)", "library",
         T_DEP, "append", "\n// mc-seed S08\n@Deprecated('mc-seed')\nconst int mcSeedDeprecatedConst = 1;\n",
         []),
    Seed("S09", "info: deprecated member of another first-party package (use)", "library", T_FLUTTER,
         "append", "\n// mc-seed S09\nint mcSeedFirstPartyDeprecated() => mcSeedDeprecatedConst;\n",
         ["deprecated_member_use"]),
    Seed("S09i", "the import S09 needs", "library", T_FLUTTER, "after",
         "import 'package:mc_ds_charts/mc_ds_charts.dart'; // mc-seed S09i\n", [],
         anchor="import 'package:mc_api_errors/mc_api_errors.dart';\n"),
    Seed("S10", "info: deprecated member of the Flutter SDK (`Color.value`)", "library", T_FLUTTER,
         "append", "\n// mc-seed S10\nint mcSeedFlutterDeprecated() => const Color(0xFF000000).value;\n",
         ["deprecated_member_use"]),
    Seed("S11", "lint in a test", "test", T_TEST, "append", "\n// mc-seed S11\nmcSeedTestNoReturnType() => 1;\n",
         NO_RETURN),
    Seed("S12", "error in a test", "test", T_TEST, "append",
         "\n// mc-seed S12\nvoid mcSeedTestError() {\n  mcSeedUndefinedInTest();\n}\n", ["undefined_function"]),
    Seed("S13", "warning in a test", "test", T_TEST, "append",
         "\n// mc-seed S13\nvoid mcSeedTestUnused() {\n  final unused = 1;\n}\n", ["unused_local_variable"]),
    Seed("S14", "lint in committed generated code (`*.g.dart`, excluded by the options)",
         "generated", T_GEN, "append", "\n// mc-seed S14\nmcSeedGenerated() => 1;\n", []),
    Seed("S15", "lint in a committed generated BDD test (`test/feature/*_test.dart`, excluded)",
         "generated", T_GEN_BDD, "append", "\n// mc-seed S15\nmcSeedGeneratedTest() => 1;\n", []),
    Seed("S16", "lint in a Dart file no Bazel target lists", "no target", T_UNLISTED, "new",
         "// mc-seed S16\nmcSeedUnlisted() => 1;\n", NO_RETURN),
    Seed("S17", "lint in a standalone tool package (`tool/gen`, not a workspace member)", "tool",
         T_TOOL_STANDALONE, "append", "\n// mc-seed S17\nmcSeedToolGen() => 1;\n",
         ["inference_failure_on_function_return_type"]),
    Seed("S18", "lint in a Bazel-built tool package (`tool/mc_arch_check`)", "tool", T_TOOL_BAZEL,
         "append", "\n// mc-seed S18\nmcSeedArchCheck() => 1;\n", NO_RETURN),
    Seed("S19", "lint in an excluded fixture (`**/test/fixtures/**`)", "excluded", T_FIXTURE, "append",
         "\n// mc-seed S19\nmcSeedFixture() => 1;\n", []),
    # T-0097 step 2 deleted the package-level files that only included the shared rules: the seed writes one.
    Seed("S20o", "a package-level analysis_options.yaml enables `avoid_print`", "options",
         T_PKG_OPTIONS, "new", "include: package:mc_analysis/analysis_options.yaml\n\nlinter:\n  rules:\n"
         "    - avoid_print # mc-seed S20o\n", []),
    Seed("S20", "`print` under that package's own options file", "library", T_PKG_LIB, "append",
         "\n// mc-seed S20\nvoid mcSeedPrint() {\n  print('mc-seed');\n}\n", ["avoid_print"]),
]
# tool/gen's own options enable no lint rule (it cannot include mc_analysis): only strict-inference.

INFO_SEED = Seed("I01", "one info-level lint (`unnecessary_parenthesis`)", "library", INFO_FILE,
                 "append", "\n// mc-seed I01\nint mcSeedParens() => (1);\n", ["unnecessary_parenthesis"])


def _marker(seed):
    return "mc-seed %s" % seed.id


def place(root, seeds):
    """Apply the seeds in `root`; returns {seed id: (path, first line, last line)} (1-based, the
    lines of the seed's text after every seed of the file is in place). Raises on an anchor that is
    not unique or a file that is missing (a "new" file must not exist)."""
    by_path = {}
    for s in seeds:
        by_path.setdefault(s.path, []).append(s)
    for path, ss in by_path.items():
        p = os.path.join(root, path)
        new = [s for s in ss if s.how == "new"]
        if new:
            if os.path.exists(p) or len(ss) != 1:
                raise ValueError("%s: a new-file seed must be the only seed of a file that does not exist" % path)
            os.makedirs(os.path.dirname(p), exist_ok=True)
            data = new[0].text
        else:
            with open(p) as f:
                data = f.read()
            for s in ss:
                if s.how in ("append", "options"):
                    data = data + ("" if data.endswith("\n") else "\n") + s.text
                elif s.how == "top":
                    data = s.text + data
                elif s.how == "after":
                    if data.count(s.anchor) != 1:
                        raise ValueError("%s: anchor occurs %d times" % (path, data.count(s.anchor)))
                    i = data.index(s.anchor) + len(s.anchor)
                    data = data[:i] + s.text + data[i:]
                else:
                    raise ValueError("unknown placement %r" % s.how)
        with open(p, "w") as f:
            f.write(data)
    return locate(root, seeds)


def locate(root, seeds):
    out = {}
    cache = {}
    for s in seeds:
        if s.path not in cache:
            with open(os.path.join(root, s.path)) as f:
                cache[s.path] = f.read().splitlines()
        lines = cache[s.path]
        hits = [i for i, ln in enumerate(lines, 1) if ln.rstrip().endswith(_marker(s))]
        if len(hits) != 1:
            raise ValueError("%s: marker found %d times in %s" % (s.id, len(hits), s.path))
        own = s.text.strip("\n").splitlines()
        idx = [i for i, ln in enumerate(own) if ln.rstrip().endswith(_marker(s))][0]
        first = hits[0] - idx
        out[s.id] = (s.path, first, first + len(own) - 1)
    return out


def in_region(d, region):
    path, lo, hi = region
    return d.path == path and lo <= d.line <= hi


def seed_rows(seeds, locs, stock, bazel):
    """One row per seed: the codes each check reported on the seed's lines, and the verdict."""
    rows = []
    for s in seeds:
        reg = locs[s.id]
        st = sorted({d.code for d in stock if in_region(d, reg)})
        bz = sorted({d.code for d in bazel if in_region(d, reg)})
        if st == bz:
            verdict = "same" if st else "same (none)"
        elif st and not bz:
            verdict = "stock only"
        elif bz and not st:
            verdict = "Bazel only"
        else:
            verdict = "both, different codes"
        rows.append({"id": s.id, "what": s.what, "where": s.where, "location": "%s:%d" % (reg[0], reg[1]),
                     "expected": list(s.expect), "stock": st, "bazel": bz, "verdict": verdict})
    return rows


def outside(diags, locs):
    regions = list(locs.values())
    return [d for d in diags if not any(in_region(d, r) for r in regions)]


def one_sided(stock, bazel):
    """(stock only, Bazel only): diagnostics, compared on (severity, path, line, col, code)."""
    s, b = set(stock), set(bazel)
    return sorted(s - b, key=lambda d: (d.path, d.line, d.col, d.code)), \
        sorted(b - s, key=lambda d: (d.path, d.line, d.col, d.code))


def cause(d, bazel_files, no_analyze_pkgs=("third_party/flow_builder/",),
          standalone=STANDALONE_TOOLS + ("tool/build_runner_overlay",)):
    """Why one check reports `d` and the other does not (stock-only side)."""
    if d.path.startswith("documents/"):
        return "not in any package: stock analyses every Dart file under the root"
    for t in standalone:
        if d.path.startswith(t + "/"):
            return "standalone tool package: no Bazel target (CI gate 6 analyses it with `dart analyze`)"
    if os.path.basename(d.path) == "pubspec.yaml":
        return "a pubspec.yaml diagnostic: Bazel analyses .dart files and options files only"
    for p in no_analyze_pkgs:
        if d.path.startswith(p):
            return "the target is tagged `no-dart-analyze` (vendored code)"
    if bazel_files is not None and d.path not in bazel_files:
        return "the file is in no Bazel target: Bazel checks a target's own files only"
    return "UNEXPLAINED"


# The stock-only noise of a developer's checkout, excluded in the root options (T-0097, TL decision):
# `bazel-*` links lead into the output base; `documents/` holds copies of Dart files as evidence.
ROOT_EXCLUDES = ("bazel-*", "bazel-*/**", "documents/**")
MC_INCLUDE = "include: package:mc_analysis/analysis_options.yaml"


def add_root_excludes(root, patterns=ROOT_EXCLUDES):
    """Add `patterns` (those not there yet) to `analyzer: exclude:` of the root options file.
    Returns the patterns added."""
    path = os.path.join(root, "analysis_options.yaml")
    with open(path) as f:
        text = f.read()
    anchor = "analyzer:\n  exclude:\n"
    if text.count(anchor) != 1:
        raise ValueError("the root options file has no single `analyzer: exclude:` block")
    new = [x for x in patterns if '"%s"' % x not in text]
    lines = "".join('    - "%s"\n' % x for x in new)
    with open(path, "w") as f:
        f.write(text.replace(anchor, anchor + lines))
    return new


def _significant(text):
    """An options file's lines without comments and blank lines."""
    out = []
    for ln in text.splitlines():
        ln = ln.split("#", 1)[0].rstrip()
        if ln.strip():
            out.append(ln)
    return out


def package_options(root, tracked):
    """Every options file below the root (tracked) other than the root's, with what it adds to the
    shared ruleset: [{path, includes_mc_analysis, extra}] (`extra`: its significant lines other
    than the include)."""
    out = []
    for rel in sorted(tracked):
        if os.path.basename(rel) != "analysis_options.yaml" or rel == "analysis_options.yaml":
            continue
        with open(os.path.join(root, rel)) as f:
            sig = _significant(f.read())
        out.append({"path": rel, "includes_mc_analysis": MC_INCLUDE in sig,
                    "extra": [ln for ln in sig if ln != MC_INCLUDE]})
    return out


def unlisted_dart(tracked, bazel_files):
    """Tracked `.dart` files no Bazel target lists, grouped: {directory (3 levels): [paths]}."""
    out = {}
    for rel in sorted(tracked):
        if rel.endswith(".dart") and rel not in bazel_files:
            key = "/".join(rel.split("/")[:3])
            out.setdefault(key, []).append(rel)
    return out


def summarise(diags):
    by = {}
    for d in diags:
        by[d.severity] = by.get(d.severity, 0) + 1
    return {k: by.get(k, 0) for k in SEVERITIES}


def group_one_sided(diags, bazel_files):
    """[(cause, top dir, code, count)], for the table of differences outside the seeds."""
    g = {}
    for d in diags:
        top = "/".join(d.path.split("/")[:2]) if "/" in d.path else d.path
        k = (cause(d, bazel_files), top, d.code)
        g[k] = g.get(k, 0) + 1
    return sorted(((c, t, code, n) for (c, t, code), n in g.items()), key=lambda r: (r[0], r[1], -r[3]))


def render(rep):
    """Markdown for the finding and the evidence."""
    L = ["# T-0097-AC2: analyzer parity, stock `flutter analyze` against the Bazel lint build", "",
         "Clone of `%s` (`%s`); Flutter %s, Dart %s; rules `%s`." % (
             rep["ref"], rep["commit"][:10], rep.get("flutter", "?"), rep.get("dart", "?"),
             rep.get("pins", "?")), ""]
    L += ["## Seeds", "", "| Seed | What | Where | Location | Expected | Stock reports | Bazel reports | Verdict |",
          "|---|---|---|---|---|---|---|---|"]
    for r in rep["seeds"]:
        L.append("| %s | %s | %s | `%s` | %s | %s | %s | %s |" % (
            r["id"], r["what"], r["where"], r["location"], ", ".join(r["expected"]) or "none",
            ", ".join(r["stock"]) or "none", ", ".join(r["bazel"]) or "none", r["verdict"]))
    for label, key in (("Baseline (unseeded tree)", "baseline"), ("Seeded tree, outside the seeds", "seeded")):
        b = rep[key]
        L += ["", "## %s" % label, "",
              "Stock: %(stock_counts)s, exit %(stock_exit)s. Bazel: %(bazel_counts)s, exit %(bazel_exit)s." % b, ""]
        for side, rows in (("Stock only", b["stock_only"]), ("Bazel only", b["bazel_only"])):
            L += ["**%s** (%d):" % (side, sum(r[3] for r in rows)), ""]
            if not rows:
                L += ["none", ""]
                continue
            L += ["| Cause | Directory | Code | Count |", "|---|---|---|---|"]
            L += ["| %s | `%s` | %s | %d |" % r for r in rows]
            L.append("")
    po = rep.get("package_options")
    if po is not None:
        L += ["## Package-level analysis_options.yaml (the Bazel config lists only the root's)", "",
              "| File | Includes mc_analysis | What it adds |", "|---|---|---|"]
        for o in po:
            L.append("| `%s` | %s | %s |" % (o["path"], "yes" if o["includes_mc_analysis"] else "no",
                                           "; ".join("`%s`" % x.strip() for x in o["extra"]) or "nothing"))
        L.append("")
    ul = rep.get("unlisted")
    if ul is not None:
        L += ["## Tracked Dart files in no Bazel target (%d)" % sum(len(v) for v in ul.values()), "",
              "| Directory | Files | Example |", "|---|---|---|"]
        for k, v in sorted(ul.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            L.append("| `%s` | %d | `%s` |" % (k, len(v), v[0]))
        L.append("")
    x = rep.get("excludes")
    if x:
        L += ["## The root excludes (%s), seeded tree" % ", ".join("`%s`" % p for p in x["patterns"]), "",
              "- Bazel: diagnostics %s (%d before, %d after); `DartAnalyze` spawns executed: %d of %d "
              "targets analysed, `DartAnalyzerSummary` %d." % (
                  "identical" if x["bazel_same"] else "DIFFERENT", x["bazel_before"], x["bazel_after"],
                  x["analyze_executed"], x["analyze_total"], x["summary_executed"]),
              "- Stock: %(stock_before)s before, %(stock_after)s after." % x, ""]
        if not x["bazel_same"]:
            L += ["Only before: %s" % x["only_before"][:20], "", "Only after: %s" % x["only_after"][:20], ""]
    e = rep.get("exits")
    if e:
        L += ["## Exit codes with one info-level lint (`%s`)" % e["file"], "",
              "| Command | Exit | Reported |", "|---|---|---|"]
        for row in e["rows"]:
            L.append("| `%s` | %s | %s |" % (row["cmd"], row["exit"], row["reported"]))
        L.append("")
    L += ["RESULT: %s" % rep["result"]]
    return "\n".join(L) + "\n"


# --- the run ---------------------------------------------------------------------------------------
class OnBattery(RuntimeError):
    pass


def battery_guard():
    """The runner's rule (run_matrix.MIN_BATTERY_PCT): no build or analysis on battery below 30 %."""
    import run_matrix as rm
    if not rm.power_state()["ok"]:
        pct = rm.battery_pct()
        if pct is not None and pct < rm.MIN_BATTERY_PCT:
            raise OnBattery("battery at %d %% (< %d %%): no more builds on battery" % (pct, rm.MIN_BATTERY_PCT))


def _run(argv, cwd, log, timeout=7200, env=None, guard=True):
    if guard:
        battery_guard()
    t0 = time.time()
    p = subprocess.run(argv, cwd=cwd, capture_output=True, text=True, timeout=timeout, env=env)
    out = (p.stdout or "") + (p.stderr or "")
    if log:
        with open(log, "w") as f:
            f.write("$ %s\n# exit %d, %.1f s (untimed: not a measurement)\n" % (" ".join(argv), p.returncode,
                                                                                  time.time() - t0))
            f.write(out)
    return p.returncode, out


class Clone:
    def __init__(self, ref, work=None):
        self.work = work or tempfile.mkdtemp(prefix="mc-T-0097-parity-", dir="/tmp")
        self.root = os.path.join(self.work, "src")
        self.ob = "/tmp/mc-ob-T-0097-engineer-parity-%d" % os.getpid()
        sha = subprocess.run(["git", "rev-parse", "--verify", ref + "^{commit}"], cwd=REPO,
                             capture_output=True, text=True, check=True).stdout.strip()
        subprocess.run(["git", "clone", "-q", "--no-hardlinks", "--no-checkout", REPO, self.root], check=True)
        subprocess.run(["git", "checkout", "-q", "--detach", sha], cwd=self.root, check=True)
        self.commit = sha

    def bazel(self, args, log, timeout=7200):
        return _run([os.path.join(self.root, "tool", "bazelw"), "--output_base=" + self.ob] + args,
                    self.root, log, timeout)

    def lint(self, targets, log, exec_log=None):
        extra = ["--execution_log_json_file=" + exec_log, "--noexecution_log_sort"] if exec_log else []
        return self.bazel(["build", "--lockfile_mode=error", "--disk_cache=", "--symlink_prefix=/",
                           "--config=lint", "--keep_going", "--color=no", "--curses=no"] + extra + targets,
                          log)

    def tracked(self):
        r = subprocess.run(["git", "ls-files"], cwd=self.root, capture_output=True, text=True, check=True)
        return [ln for ln in r.stdout.splitlines() if ln]

    def restore(self):
        subprocess.run(["git", "checkout", "-q", "--", "."], cwd=self.root, check=True)
        subprocess.run(["git", "clean", "-q", "-fd", "--", "feature", "utility", "tool", "app"],
                       cwd=self.root, check=True)

    def close(self):
        if os.path.isdir(self.root):
            _run([os.path.join(self.root, "tool", "bazelw"), "--output_base=" + self.ob, "shutdown"],
                 self.root, None, 300, guard=False)
        for p in (self.ob, self.work):
            if os.path.lexists(p) and p.startswith("/tmp/mc-"):
                subprocess.run(["/bin/chmod", "-R", "u+w", p], capture_output=True)
                subprocess.run(["/bin/rm", "-rf", p], capture_output=True)


def bazel_source_files(clone, log):
    """First-party files that some target lists (srcs, data, main...): `kind("source file",
    deps(//...))`, paths relative to the root."""
    rc, out = clone.bazel(["query", "--lockfile_mode=error", "--output=label", "--keep_going",
                           'kind("source file", deps(//...))'], log)
    files = set()
    for ln in out.splitlines():
        if ln.startswith("//"):
            pkg, _, name = ln[2:].partition(":")
            files.add((pkg + "/" + name) if pkg else name)
    return files


def stock_flutter(clone, args, log):
    rc, out = _run(["fvm", "flutter", "analyze", "--no-pub"] + args, clone.root, log)
    return rc, parse_flutter(out)


def run(ref="HEAD", keep_logs=None):
    import lock as lockmod
    rep = {"ref": ref}
    with lockmod.SharedProbe(lockmod.LOCK_PATH):
        clone = Clone(ref)
        logs = keep_logs or os.path.join(clone.work, "logs")
        os.makedirs(logs, exist_ok=True)
        try:
            rep["commit"] = clone.commit
            rep["pins"] = _pins(clone.root)
            rep["flutter"], rep["dart"] = _versions(clone.root)
            _run(["fvm", "flutter", "pub", "get", "--offline"], clone.root, os.path.join(logs, "pub-root.log"))
            for t in STANDALONE_TOOLS:
                _run(["fvm", "dart", "pub", "get", "--offline"], os.path.join(clone.root, t),
                     os.path.join(logs, "pub-%s.log" % t.replace("/", "_")))
            files = bazel_source_files(clone, os.path.join(logs, "query-files.log"))
            tracked = clone.tracked()
            rep["package_options"] = package_options(clone.root, tracked)
            rep["unlisted"] = unlisted_dart(tracked, files)
            # 1. baseline
            s_rc, s = stock_flutter(clone, [], os.path.join(logs, "base-stock.log"))
            b_rc, b_out = clone.lint(["//..."], os.path.join(logs, "base-bazel.log"))
            b = parse_bazel(b_out)
            so, bo = one_sided(dedup(s), b)
            rep["baseline"] = {"stock_counts": summarise(dedup(s)), "stock_exit": s_rc,
                               "bazel_counts": summarise(b), "bazel_exit": b_rc,
                               "stock_only": group_one_sided(so, files), "bazel_only": group_one_sided(bo, files)}
            # 2. exit codes, one info-level lint in one package
            loc = place(clone.root, [INFO_SEED])
            rows = []
            for argv in (["fvm", "flutter", "analyze", "--no-pub", INFO_PKG],
                         ["fvm", "flutter", "analyze", "--no-pub", "--no-fatal-infos", INFO_PKG],
                         ["fvm", "dart", "analyze", INFO_PKG],
                         ["fvm", "dart", "analyze", "--fatal-infos", INFO_PKG]):
                rc, out = _run(argv, clone.root, os.path.join(logs, "exit-%d.log" % len(rows)))
                got = parse_flutter(out) if argv[1] == "flutter" else _parse_dart_text(out, INFO_PKG)
                rows.append({"cmd": " ".join(argv), "exit": rc,
                             "reported": ", ".join(sorted({d.code for d in got if in_region(d, loc["I01"])}))
                             or "nothing"})
            rc, out = clone.lint(["//%s/..." % INFO_PKG], os.path.join(logs, "exit-bazel.log"))
            rows.append({"cmd": "tool/bazelw build --config=lint //%s/..." % INFO_PKG, "exit": rc,
                         "reported": ", ".join(sorted({d.code for d in parse_bazel(out)
                                                       if in_region(d, loc["I01"])})) or "nothing"})
            rep["exits"] = {"file": INFO_FILE, "rows": rows}
            clone.restore()
            # 3. the seeds
            locs = place(clone.root, SEEDS)
            s_rc, s = stock_flutter(clone, [], os.path.join(logs, "seeded-stock.log"))
            b_rc, b_out = clone.lint(["//..."], os.path.join(logs, "seeded-bazel.log"))
            s, b = dedup(s), parse_bazel(b_out)
            rep["seeds"] = seed_rows(SEEDS, locs, s, b)
            so, bo = one_sided(outside(s, locs), outside(b, locs))
            rep["seeded"] = {"stock_counts": summarise(s), "stock_exit": s_rc, "bazel_counts": summarise(b),
                             "bazel_exit": b_rc, "stock_only": group_one_sided(so, files),
                             "bazel_only": group_one_sided(bo, files)}
            # 4. the root excludes (ROOT_EXCLUDES) on the seeded tree: the Bazel analyzer's findings
            #    must not change; the options file is an input of every analysis action.
            added = add_root_excludes(clone.root)
            if added:
                ex_log = os.path.join(logs, "excluded-exec.json")
                b2_rc, b2_out = clone.lint(["//..."], os.path.join(logs, "excluded-bazel.log"), ex_log)
                b2 = parse_bazel(b2_out)
                s2_rc, s2 = stock_flutter(clone, [], os.path.join(logs, "excluded-stock.log"))
                import buildstats
                ex = buildstats.parse_exec(ex_log)
                bm = ex["by_mnemonic"]
                rep["excludes"] = {
                    "patterns": added, "bazel_same": set(b) == set(b2), "bazel_before": len(b),
                    "bazel_after": len(b2), "bazel_exit": b2_rc,
                    "only_before": [list(d) for d in sorted(set(b) - set(b2))],
                    "only_after": [list(d) for d in sorted(set(b2) - set(b))],
                    "analyze_executed": bm.get("DartAnalyze", {}).get("executed", 0),
                    "analyze_total": sum(bm.get("DartAnalyze", {}).values()),
                    "summary_executed": bm.get("DartAnalyzerSummary", {}).get("executed", 0),
                    "stock_before": summarise(s), "stock_after": summarise(dedup(s2))}
                os.remove(ex_log)
            rep["result"] = verdict(rep)
        finally:
            clone.close()
    return rep


def _parse_dart_text(text, under=""):
    """`dart analyze DIR` default text: "  info - path:line:col - message - code" (as the rules print),
    with paths relative to DIR: `under` puts them back under the workspace root."""
    pre = under.rstrip("/") + "/" if under else ""
    return [Diag(d.severity, pre + d.path, d.line, d.col, d.code) for d in parse_bazel(text)]


def verdict(rep):
    """PASS when the check ran: every seed row and every one-sided diagnostic is listed with a cause.
    The parity question itself is answered by the table, not by this line."""
    # T-0097 step 3: a Bazel build that failed for another reason than a diagnostic (exit 1 is a build
    # failure, which includes a failing check; anything else, e.g. 37 for a failed fetch, ran no analysis)
    # or a seeded build that reported nothing is no parity result.
    broken = ["%s exit %s" % (k, rep[k]["bazel_exit"]) for k in ("baseline", "seeded")
              if rep[k]["bazel_exit"] not in (0, 1)]
    if rep["seeded"]["bazel_exit"] == 0 or not any(r["bazel"] for r in rep["seeds"]):
        broken.append("the seeded Bazel build reported no seed")
    if broken:
        return "FAIL (Bazel did not analyse: %s)" % "; ".join(broken)
    unexplained = sum(r[3] for k in ("baseline", "seeded") for r in rep[k]["stock_only"]
                      if r[0] == "UNEXPLAINED")
    return "PASS (table complete; %d stock-only diagnostic(s) without a known cause, %d Bazel-only)" % (
        unexplained, sum(r[3] for k in ("baseline", "seeded") for r in rep[k]["bazel_only"]))


def _pins(root):
    try:
        with open(os.path.join(root, "MODULE.bazel")) as f:
            t = f.read()
        return ", ".join(re.findall(r"(rules_(?:dart|flutter)-v[0-9.]+)\.tar", t))
    except OSError:
        return "?"


def _versions(root):
    rc, out = _run(["fvm", "flutter", "--version", "--machine"], root, None, guard=False)
    try:
        j = json.loads(out[out.index("{"):])
        return j.get("frameworkVersion", "?"), j.get("dartSdkVersion", "?").split(" ")[0]
    except (ValueError, KeyError):
        return "?", "?"


def main(argv=None):
    ap = argparse.ArgumentParser(prog="analyzer_parity.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("run")
    r.add_argument("--ref", default="HEAD")
    r.add_argument("--out", default=None, help="write the markdown table here")
    r.add_argument("--json", default=None, help="write the full report here")
    r.add_argument("--keep-logs", default=None, help="keep every command's output in this directory")
    a = ap.parse_args(argv)
    import run_matrix as rm
    rm.install_term_handler()  # SIGTERM unwinds: the clone, output base and server are removed
    try:
        rep = run(a.ref, a.keep_logs)
    except OnBattery as e:
        print("REFUSED: %s" % e, file=sys.stderr)
        return 2
    md = render(rep)
    print(md)
    if a.out:
        with open(a.out, "w") as f:
            f.write(md)
    if a.json:
        with open(a.json, "w") as f:
            json.dump(rep, f, indent=1, sort_keys=True, default=list)
    return 0 if rep["result"].startswith("PASS") else 1


if __name__ == "__main__":
    sys.exit(main())

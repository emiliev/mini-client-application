#!/usr/bin/env python3
"""exclude_seed.py: seed one diagnostic into every Dart file an exclude pattern of the workspace could cover,
plus a few control files no pattern covers, so an analysis build shows which files the Bazel analysis reports
on (T-0098 step 8, the #241 comparison).

  exclude_seed.py list <tree> <tracked-dart-files.txt> <out.tsv>        classify (pattern per file, or CONTROL)
  exclude_seed.py seed <tree> <out.tsv> [error|lint]                     append the seed to every listed file
  exclude_seed.py parse <log> <out.tsv> <report.tsv> [error|lint]        which listed files the build reported

Seed kinds (the default, `error`, is the one the recorded comparison used):
  error  `var mcSeed98x<hash> = mcUndefinedSeed98;`, an `undefined_identifier` error. Generated files carry
         `// ignore_for_file: type=lint` (and some `type=warning`), which cannot hide an error. Build with
         `--config=analyze --keep_going` (analysis only: the error breaks no kernel). See seeded_analyze.sh.
  lint   `var mcSeed98x<hash> = new Object();`, an `unnecessary_new` lint (the first round; hidden by those
         `ignore_for_file` headers, so it shows only `*.g.dart`). Build with `--config=lint --keep_going`.

Re-run at a pin move: export two trees (before and after) with `git archive`, `list` on the tracked files,
`seed` both trees, run seeded_analyze.sh, `parse` both logs, compare the `reported` columns.

Patterns are those of the root options file and of the ruleset it includes
(utility/mc_analysis/lib/analysis_options.yaml), matched from the workspace root; a leading `**/` is one or more
directories (Dart 3.13's package:glob). `documents/`, `bazel-*` and the packages Bazel does not analyse are not
candidates (no target has them)."""
import hashlib
import re
import sys

ROOT_OWN = ["**/build/**", "**/test/fixtures/**"]
INCLUDED = ["**/*.g.dart", "**/*.freezed.dart", "**/*.config.dart", "**/lib/src/l10n/*_l10n*.dart",
            "**/test/feature/*_test.dart"]
SKIP_PREFIXES = ("documents/", "tool/gen/", "tool/loc/", "tool/mcgen/", "third_party/flow_builder/")
CONTROLS = ["utility/mc_prelude/lib/src/result.dart", "feature/trivia/trivia_quiz/lib/src/flags/trivia_quiz_flags.dart",
            "app/mini_client/lib/main.dart"]


def glob_re(pat):
    out, i = "", 0
    while i < len(pat):
        if pat.startswith("**/", i):
            out += "(?:[^/]+/)+"
            i += 3
        elif pat.startswith("/**", i) and i + 3 == len(pat):
            out += "/.*"
            i += 3
        elif pat[i] == "*":
            out += "[^/]*"
            i += 1
        else:
            out += re.escape(pat[i])
            i += 1
    return re.compile("^" + out + "$")


PATS = [(p, "root", glob_re(p)) for p in ROOT_OWN] + [(p, "included", glob_re(p)) for p in INCLUDED]


def classify(path):
    hits = [f"{origin}:{p}" for p, origin, rx in PATS if rx.match(path)]
    return ",".join(hits)


def cmd_list(tree, tracked, out):
    rows = []
    for line in open(tracked):
        f = line.strip()
        if not f or f.startswith(SKIP_PREFIXES):
            continue
        c = classify(f)
        if c:
            rows.append((f, c))
    for f in CONTROLS:
        rows.append((f, "CONTROL"))
    with open(out, "w") as fh:
        for f, c in rows:
            fh.write(f"{f}\t{c}\n")
    print(f"{len(rows)} files ({len(CONTROLS)} controls)")


def seed_name(f):
    return "mcSeed98x" + hashlib.sha1(f.encode()).hexdigest()[:10]


SEEDS = {"error": ("mcUndefinedSeed98", "undefined_identifier"), "lint": ("new Object()", "unnecessary_new")}


def cmd_seed(tree, out, kind="error"):
    value = SEEDS[kind][0]
    n = 0
    for line in open(out):
        f, _ = line.rstrip("\n").split("\t")
        p = f"{tree}/{f}"
        with open(p, "a") as fh:
            fh.write(f"\n// T-0098 exclude seed\nvar {seed_name(f)} = {value};\n")
        n += 1
    print(f"seeded {n}")


def cmd_parse(log, out, report, kind="error"):
    code = SEEDS[kind][1]
    text = open(log, errors="replace").read()
    rows = [line.rstrip("\n").split("\t") for line in open(out)]
    names = {seed_name(f): f for f, _ in rows}
    reported = set()
    # A diagnostic names the file; match by path, then by the seed's line (the path forms differ by release).
    for f, _ in rows:
        if re.search(re.escape(f) + r"[:\s].*" + code + "|" + code + ".*" + re.escape(f), text):
            reported.add(f)
    with open(report, "w") as fh:
        fh.write("file\tpatterns\treported\n")
        for f, c in rows:
            fh.write(f"{f}\t{c}\t{'yes' if f in reported else 'no'}\n")
    by = {}
    for f, c in rows:
        key = c if c == "CONTROL" else c
        by.setdefault(key, [0, 0])
        by[key][0] += 1
        by[key][1] += f in reported
    for k, (n, r) in sorted(by.items()):
        print(f"{k}\t{n} files\t{r} reported")


if __name__ == "__main__":
    {"list": lambda a: cmd_list(*a), "seed": lambda a: cmd_seed(*a), "parse": lambda a: cmd_parse(*a)}[sys.argv[1]](sys.argv[2:])

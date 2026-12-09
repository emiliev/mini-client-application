"""Mnemonics and declared output suffixes of the rules' Starlark at the old and new pins, and the
commit that introduced each new one (T-0093 fix round item 2, for T-0094's tool/perf).

usage: python3 -I mnemonics.py <upstream clone>
"""
import collections
import re
import subprocess
import sys

U = sys.argv[1]
PAIRS = [("rules_dart", "rules_dart-v0.38.0", "rules_dart-v0.44.0"),
         ("rules_flutter", "rules_flutter-v0.42.0", "rules_flutter-v0.49.0")]
MN = re.compile(r'''mnemonic\s*=\s*"([A-Za-z0-9_]+)"|return\s+"(Dart[A-Za-z0-9]+|Flutter[A-Za-z0-9]+)"\s+if|else\s+"(Dart[A-Za-z0-9]+|Flutter[A-Za-z0-9]+)"''')
# Literal suffixes passed to declare_file / declare_directory, e.g. ctx.label.name + ".koutline.raw".
SUF = re.compile(r'''declare_(?:file|directory)\([^)\n]*?"([^"\n]*\.[A-Za-z0-9_.]+)"''')
SUF2 = re.compile(r'''"(\.[a-z][a-z0-9_]*(?:\.[a-z0-9_]+)*)"''')


def git(*a):
    return subprocess.run(["git", "-C", U, "-c", "credential.helper="] + list(a), capture_output=True, text=True).stdout


def files(tag, d):
    return [f for f in git("ls-tree", "-r", "--name-only", tag, "--", d).split()
            if f.endswith(".bzl") and "/tests/" not in f and "/examples/" not in f and "/e2e/" not in f]


def scan(tag, d):
    mn, suf = collections.defaultdict(set), collections.defaultdict(set)
    for f in files(tag, d):
        t = git("show", "%s:%s" % (tag, f))
        for m in MN.finditer(t):
            mn[next(g for g in m.groups() if g)].add(f)
        for m in SUF.finditer(t):
            s = m.group(1)
            suf[s[s.find("."):] if not s.startswith(".") else s].add(f)
        for line in t.splitlines():
            if "declare_file" in line or "_SUFFIX" in line or "suffix" in line.lower():
                for m in SUF2.finditer(line):
                    suf[m.group(1)].add(f)
    return mn, suf


def first_commit(old, new, d, needle):
    out = git("log", "--reverse", "--format=%h %s", "-S", needle, "%s..%s" % (old, new), "--", d).splitlines()
    return out[0] if out else "(not found by -S)"


for d, old, new in PAIRS:
    om, osuf = scan(old, d)
    nm, nsuf = scan(new, d)
    print("## %s: %s -> %s" % (d, old, new))
    print("\n### mnemonics new at %s" % new)
    for k in sorted(set(nm) - set(om)):
        print("- %s  (%s)  first: %s" % (k, ", ".join(sorted(nm[k])), first_commit(old, new, d, '"%s"' % k)))
    print("\n### mnemonics gone at %s" % new)
    for k in sorted(set(om) - set(nm)):
        print("- %s  (was in %s)  removed by: %s" % (k, ", ".join(sorted(om[k])), first_commit(old, new, d, '"%s"' % k)))
    print("\n### output suffixes new at %s" % new)
    for k in sorted(set(nsuf) - set(osuf)):
        print("- %s  (%s)  first: %s" % (k, ", ".join(sorted(nsuf[k])), first_commit(old, new, d, '"%s' % k if k.startswith(".") else k)))
    print("\n### output suffixes gone at %s" % new)
    for k in sorted(set(osuf) - set(nsuf)):
        print("- %s  (was in %s)" % (k, ", ".join(sorted(osuf[k]))))
    print()

"""Executed spawns per (mnemonic, configuration, label): before vs after JSON execution logs. Counts only.

usage: python3 -I spawndiff.py <before exec.json> <after exec.json> [mnemonic regex]
"""
import collections
import os
import re
import sys

sys.path.insert(0, os.path.join(os.environ.get("MC_WORKTREE", "${MC_WORKTREE:?}"), "tool/perf"))
import execlog  # noqa: E402

CFG = re.compile(r"^bazel-out/([^/]+)/")
want = re.compile(sys.argv[3] if len(sys.argv) > 3 else ".")


def cfg(sp):
    for o in sp.get("listedOutputs", []) or []:
        m = CFG.match(o)
        if m:
            return re.sub(r"-ST-[0-9a-f]+$", "-ST", m.group(1))
    return "?"


def load(p):
    c = collections.Counter()
    for sp in execlog.iter_spawns(p):
        m = sp.get("mnemonic", "?")
        if want.search(m):
            c[(m, cfg(sp), sp.get("targetLabel", "?"))] += 1
    return c


b, a = load(sys.argv[1]), load(sys.argv[2])
by = collections.Counter()
for k in set(a) | set(b):
    by[(k[0], k[1])] += a.get(k, 0) - b.get(k, 0)
print("## per mnemonic and configuration (after - before)")
for k, n in sorted(by.items()):
    if n:
        print("%+5d  %-20s %s" % (n, k[0], k[1]))
print("\n## per label (not DartOutlineStable)")
for k in sorted(set(a) | set(b)):
    n = a.get(k, 0) - b.get(k, 0)
    if n and k[0] != "DartOutlineStable":
        print("%+3d  %-16s %-26s %s" % (n, k[0], k[1], k[2]))

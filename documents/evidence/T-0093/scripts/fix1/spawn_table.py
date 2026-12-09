"""Markdown table of executed spawns per mnemonic, before vs after (spawns.py outputs).

usage: python3 -I spawn_table.py <before spawns.txt> <after spawns.txt>
"""
import sys


def load(p):
    d = {}
    for l in open(p):
        if l.startswith("#") or not l.strip():
            if l.startswith("# output suffixes"):
                break
            continue
        k, v = l.rsplit(":", 1)
        d[k.strip()] = int(v)
    return d


o, n = load(sys.argv[1]), load(sys.argv[2])
print("| Mnemonic | Before | After | Change |\n|---|---|---|---|")
print("| **total** | **{:,}** | **{:,}** | {:+,} |".format(sum(o.values()), sum(n.values()), sum(n.values()) - sum(o.values())))
for k in sorted(set(o) | set(n), key=lambda k: (-max(o.get(k, 0), n.get(k, 0)), k)):
    a, b = o.get(k, 0), n.get(k, 0)
    print("| %s | %d | %d | %s |" % (k, a, b, "%+d" % (b - a) if b != a else ""))

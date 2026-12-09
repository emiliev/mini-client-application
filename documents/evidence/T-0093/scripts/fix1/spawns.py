"""Executed spawns per mnemonic from a JSON execution log (counts only, no timings).

usage: python3 -I spawns.py <exec.json>
Prints `<mnemonic>: <n>` lines (sorted by name), the total, the cache hits, and for each mnemonic the
output-name suffixes it writes (the part after the last `/`, digits and the target name folded).
"""
import collections
import os
import re
import sys

sys.path.insert(0, os.environ["MC_WORKTREE"] + "/tool/perf")
import execlog  # noqa: E402

n = collections.Counter()
hits = 0
suffixes = collections.defaultdict(collections.Counter)
for sp in execlog.iter_spawns(sys.argv[1]):
    m = sp.get("mnemonic", "?")
    n[m] += 1
    if sp.get("cacheHit"):
        hits += 1
    for o in sp.get("actualOutputs", []) or sp.get("listedOutputs", []):
        p = o.get("path", o) if isinstance(o, dict) else o
        base = os.path.basename(p)
        i = base.find(".")
        suffixes[m][base[i:] if i > 0 else "(none)"] += 1
print("# executed spawns per mnemonic")
for k in sorted(n):
    print("%s: %d" % (k, n[k]))
print("\n# total: %d; cache hits: %d" % (sum(n.values()), hits))
print("\n# output suffixes per mnemonic (suffix count)")
for k in sorted(suffixes):
    print("%s: %s" % (k, ", ".join("%s %d" % (s, c) for s, c in sorted(suffixes[k].items()))))

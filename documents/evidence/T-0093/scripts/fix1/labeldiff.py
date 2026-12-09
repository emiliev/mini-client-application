"""Configured-graph differences between two aquery jsonproto dumps (counts only).

usage: python3 -I labeldiff.py <before.json> <after.json>
 1. (mnemonic, configuration, label) whose action count changed (DartOutlineStable summarised per configuration);
 2. per mnemonic, the output-name suffixes (basename minus the target's name; else from the first dot) that
    are new or gone, with how many outputs carry them.
"""
import collections
import json
import re
import sys


def load(p):
    d = json.load(open(p))
    tg = {t["id"]: t["label"] for t in d.get("targets", [])}
    cf = {c["id"]: re.sub(r"-ST-[0-9a-f]+$", "-ST", c.get("mnemonic", "?")) for c in d.get("configuration", [])}
    pf = {f["id"]: f["label"] for f in d.get("pathFragments", [])}
    ar = {a["id"]: pf.get(a["pathFragmentId"], "?") for a in d.get("artifacts", [])}
    acts = collections.Counter()
    suf = collections.defaultdict(collections.Counter)
    for a in d.get("actions", []):
        label = tg.get(a.get("targetId"), "?")
        acts[(a["mnemonic"], cf.get(a.get("configurationId"), "?"), label)] += 1
        name = label.rsplit(":", 1)[-1]
        for o in a.get("outputIds", []):
            b = ar.get(o, "?")
            if b.startswith(name + "."):
                s = b[len(name):]
            elif "." in b:
                s = b[b.find("."):] if not b.startswith(".") else b
            else:
                continue
            suf[a["mnemonic"]][s] += 1
    return acts, suf


(ba, bs), (aa, as_) = load(sys.argv[1]), load(sys.argv[2])
print("# %s -> %s\n\n## actions whose count changed" % (sys.argv[1].rsplit("/", 1)[-1], sys.argv[2].rsplit("/", 1)[-1]))
outline = collections.Counter()
for k in sorted(set(aa) | set(ba)):
    n = aa.get(k, 0) - ba.get(k, 0)
    if not n:
        continue
    if k[0] == "DartOutlineStable":
        outline[k[1]] += n
        continue
    print("%+d  %-18s %-28s %s" % (n, k[0], k[1], k[2]))
for c, n in sorted(outline.items()):
    print("%+d  DartOutlineStable  %-28s (per library module)" % (n, c))
print("\n## output-name suffixes new or gone, per mnemonic")
for m in sorted(set(bs) | set(as_)):
    new = sorted(set(as_.get(m, {})) - set(bs.get(m, {})))
    gone = sorted(set(bs.get(m, {})) - set(as_.get(m, {})))
    for s in new:
        print("NEW   %-18s %s  (%d outputs)" % (m, s, as_[m][s]))
    for s in gone:
        print("GONE  %-18s %s  (%d outputs before)" % (m, s, bs[m][s]))

"""akdiff.py A B: order-independent comparison of two `aquery --output=text` dumps (paths normalised)."""
import collections, re, sys


def blocks(p):
    out = []
    cur = None
    for l in open(p):
        if l.startswith("action '"):
            cur = [l]
            out.append(cur)
        elif cur is not None and l.strip():
            cur.append(l)
    res = {}
    for b in out:
        f = {}
        for l in b:
            m = re.match(r"  (Mnemonic|ActionKey|Target|Outputs): (.*)", l)
            if m:
                f[m.group(1)] = m.group(2)
        key = (f.get("Mnemonic"), f.get("Target"), f.get("Outputs"))
        body = "".join(l for l in b if not l.startswith("  ActionKey:"))
        res.setdefault(key, []).append((f.get("ActionKey"), body))
    return res


a, b = blocks(sys.argv[1]), blocks(sys.argv[2])
print("actions", sum(map(len, a.values())), sum(map(len, b.values())))
only_a = [k for k in a if k not in b]
only_b = [k for k in b if k not in a]
print("only in A by mnemonic:", collections.Counter(k[0] for k in only_a))
print("only in B by mnemonic:", collections.Counter(k[0] for k in only_b))
body_diff = [k for k in a if k in b and sorted(x[1] for x in a[k]) != sorted(x[1] for x in b[k])]
key_diff = [k for k in a if k in b and sorted(x[0] for x in a[k]) != sorted(x[0] for x in b[k])]
print("same key, different body (cmdline/inputs/env):", collections.Counter(k[0] for k in body_diff))
print("same key, different ActionKey:", collections.Counter(k[0] for k in key_diff))
for k in (body_diff + key_diff)[:3]:
    print("example:", k[0], k[1])
for k in only_b[:5]:
    print("only B example:", k)
if len(sys.argv) > 3:
    import difflib
    for m in sys.argv[3].split(","):
        for k in [k for k in body_diff if k[0] == m][:1]:
            x = sorted(a[k])[0][1].replace(", ", ",\n").splitlines()
            y = sorted(b[k])[0][1].replace(", ", ",\n").splitlines()
            print("----", k[0], k[1])
            for l in difflib.unified_diff(x, y, lineterm="", n=0):
                print(l[:220])

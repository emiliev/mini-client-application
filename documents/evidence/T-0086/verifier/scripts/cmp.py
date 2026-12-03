"""cmp.py <base.json> <branch.json>: compare manifests (normalised hash)."""
import collections, json, os, re, sys
a = json.load(open(sys.argv[1]))["files"]; b = json.load(open(sys.argv[2]))["files"]
both = sorted(set(a) & set(b)); only_a = sorted(set(a) - set(b)); only_b = sorted(set(b) - set(a))
raw_diff = [k for k in both if a[k][0] != b[k][0]]
diff = [k for k in both if a[k][1] != b[k][1]]
def cls(k):
    f = os.path.basename(k)
    if "/testlogs/" in k: return "testlogs:" + f
    for suf in (".dart_analyzer_summary.sum", ".format_manifest", ".flutter_inputs", ".dill", ".kmod", ".koutline", ".stamp"):
        if f.endswith(suf): return suf
    m = re.search(r"(\.[A-Za-z0-9_]+)$", f)
    return m.group(1) if m else f
print("compared (in both):", len(both))
print("identical raw bytes:", len(both) - len(raw_diff), "differ raw:", len(raw_diff))
print("identical after path normalisation:", len(both) - len(diff), "differ:", len(diff))
print("only base:", len(only_a), "only branch:", len(only_b))
print("\n== differing by class:"); [print(f"  {n:6d} {c}") for c, n in collections.Counter(map(cls, diff)).most_common()]
print("\n== differing files:"); [print("  ", k) for k in diff]
print("\n== raw-only differences (normalised equal):", len([k for k in raw_diff if k not in diff]))
print("\n== only base by class:"); [print(f"  {n:6d} {c}") for c, n in collections.Counter(map(cls, only_a)).most_common()]
print("\n== only branch:"); [print("  ", k) for k in only_b]
print("\n== class counts compared:"); [print(f"  {n:6d} {c}") for c, n in collections.Counter(map(cls, both)).most_common(30)]

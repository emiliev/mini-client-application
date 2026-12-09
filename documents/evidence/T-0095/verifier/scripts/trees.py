"""trees.py BIN: hash every *_flutter_assets tree under a bazel-bin; print distinct contents and counts."""
import collections, hashlib, os, sys


def tree(d):
    out = {}
    for root, _, files in os.walk(d):
        for f in files:
            p = os.path.join(root, f)
            out[os.path.relpath(p, d)] = hashlib.sha256(open(p, "rb").read()).hexdigest()
    return out


bin_ = sys.argv[1]
mode = sys.argv[2] if len(sys.argv) > 2 else "all"
if mode == "all":
    groups = collections.defaultdict(list)
    contents = {}
    for root, dirs, _ in os.walk(bin_):
        for d in list(dirs):
            if d.endswith("_flutter_assets"):
                t = tree(os.path.join(root, d))
                k = hashlib.sha256(repr(sorted(t.items())).encode()).hexdigest()[:12]
                groups[k].append(os.path.relpath(os.path.join(root, d), bin_))
                contents[k] = t
                dirs.remove(d)
    for k, v in sorted(groups.items(), key=lambda x: -len(x[1])):
        print("tree", k, "used by", len(v))
        for f, h in sorted(contents[k].items()):
            print("   ", h[:16], f)
else:
    for d in sys.argv[2:]:
        t = tree(os.path.join(bin_, d))
        print(d, hashlib.sha256(repr(sorted(t.items())).encode()).hexdigest()[:12])
        for f, h in sorted(t.items()):
            print("   ", h[:16], f)

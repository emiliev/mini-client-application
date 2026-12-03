"""Collect the Bazel codegen outputs (committable ones) of an output base into a reference tree.
usage: collect_ref.py <output_base> <codegen-outputs.txt> <dest>
Checks every configuration that holds a file agrees on its bytes."""
import hashlib, os, re, shutil, sys
ob, lst, dest = sys.argv[1:4]
bo = os.path.join(ob, "execroot", "_main", "bazel-out")
cfgs = sorted(d for d in os.listdir(bo) if os.path.isdir(os.path.join(bo, d, "bin")))
rels = [l.strip() for l in open(lst) if l.strip() and not re.search(r"\.(json|part)$", l.strip())]
# bdd mains are FileWrite outputs, add them
for root, dns, files in os.walk(os.path.join(bo, "darwin_arm64-fastbuild", "bin")):
    dns[:] = [d for d in dns if not d.endswith(".runfiles")]
    for f in files:
        if f == "bdd_test_main.dart" and not re.search(r"\.(proj|stage)/", root):
            rels.append(os.path.relpath(os.path.join(root, f), os.path.join(bo, "darwin_arm64-fastbuild", "bin")))
rels = sorted(set(rels))
bad = 0
for rel in rels:
    hs = {}
    for c in cfgs:
        p = os.path.join(bo, c, "bin", rel)
        if os.path.isfile(p):
            hs[c] = hashlib.sha256(open(p, "rb").read()).hexdigest()
    if not hs:
        print("MISSING", rel); bad = 1; continue
    if len(set(hs.values())) > 1:
        print("CONFIGS DISAGREE", rel, hs); bad = 1
    c = sorted(hs)[0]
    os.makedirs(os.path.dirname(os.path.join(dest, rel)), exist_ok=True)
    shutil.copyfile(os.path.join(bo, c, "bin", rel), os.path.join(dest, rel))
print("collected", len(rels), "files", "bad" if bad else "ok")
sys.exit(bad)

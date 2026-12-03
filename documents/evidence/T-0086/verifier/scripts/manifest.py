"""manifest.py <output_base> <worktree> <out.json>: sha256 of every regular first-party file
under bazel-out/*/{bin,testlogs} (not bin/external, not *.runfiles), with the output base and
worktree paths normalised. Symlinks are listed separately."""
import hashlib, json, os, sys
ob, wt, out = sys.argv[1:4]
bo = os.path.join(ob, "execroot", "_main", "bazel-out")
real_ob = os.path.realpath(ob).encode(); wtb = os.path.realpath(wt).encode()
files, links = {}, []
for cfg in sorted(os.listdir(bo)):
    for top in ("bin", "testlogs"):
        base = os.path.join(bo, cfg, top)
        if not os.path.isdir(base): continue
        for root, dns, fns in os.walk(base):
            rel_root = os.path.relpath(root, base)
            if top == "bin" and rel_root == ".":
                dns[:] = [d for d in dns if d != "external"]
            dns[:] = [d for d in dns if not d.endswith(".runfiles")]
            for f in fns:
                pth = os.path.join(root, f)
                key = f"{cfg}/{top}/{os.path.relpath(pth, base)}"
                if os.path.islink(pth): links.append(key); continue
                if not os.path.isfile(pth): continue
                data = open(pth, "rb").read()
                norm = data
                for a in (real_ob, ob.encode()): norm = norm.replace(a, b"<OB>")
                for a in (wtb, wt.encode()): norm = norm.replace(a, b"<WT>")
                files[key] = [hashlib.sha256(data).hexdigest(), hashlib.sha256(norm).hexdigest(), len(data)]
json.dump({"files": files, "symlinks": links}, open(out, "w"))
print(out, "files", len(files), "symlinks", len(links))

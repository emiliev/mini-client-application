"""ref.py <base_output_base> <tree> : compare the committed generated files of <tree> with the
Bazel codegen outputs in the base output base (bazel-out/<cfg>/bin/<path>, regular files only,
not under *.stage / *.proj / pkg_roots / summary_root / runfiles directories)."""
import hashlib, os, re, subprocess, sys
ob, tree = sys.argv[1:3]
bo = os.path.join(ob, "execroot", "_main", "bazel-out")
PAT = [r"(^|/)[^/]*\.g\.dart$", r"(^|/)[^/]*\.freezed\.dart$", r"^lib/src/di/[^/]*\.config\.dart$",
       r"^lib/src/l10n/[^/]*_l10n[^/]*\.dart$", r"^test/feature/[^/]*_test\.dart$", r"^test/feature/bdd_test_main\.dart$"]
# package dirs = dirs with pubspec.yaml under the tree (tracked)
files = subprocess.run(["git", "-C", tree, "ls-files"], capture_output=True, text=True).stdout.split()
pkgs = sorted({os.path.dirname(f) for f in files if f.endswith("/pubspec.yaml") and not f.startswith(("tool/mcgen/bricks", "documents/"))})
def gen(path):
    for pk in pkgs:
        if path.startswith(pk + "/"):
            rel = path[len(pk) + 1:]
            return any(re.search(p, rel) for p in PAT)
    return False
committed = sorted(f for f in files if f.endswith(".dart") and gen(f))
skip = re.compile(r"(\.stage|\.proj|pkg_roots\.[0-9a-f]+|summary_root|\.runfiles|_bdd_main_src|/external)(/|$)")
bazel = {}
cfgs = sorted(c for c in os.listdir(bo) if os.path.isdir(os.path.join(bo, c, "bin")))
for c in cfgs:
    base = os.path.join(bo, c, "bin")
    for root, dns, fns in os.walk(base):
        r = os.path.relpath(root, base)
        if r == "external" or skip.search("/" + r):
            dns[:] = []; continue
        for f in fns:
            pth = os.path.join(root, f)
            rel = os.path.normpath(os.path.join(r, f))
            if os.path.islink(pth) or not rel.endswith(".dart") or not gen(rel): continue
            bazel.setdefault(rel, {})[c] = hashlib.sha256(open(pth, "rb").read()).hexdigest()
eq = differ = 0; out = []
for f in committed:
    h = hashlib.sha256(open(os.path.join(tree, f), "rb").read()).hexdigest()
    hs = bazel.get(f)
    if not hs: out.append(f"NO_BAZEL_OUTPUT {f}"); continue
    if len(set(hs.values())) > 1: out.append(f"CONFIGS_DISAGREE {f} {hs}")
    if h in hs.values(): eq += 1; out.append(f"EQUAL {f}")
    else: differ += 1; out.append(f"DIFFER {f}")
for f in sorted(set(bazel) - set(committed)):
    out.append(f"BAZEL_ONLY {f} {sorted(bazel[f])}")
print("\n".join(out))
print(f"SUMMARY committed={len(committed)} bazel_outputs={len(bazel)} equal={eq} differ={differ} "
      f"no_bazel_output={sum(1 for o in out if o.startswith('NO_BAZEL'))} bazel_only={sum(1 for o in out if o.startswith('BAZEL_ONLY'))}")

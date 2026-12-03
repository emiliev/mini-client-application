"""missing.py <tree>: every generator input has its committed output."""
import os, re, subprocess, sys, glob
tree = sys.argv[1]
files = set(subprocess.run(["git", "-C", tree, "ls-files"], capture_output=True, text=True).stdout.split())
bad = []; n = {"part": 0, "feature": 0, "main": 0, "arb": 0, "init": 0, "route": 0}
for f in sorted(files):
    if f.startswith(("documents/", "tool/mcgen/bricks/", "tool/mcgen/test/fixtures/")): continue
    if f.endswith(".dart") and not re.search(r"\.(g|freezed)\.dart$", f):
        t = open(os.path.join(tree, f), encoding="utf-8", errors="replace").read()
        for m in re.finditer(r"^part\s+'([^']+\.(?:g|freezed)\.dart)';", t, re.M):
            n["part"] += 1
            tgt = os.path.normpath(os.path.join(os.path.dirname(f), m.group(1)))
            if tgt not in files: bad.append(f"MISSING part {tgt} (from {f})")
        if "@TypedGoRoute" in t or "@TypedShellRoute" in t: n["route"] += 1
        if re.search(r"@InjectableInit\b", t) and "/lib/" in f:
            n["init"] += 1
            stem = os.path.basename(f)[:-5]
            cfg = os.path.join(os.path.dirname(f), stem + ".config.dart")
            if cfg not in files: bad.append(f"MISSING injectable config {cfg} (from {f})")
            if "/lib/src/di/" not in "/" + f: bad.append(f"INIT outside lib/src/di: {f}")
    if f.endswith(".feature") and "/test/feature/" in f and f.count("/test/feature/") == 1 and "/" not in f.split("/test/feature/")[1]:
        n["feature"] += 1
        t = f[:-8] + "_test.dart"
        if t not in files: bad.append(f"MISSING bdd test {t}")
        main = os.path.join(os.path.dirname(f), "bdd_test_main.dart")
        if main not in files: bad.append(f"MISSING suite main {main}")
    if f.endswith("/l10n.gen.yaml"):
        pk = os.path.dirname(f); n["arb"] += 1
        y = open(os.path.join(tree, f)).read()
        out = re.search(r"^output-localization-file:\s*(\S+)", y, re.M).group(1)
        od = re.search(r"^output-dir:\s*(\S+)", y, re.M).group(1)
        ad = re.search(r"^arb-dir:\s*(\S+)", y, re.M).group(1)
        arbs = sorted(x for x in files if x.startswith(f"{pk}/{ad}/") and x.endswith(".arb"))
        if f"{pk}/{od}/{out}" not in files: bad.append(f"MISSING l10n {pk}/{od}/{out}")
        for a in arbs:
            loc = re.search(r"_([a-zA-Z_]+)\.arb$", a).group(1).split("_", 1)[-1] if False else None
        locs = sorted({re.sub(r"^.*?_([a-z]{2}(?:_[A-Za-z]+)?)\.arb$", r"\1", os.path.basename(a)) for a in arbs})
        for l in locs:
            p = f"{pk}/{od}/{out[:-5]}_{l.split('_')[0]}.dart"
            if p not in files: bad.append(f"MISSING l10n locale {p} (arbs {locs})")
    if os.path.basename(f) == "l10n.yaml" and not f.startswith("tool/"): bad.append(f"l10n.yaml present: {f}")
print(n); print("\n".join(bad) or "no missing output")

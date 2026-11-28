"""Correctness oracles, quick (T-0082; plan 04 §8). Offline analysis of logs the runner kept.

O1 (cache across clones): B's JSON exec log against A's. Every cacheable spawn in B should be a disk-cache
hit. Each miss is paired with A's twin (mnemonic, label, outputs with the config segment stripped) and
classified by what differs: argv, environment, or inputs. A differing input is followed back to the
spawn in B that produced it, until a root cause: a non-deterministic producer (same inputs, other
bytes), a source or external file that differs between the clones, or an argv/env leak.

O4 (determinism): two clean builds in different output bases; every first-party output file compared
byte for byte, app bundles with code signatures stripped.

  python3 -I tool/perf/oracles.py o1 A_EXEC B_EXEC
  python3 -I tool/perf/oracles.py o4 MANIFEST_1 MANIFEST_2 [--bundles DIR1 DIR2]
"""
import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import buildstats  # noqa: E402

S = buildstats.strip_config


def key_of(sp):
    return (sp.get("mnemonic", ""), sp.get("targetLabel", ""),
            tuple(sorted(S(o) for o in sp.get("listedOutputs", []))))


def cacheable(sp):
    return bool(sp.get("cacheable", True)) and bool(sp.get("remotable", True))


def _detail(sp):
    return {"argv": list(sp.get("commandArgs", [])),
            "env": {e.get("name"): e.get("value") for e in sp.get("environmentVariables", [])},
            "inputs": {S(i.get("path", "")): (i.get("digest") or {}).get("hash", "")
                       for i in sp.get("inputs", [])},
            "outputs": {S(o.get("path", "")): (o.get("digest") or {}).get("hash", "")
                        for o in sp.get("actualOutputs", [])},
            "hit": bool(sp.get("cacheHit", False))}


def load_side(path, wanted=None, want_all_executed=False):
    """Index one log: per key the small record; full detail for `wanted` keys (and, with
    want_all_executed, for every executed spawn); output path -> producing key."""
    small, detail, produced_by = {}, {}, {}
    for sp in buildstats.iter_spawns(path):
        k = key_of(sp)
        hit = bool(sp.get("cacheHit", False))
        small[k] = {"hit": hit, "cacheable": cacheable(sp)}
        for o in sp.get("listedOutputs", []):
            produced_by[S(o)] = k
        if (wanted is not None and k in wanted) or (want_all_executed and not hit):
            detail[k] = _detail(sp)
    return small, detail, produced_by


def _first_diff(a, b, limit=5):
    keys = sorted(set(a) | set(b))
    return [(k, a.get(k), b.get(k)) for k in keys if a.get(k) != b.get(k)][:limit]


def scrub(s, roots):
    """Replace the clones' roots and home in a string with placeholders (no personal paths)."""
    if not isinstance(s, str):
        return s
    # Longest root first, so a root that contains another (`/private/tmp/x` and `/tmp/x`) is
    # replaced whole.
    for name, r in sorted(roots, key=lambda nr: -len(nr[1] or "")):
        if r:
            s = s.replace(r, name)
    home = os.path.expanduser("~")
    return s.replace(home, "$HOME")


def classify_miss(k, da, db, prod_b, seen=None, depth=0):
    """Root cause of one miss. da/db: detail dicts of A and B; prod_b: output path -> key in B."""
    seen = seen or set()
    if k in seen or depth > 12:
        return ("cycle-or-depth", k[0] + " " + k[1])
    seen.add(k)
    a, b = da.get(k), db.get(k)
    if a is None:
        return ("no twin in A", k[0] + " " + k[1])
    if b is None:
        return ("no detail in B", k[0] + " " + k[1])
    if a["argv"] != b["argv"]:
        diff = [(x, y) for x, y in zip(a["argv"], b["argv"]) if x != y][:2]
        if len(a["argv"]) != len(b["argv"]):
            diff.append(("len %d" % len(a["argv"]), "len %d" % len(b["argv"])))
        return ("argv differs", "%s %s: %s" % (k[0], k[1], diff))
    if a["env"] != b["env"]:
        return ("env differs", "%s %s: %s" % (k[0], k[1], sorted(
            n for n in set(a["env"]) | set(b["env"]) if a["env"].get(n) != b["env"].get(n))))
    diffs = _first_diff(a["inputs"], b["inputs"], limit=50)
    if not diffs:
        return ("inputs identical (platform or key leak)", k[0] + " " + k[1])
    for path, _ha, _hb in diffs:
        pk = prod_b.get(path)
        if pk is None:
            continue
        pa, pb = da.get(pk), db.get(pk)
        if pa and pb and pa["inputs"] == pb["inputs"] and pa["argv"] == pb["argv"] \
                and pa["env"] == pb["env"]:
            return ("non-deterministic producer", "%s %s -> %s" % (pk[0], pk[1], path))
        if pa and pb:
            return classify_miss(pk, da, db, prod_b, seen, depth + 1)
    path = diffs[0][0]
    return ("source or external input differs", path)


def o1(a_log, b_log, roots=()):
    small_b, det_b, prod_b = load_side(b_log, want_all_executed=True)
    miss = {k for k, v in small_b.items() if v["cacheable"] and not v["hit"]}
    small_a, det_a, _prod_a = load_side(a_log, wanted=set(det_b))
    n_cacheable = sum(1 for v in small_b.values() if v["cacheable"])
    n_hits = sum(1 for v in small_b.values() if v["cacheable"] and v["hit"])
    uncacheable = {}
    for k, v in small_b.items():
        if not v["cacheable"]:
            uncacheable[k[0]] = uncacheable.get(k[0], 0) + 1
    causes, examples = {}, {}
    by_mnem = {}
    for k in sorted(miss):
        c, detail = classify_miss(k, det_a, det_b, prod_b)
        causes[c] = causes.get(c, 0) + 1
        examples.setdefault(c, [])
        if len(examples[c]) < 6:
            examples[c].append(scrub(detail, roots))
        by_mnem[k[0]] = by_mnem.get(k[0], 0) + 1
    return {"spawns_b": len(small_b), "cacheable_b": n_cacheable, "hits_b": n_hits,
            "misses_b": len(miss), "hit_rate": round(n_hits / n_cacheable, 5) if n_cacheable else None,
            "miss_by_mnemonic": dict(sorted(by_mnem.items(), key=lambda x: -x[1])),
            "root_causes": causes, "examples": examples, "uncacheable_by_mnemonic": uncacheable,
            "spawns_a": len(small_a)}


# --- O4 ------------------------------------------------------------------------------------------
def is_macho(data):
    return data[:4] in (b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe", b"\xca\xfe\xba\xbe", b"\xfe\xed\xfa\xcf")


def strip_hash(data, tmpdir):
    """SHA-256 of a Mach-O with its code signature removed (on a copy), else of the bytes."""
    if not is_macho(data):
        return hashlib.sha256(data).hexdigest()
    p = os.path.join(tmpdir, "bin")
    with open(p, "wb") as f:
        f.write(data)
    subprocess.run(["/usr/bin/codesign", "--remove-signature", p], capture_output=True)
    with open(p, "rb") as f:
        h = hashlib.sha256(f.read()).hexdigest()
    os.remove(p)
    return h


def bundle_hashes(path):
    """name -> hash of every file in an .ipa (zip) or a bundle directory, _CodeSignature excluded and
    Mach-O signatures stripped."""
    out = {}
    tmp = tempfile.mkdtemp(prefix="mc-t0082-o4-")
    try:
        if os.path.isfile(path) and zipfile.is_zipfile(path):
            with zipfile.ZipFile(path) as z:
                for n in z.namelist():
                    if n.endswith("/") or "/_CodeSignature/" in n:
                        continue
                    out[n] = strip_hash(z.read(n), tmp)
        elif os.path.isdir(path):
            for dp, _dns, fns in os.walk(path):
                for fn in fns:
                    p = os.path.join(dp, fn)
                    rel = os.path.relpath(p, path)
                    if "_CodeSignature" in rel.split(os.sep) or os.path.islink(p):
                        continue
                    with open(p, "rb") as f:
                        out[rel] = strip_hash(f.read(), tmp)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    return out


def o4(m1, m2, bundles1=(), bundles2=()):
    """Compare two output manifests (path -> sha256), then app bundles with signatures stripped."""
    common = sorted(set(m1) & set(m2))
    differ = [p for p in common if m1[p] != m2[p]]
    res = {"compared": len(common), "differing": len(differ), "differing_files": differ[:200],
           "only_in_1": sorted(set(m1) - set(m2))[:50], "only_in_2": sorted(set(m2) - set(m1))[:50]}
    bres = {}
    names1 = sorted(os.path.basename(x) for x in bundles1)
    names2 = sorted(os.path.basename(x) for x in bundles2)
    res["bundle_sets_match"] = names1 == names2
    for b1 in bundles1:
        name = os.path.basename(b1)
        b2 = [x for x in bundles2 if os.path.basename(x) == name]
        if not b2:
            continue
        h1, h2 = bundle_hashes(b1), bundle_hashes(b2[0])
        dif = sorted(n for n in set(h1) & set(h2) if h1[n] != h2[n])
        bres[name] = {"entries": len(set(h1) & set(h2)), "differing_after_strip": dif[:100],
                      "only_in_one": sorted(set(h1) ^ set(h2))[:50]}
    res["bundles"] = bres
    # A raw difference explained by signatures only is not a determinism failure.
    explained = set()
    for name, br in bres.items():
        if not br["differing_after_strip"] and not br["only_in_one"]:
            explained |= {p for p in differ if name.split("__", 1)[-1] in p}
    res["differing_unexplained"] = [p for p in differ if p not in explained][:200]
    # Issue 7: identical means the same file sets too, not only equal bytes where both have a file.
    res["identical"] = (not res["differing_unexplained"] and not res["only_in_1"]
                        and not res["only_in_2"] and res["bundle_sets_match"]
                        and not any(br["differing_after_strip"] or br["only_in_one"]
                                    for br in bres.values()))
    return res


def main(argv=None):
    ap = argparse.ArgumentParser(prog="oracles.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("o1")
    a.add_argument("a")
    a.add_argument("b")
    b = sub.add_parser("o4")
    b.add_argument("m1")
    b.add_argument("m2")
    b.add_argument("--bundles", nargs=2, default=None)
    ns = ap.parse_args(argv)
    if ns.cmd == "o1":
        print(json.dumps(o1(ns.a, ns.b), indent=1))
        return 0
    with open(ns.m1) as f:
        m1 = json.load(f)
    with open(ns.m2) as f:
        m2 = json.load(f)
    b1 = b2 = ()
    if ns.bundles:
        b1 = [os.path.join(ns.bundles[0], x) for x in os.listdir(ns.bundles[0])]
        b2 = [os.path.join(ns.bundles[1], x) for x in os.listdir(ns.bundles[1])]
    print(json.dumps(o4(m1, m2, b1, b2), indent=1))
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Verifier O4: hash every regular file under bazel-out/*/bin and bazel-out/*/testlogs that is
first-party (not under bin/external/), on two output bases, and diff. Usage:
  o4.py <ob1> <ob2> <out.json> <workspace1> <workspace2>
Only the staged-project layouts are set aside (reported separately, never silently dropped).
Runfiles manifests are compared with the output-base and workspace roots replaced by tags;
test.cache_status files (Bazel test-cache protos embedding the output-base path) are counted, not compared."""
import hashlib, json, os, re, sys

STAGED = re.compile(r"\.dart_analyze(\.[^/]+)?\.(proj|extpkgs|scratch)/|\.dart_analyze_pkg/")
SKIPPED = {}


def walk(ob, ws):
    root = os.path.join(ob, "execroot", "_main", "bazel-out")
    out = {}
    skipped = 0
    for cfg in sorted(os.listdir(root)):
        for kind in ("bin", "testlogs"):
            base = os.path.join(root, cfg, kind)
            for dp, dns, fns in os.walk(base):
                rel_dir = os.path.relpath(dp, root)
                if rel_dir.startswith(os.path.join(cfg, "bin", "external")):
                    dns[:] = []
                    continue
                dns[:] = [d for d in dns if not d.endswith(".runfiles")]
                for fn in fns:
                    p = os.path.join(dp, fn)
                    if os.path.islink(p) or not os.path.isfile(p):
                        continue
                    if fn == "test.cache_status":
                        skipped += 1
                        continue
                    with open(p, "rb") as f:
                        data = f.read()
                    if fn.endswith(".runfiles_manifest"):
                        for rp, tag in ((ob, b"<OB>"), (ws, b"<WS>")):
                            data = data.replace(os.path.realpath(rp).encode(), tag).replace(rp.encode(), tag)
                    out[os.path.relpath(p, root)] = hashlib.sha256(data).hexdigest()
    SKIPPED[ob] = skipped
    return out


def main():
    a, b, dst, wa, wb = sys.argv[1:6]
    m1, m2 = walk(a, wa), walk(b, wb)
    res = {"files_1": len(m1), "files_2": len(m2), "test_cache_status_skipped": [SKIPPED[a], SKIPPED[b]]}
    for label, keep in (("first_party_outputs", lambda k: not STAGED.search(k)), ("staged_layout", lambda k: bool(STAGED.search(k)))):
        k1 = {k for k in m1 if keep(k)}
        k2 = {k for k in m2 if keep(k)}
        common = sorted(k1 & k2)
        diff = [k for k in common if m1[k] != m2[k]]
        res[label] = {
            "compared": len(common),
            "differing": len(diff),
            "differing_files": diff,
            "only_in_1": len(k1 - k2),
            "only_in_2": len(k2 - k1),
            "only_in_1_sample": sorted(k1 - k2)[:60],
            "only_in_2_sample": sorted(k2 - k1)[:60],
        }
    fp = res["first_party_outputs"]
    res["verdict"] = "IDENTICAL" if fp["compared"] > 0 and fp["differing"] == 0 and fp["only_in_1"] == 0 and fp["only_in_2"] == 0 else "DIFFERENT"
    with open(dst, "w") as f:
        json.dump(res, f, indent=1)
    print(json.dumps({k: (v if not isinstance(v, dict) else {x: v[x] for x in ("compared", "differing", "only_in_1", "only_in_2")}) for k, v in res.items()}))
    return 0 if res["verdict"] == "IDENTICAL" else 1


if __name__ == "__main__":
    sys.exit(main())

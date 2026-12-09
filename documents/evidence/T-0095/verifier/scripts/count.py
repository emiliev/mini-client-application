"""count.py EXECLOG [BEP]: spawns by mnemonic from a JSON exec log; test labels executed from BEP."""
import collections, json, sys

DEC = json.JSONDecoder()


def objs(path):
    buf = open(path).read()
    i, n = 0, len(buf)
    while True:
        while i < n and buf[i].isspace():
            i += 1
        if i >= n:
            return
        o, i = DEC.raw_decode(buf, i)
        yield o


def main():
    by = collections.Counter()
    hits = 0
    test_labels = set()
    fa_labels = set()
    for sp in objs(sys.argv[1]):
        m = sp.get("mnemonic", "")
        by[m] += 1
        if sp.get("cacheHit") or sp.get("remoteCacheHit"):
            hits += 1
        if m == "TestRunner":
            test_labels.add(sp.get("targetLabel", ""))
        if m == "FlutterAssets":
            fa_labels.add(sp.get("targetLabel", ""))
    out = {"total": sum(by.values()), "cache_hits": hits, "by_mnemonic": dict(sorted(by.items())),
           "testrunner_labels": sorted(test_labels), "flutterassets_labels": sorted(fa_labels)}
    if len(sys.argv) > 2:
        st = collections.Counter()
        executed = set()
        for ev in objs(sys.argv[2]):
            ts = ev.get("id", {}).get("testSummary")
            if ts:
                s = ev.get("testSummary", {})
                st[s.get("overallStatus", "?")] += 1
            tr = ev.get("id", {}).get("testResult")
            if tr:
                r = ev.get("testResult", {})
                if not r.get("cachedLocally") and not r.get("executionInfo", {}).get("cachedRemotely"):
                    executed.add(tr.get("label"))
        out["bep_test_summary_status"] = dict(st)
        out["bep_executed_tests"] = sorted(executed)
    json.dump(out, sys.stdout, indent=1)


main()

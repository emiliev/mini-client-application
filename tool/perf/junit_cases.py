"""The test-case set of a `bazel test` run, and the comparison of two (T-0094; T-0091 gate (a)'s rule).

  python3 -I tool/perf/junit_cases.py collect OUTPUT_BASE > cases.tsv
  python3 -I tool/perf/junit_cases.py compare BEFORE.tsv AFTER.tsv

`collect` reads every `test.xml` under every `bazel-out/*/testlogs` directory of the output base
(the Flutter tests' and the pure-Dart tests' configurations both; reading only the first directory
misses 157 targets, T-0091 D2) and prints one line per JUnit case: target, case name, status
(`pass`, `fail`, `error`, `skipped`). `compare` exits 0 only when both sets are identical and every
case passes, and prints what differs.
"""
import glob
import os
import sys
import xml.etree.ElementTree as ET


def target_of(xml_path, testlogs):
    """bazel-out/<cfg>/testlogs/a/b/t/test.xml -> //a/b:t (sharded: …/t/shard_1_of_2/test.xml)."""
    rel = os.path.relpath(os.path.dirname(xml_path), testlogs).split(os.sep)
    if rel and rel[-1].startswith("shard_"):
        rel = rel[:-1]
    return "//%s:%s" % ("/".join(rel[:-1]), rel[-1])


def cases_of(xml_path):
    root = ET.parse(xml_path).getroot()
    out = []
    for tc in root.iter("testcase"):
        name = ((tc.get("classname") or "") + " " + (tc.get("name") or "")).strip()
        status = "pass"
        for child, st in (("failure", "fail"), ("error", "error"), ("skipped", "skipped")):
            if tc.find(child) is not None:
                status = st
                break
        out.append((name, status))
    return out


def collect(output_base):
    rows = set()
    for testlogs in glob.glob(os.path.join(output_base, "execroot", "_main", "bazel-out", "*", "testlogs")):
        for dp, _dns, fns in os.walk(testlogs):
            if "test.xml" in fns:
                p = os.path.join(dp, "test.xml")
                t = target_of(p, testlogs)
                for name, st in cases_of(p):
                    rows.add((t, name, st))
    return sorted(rows)


def read(path):
    with open(path) as f:
        return {tuple(ln.rstrip("\n").split("\t")) for ln in f if ln.strip()}


def compare(before, after):
    gone, new = sorted(before - after), sorted(after - before)
    not_passing = sorted(r for r in after if r[2] != "pass")
    return {"before": len(before), "after": len(after),
            "targets_before": len({r[0] for r in before}), "targets_after": len({r[0] for r in after}),
            "only_before": gone, "only_after": new, "not_passing": not_passing,
            "identical": not gone and not new, "ok": not gone and not new and not not_passing}


def main(argv):
    if len(argv) == 3 and argv[1] == "collect":
        for r in collect(argv[2]):
            print("\t".join(r))
        return 0
    if len(argv) == 4 and argv[1] == "compare":
        res = compare(read(argv[2]), read(argv[3]))
        print("cases %d -> %d, targets %d -> %d, identical: %s, all pass: %s" % (
            res["before"], res["after"], res["targets_before"], res["targets_after"], res["identical"],
            not res["not_passing"]))
        for key in ("only_before", "only_after", "not_passing"):
            for r in res[key][:50]:
                print("%s\t%s" % (key, "\t".join(r)))
        return 0 if res["ok"] else 1
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))

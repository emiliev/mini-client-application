"""Check the sampler's class table against the processes a build really starts (T-0089 item 6).

  python3 -I tool/perf/classes_check.py RUN_DIR [--classes tool/perf/classes_v2.json] [--limit 0.05]

For every measured build in RUN_DIR (each `stats.json` with its `samples.csv.gz`), the tree's
Σfootprint at its peak sample is split by class, re-classified with the given table from the argv
the runner kept (`top_processes`, and the samples' pid → class for the rest). It reports, per cell
and overall, the share of peak bytes in `other` (plan: at most `--limit`, 5 %), the processes that
land in `other` with their argv, and classes that matched no process (dead patterns, such as the
codegen class after ADR-0019). Exit 1 when a cell is over the limit. Reads files only; no Bazel.
"""
import argparse
import csv
import gzip
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import sampler as samplermod  # noqa: E402


def cells(run_dir):
    for dp, _dns, fns in os.walk(run_dir):
        if "stats.json" in fns and "samples.csv.gz" in fns:
            yield dp


def refine(old, new):
    """The class to report when a table re-classifies a process the sampler classified as `old`.
    The sampler matched the full argv; the kept one is cut at 1,200 characters and can lose the
    pattern. So a re-classification only refines: it never moves a process from a specific class
    into a catch-all (`other`, `dart_other`), and never from `dart_other` into `other`."""
    catch = samplermod.CATCH_ALL
    if new == "other":
        return old
    if new in catch and old not in catch:
        return old
    return new


def peak_split(cell_dir, classes, reclassify_all=False):
    """{class: Σfootprint at the tree's peak sample}, re-classified with `classes` where the argv
    is known (top_processes), plus the argv of every `other` process at the peak."""
    with open(os.path.join(cell_dir, "stats.json")) as f:
        st = json.load(f)
    peaks_path = os.path.join(cell_dir, "peaks.json")
    extra = []
    if os.path.exists(peaks_path):
        with open(peaks_path) as f:
            extra = json.load(f).get("other_processes", [])
    kept = {}  # pid -> {incarnation key: (argv, t_first, t_last)}
    for p in st.get("top_processes", []) + extra:
        key = p.get("start", ("argv", p.get("argv", "")))
        kept.setdefault(p["pid"], {})[key] = (p.get("argv", ""), p.get("t_first"), p.get("t_last"))

    def argv_at(pid, t):
        """The argv of the incarnation of `pid` alive at sample time `t`, or None. A pid reused by
        another process is matched by the incarnations' sample windows; a run recorded without
        windows gives an argv only when its pid was a single incarnation (review, step 0)."""
        incs = list(kept.get(pid, {}).values())
        if not incs:
            return None
        alive = [a for a, t0, t1 in incs if t0 is not None and t1 is not None and t0 <= t <= t1]
        if len(alive) == 1:
            return alive[0]
        if len(incs) == 1 and incs[0][1] is None:
            return incs[0][0]
        return None
    per_t = {}
    with gzip.open(os.path.join(cell_dir, "samples.csv.gz"), "rt") as f:
        for row in csv.DictReader(f):
            per_t.setdefault(row["t"], []).append((int(row["pid"]), row["class"], int(row["footprint"])))
    if not per_t:
        return None
    t_peak = max(per_t, key=lambda t: sum(fp for _p, _c, fp in per_t[t]))
    split, other, used = {}, [], set()
    for pid, cls, fp in per_t[t_peak]:
        a = argv_at(pid, float(t_peak))
        if (cls == "other" or reclassify_all) and a is not None:
            cls = refine(cls, samplermod.classify(a, classes))
        split[cls] = split.get(cls, 0) + fp
        used.add(cls)
        if cls == "other":
            other.append({"pid": pid, "footprint": fp, "argv": (a or "(argv not kept)")[:200]})
    return {"cell": os.path.relpath(cell_dir), "build": st.get("build"), "peak": sum(split.values()),
            "split": split, "other": sorted(other, key=lambda o: -o["footprint"])[:10], "used": used}


def check(run_dir, classes, limit=0.05, reclassify_all=False):
    """`reclassify_all`: apply `classes` to every process whose argv was kept (1,200 characters
    since T-0089), not only to what the sampler left in `other`: how a new table would split a run
    recorded with an older one."""
    rows = [r for r in (peak_split(c, classes, reclassify_all) for c in sorted(cells(run_dir)))
            if r and r["peak"]]
    used = set()
    for r in rows:
        used |= r["used"]
    worst = max(rows, key=lambda r: r["split"].get("other", 0) / r["peak"], default=None)
    tot_peak = sum(r["peak"] for r in rows)
    tot_other = sum(r["split"].get("other", 0) for r in rows)
    over = [r for r in rows if r["split"].get("other", 0) / r["peak"] > limit]
    return {"cells": len(rows), "other_share_overall": round(tot_other / tot_peak, 4) if tot_peak else None,
            "worst": {"cell": worst["cell"], "share": round(worst["split"].get("other", 0) / worst["peak"], 4),
                      "other": worst["other"]} if worst else None,
            "over_limit": [{"cell": r["cell"], "share": round(r["split"].get("other", 0) / r["peak"], 4),
                            "other": r["other"][:5]} for r in over],
            "unused_classes": sorted({c for c, _p in classes} - used),
            "limit": limit}


def main(argv=None):
    ap = argparse.ArgumentParser(prog="classes_check.py")
    ap.add_argument("run_dir")
    ap.add_argument("--classes", default=os.path.join(HERE, "classes_v2.json"))
    ap.add_argument("--limit", type=float, default=0.05)
    ap.add_argument("--reclassify-all", action="store_true",
                    help="apply the table to every process with a kept argv")
    a = ap.parse_args(argv)
    res = check(a.run_dir, samplermod.load_classes(a.classes), a.limit, a.reclassify_all)
    print(json.dumps(res, indent=1))
    return 1 if res["over_limit"] else 0


if __name__ == "__main__":
    sys.exit(main())

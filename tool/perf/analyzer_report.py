"""T-0097: a lint/stock run's records as tables (questions 1, 2, 3 and 5). Python 3.9 stdlib.

    python3 -I tool/perf/analyzer_report.py RUN_DIR [--md OUT]

Per record of `results.jsonl`: executed spawns by mnemonic, the analysis targets that re-ran, the
tree's peak footprint by class, the critical path; for stock records the issues; the resident
snapshots; and, from each clean build's samples, the largest number of processes of each class
alive at once (the worker pools: the parallelism question). Timings are printed only for records
that are `timing_valid`.
"""
import argparse
import gzip
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

GIB = float(1 << 30)


def pool_sizes(samples_path):
    """{class: the most processes of that class alive in one sample} from the sampler's
    samples.csv.gz. For persistent workers this is the pool Bazel grew: with singleplex workers it
    bounds how many actions of those mnemonics ran at once. (The trace's action events include the
    time an action waits for a worker, so they overstate it.)"""
    import csv
    if not os.path.exists(samples_path):
        return {}
    per = {}
    with gzip.open(samples_path, "rt") as f:
        for r in csv.DictReader(f):
            c = per.setdefault(r["t"], {})
            c[r["class"]] = c.get(r["class"], 0) + 1
    out = {}
    for c in per.values():
        for k, n in c.items():
            out[k] = max(out.get(k, 0), n)
    return out


def analyze_targets(pairs):
    return sorted({lab for m, lab in pairs if m == "DartAnalyze"})


def gib(x):
    return "%.2f" % (x / GIB) if x else "-"


def rows(records, run_dir):
    out = []
    for r in records:
        st = r.get("stats")
        if not st:
            continue
        row = {"cell": r["cell"], "repeat": r.get("repeat"), "exit": st.get("exit"),
               "spawns": st.get("executed_spawns"), "peak": st.get("tree_peak_footprint"),
               "by_mnemonic": {m: v.get("executed", 0) for m, v in (st.get("exec_by_mnemonic") or {}).items()},
               "analyze_targets": analyze_targets(st.get("pairs_executed") or []),
               "class_peak": st.get("class_peak_footprint") or {},
               "issues": (st.get("issues") or {}).get("by_severity"),
               "timing_valid": r.get("timing_valid"),
               "wall": st.get("wall_s"), "cpu": st.get("cpu_s")}
        cp = st.get("critical_path") or {}
        row["critical_path"] = [(c[0], round(c[1] / 1000.0, 1)) for c in (cp.get("components") or [])[:4]]
        row["critical_path_s"] = round(cp.get("total_ms", 0) / 1000.0, 1) if cp else None
        if st.get("dir") and (r["cell"].endswith("warmclean") or "-C" in r["cell"]):
            row["concurrency"] = pool_sizes(os.path.join(run_dir, st["dir"], "samples.csv.gz"))
        out.append(row)
    return out


def render(run_dir):
    with open(os.path.join(run_dir, "results.jsonl")) as f:
        recs = [json.loads(ln) for ln in f if ln.strip()]
    L = ["# %s" % os.path.basename(run_dir.rstrip("/")), ""]
    timed = any(r.get("timing_valid") for r in recs if r.get("stats"))
    L += ["Timings: %s" % ("valid" if timed else "not reported (counts-only / shared machine)"), "",
          "| Cell | Exit | Spawns | DartAnalyze | Summary | Format | Kernel | Link | Peak GiB | Issues |",
          "|---|---|---|---|---|---|---|---|---|---|"]
    rs = rows(recs, run_dir)
    for x in rs:
        m = x["by_mnemonic"]
        L.append("| %s%s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
            x["cell"], "" if x["repeat"] in (None, 0) else " r%d" % x["repeat"], x["exit"],
            x["spawns"] if x["spawns"] is not None else "-", m.get("DartAnalyze", "-"),
            m.get("DartAnalyzerSummary", "-"), m.get("DartFormat", "-"), m.get("DartKernel", "-"),
            m.get("DartKernelLink", "-"), gib(x["peak"]),
            "/".join(str(x["issues"][k]) for k in ("error", "warning", "info")) if x["issues"] else "-"))
    L += ["", "## Analysis targets that re-ran, per edit", ""]
    for x in rs:
        if x["analyze_targets"] and len(x["analyze_targets"]) < 400:
            L.append("- **%s**: %d: %s" % (x["cell"], len(x["analyze_targets"]),
                                          ", ".join("`%s`" % t for t in x["analyze_targets"][:12]) +
                                          (" …" if len(x["analyze_targets"]) > 12 else "")))
    L += ["", "## Critical path and parallelism of the clean builds", ""]
    for x in rs:
        if "concurrency" in x:
            L.append("- **%s**: critical path %s s (%s); processes alive at once, by class: %s" % (
                x["cell"], x["critical_path_s"], "; ".join("%s %s s" % c for c in x["critical_path"]),
                ", ".join("%s %d" % kv for kv in sorted(x["concurrency"].items()))))
    L += ["", "## Peak footprint by class (GiB)", ""]
    for x in rs:
        if x["class_peak"] and ("warmclean" in x["cell"] or "-C" in x["cell"] or x["cell"].startswith("S")):
            L.append("- **%s**: %s" % (x["cell"], ", ".join(
                "%s %s" % (k, gib(v)) for k, v in sorted(x["class_peak"].items(), key=lambda kv: -kv[1])[:6])))
    L += ["", "## Resident after the build (idle server tree)", ""]
    for r in recs:
        res = r.get("resident") if isinstance(r.get("resident"), dict) and "by_class" in r.get("resident", {}) else None
        if res:
            L.append("- **%s**: %s GiB in %d processes: %s" % (
                r["cell"], gib(res["total_footprint"]), res["processes"], ", ".join(
                    "%s %d x (max %s, sum %s)" % (c, v["n"], gib(v["max"]), gib(v["sum"]))
                    for c, v in sorted(res["by_class"].items(), key=lambda kv: -kv[1]["sum"]))))
    if timed:
        L += ["", "## Timings", "", "| Cell | Wall s | CPU s |", "|---|---|---|"]
        L += ["| %s | %s | %s |" % (x["cell"], x["wall"], x["cpu"]) for x in rs if x["timing_valid"]]
    return "\n".join(L) + "\n"


def main(argv=None):
    ap = argparse.ArgumentParser(prog="analyzer_report.py")
    ap.add_argument("run_dir")
    ap.add_argument("--md", default=None)
    a = ap.parse_args(argv)
    md = render(a.run_dir)
    print(md)
    if a.md:
        with open(a.md, "w") as f:
            f.write(md)
    return 0


if __name__ == "__main__":
    sys.exit(main())

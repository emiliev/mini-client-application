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


def source_mode(exec_path, threshold=100):
    """(source-mode DartAnalyze actions, all DartAnalyze actions, their summed wall s, the source-mode share of it,
    [(label, staged pub .dart files)] of the source-mode ones) from an exec log (`.json` or `.json.gz`). An
    action that stages more than `threshold` `.dart` files of external packages (the SDK's own library files
    aside) is analysed over the sources of its closure instead of against summaries (T-0097, U-0014)."""
    import execlog
    if not os.path.exists(exec_path):
        return None
    opener = gzip.open if exec_path.endswith(".gz") else open
    with opener(exec_path, "rt") as f:
        objs = list(execlog.iter_json_objects(f))
    src, n, wall, wall_src = [], 0, 0.0, 0.0
    for sp in objs:
        if sp.get("mnemonic") not in ("DartAnalyze", "DartAnalyzeBig"):  # T-0098: the big pool (rules_dart 1.x)
            continue
        n += 1
        w = float((sp.get("metrics") or {}).get("executionWallTime", "0s").rstrip("s") or 0)
        wall += w
        ext = sum(1 for i in sp.get("inputs", []) if i["path"].endswith(".dart") and "external/" in i["path"]
                  and "dart-sdk/lib" not in i["path"] and "/lib/_" not in i["path"])
        if ext > threshold:
            src.append((sp.get("targetLabel", ""), ext))
            wall_src += w
    return len(src), n, round(wall, 1), (round(wall_src / wall, 3) if wall else None), sorted(src)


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
            sm = source_mode(os.path.join(run_dir, st["dir"], "exec.json.gz")) or \
                source_mode(os.path.join(run_dir, st["dir"], "exec.json"))
            if sm:
                row["source_mode"] = sm[:4]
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
    L += ["", "## DartAnalyze in source mode (the whole closure staged, no summaries)", ""]
    for x in rs:
        if x.get("source_mode"):
            k, n, w, share = x["source_mode"]
            L.append("- **%s**: %d of %d actions; %s of %s s of action time" % (
                x["cell"], k, n, "%.0f %%" % (100 * share) if share is not None else "-", w))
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

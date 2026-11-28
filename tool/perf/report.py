"""Run summary (T-0082; plan 04 §11.1-11.2): results.jsonl -> documents/perf/runs/<id>.{md,json}.

  python3 -I tool/perf/report.py RUN_DIR --out documents/perf/runs [--o1] [--o4] [--classify]

Only uncontaminated, non-smoke repeats are aggregated (discarded repeats are counted, never averaged).
Minimality (K4) intersects the resolved bounds with the actions the build kind demanded in the series'
own clean build, so an action the build never requests (e.g. analyzer summaries under B1) is not
counted as missing.
"""
import argparse
import collections
import hashlib
import json
import os
import re
import statistics
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import buildstats  # noqa: E402
import oracles  # noqa: E402
import run_matrix as rm  # noqa: E402

GiB = float(1 << 30)
MiB = float(1 << 20)

# Plan 04 §4 / §5.1 provisional S2 targets (seconds unless noted).
TARGETS = {
    ("B1", "C"): 480, ("B2", "C"): 600, ("B3", "C"): 720, ("B4", "C"): 480,
    ("B1", "N"): 1.0, ("B1", "NR"): 30, ("B2", "E01"): 180, ("B3", "E01"): 15, ("B4", "E01"): 5,
    ("B1", "E01"): 4, ("B1", "E02"): 6, ("B1", "E03"): 6, ("B1", "E04"): 60, ("B1", "E07"): 12,
    ("B1", "E09"): 5, ("B1", "E11"): 4, ("B3", "E13"): 15,
}
for b in ("B2", "B3", "B4"):
    TARGETS[(b, "N")] = 1.0
    TARGETS[(b, "NR")] = 30


def load(run_dir):
    recs = []
    with open(os.path.join(run_dir, "results.jsonl")) as f:
        for ln in f:
            ln = ln.strip()
            if ln:
                recs.append(json.loads(ln))
    with open(os.path.join(run_dir, "env.json")) as f:
        env = json.load(f)
    exp = None
    p = os.path.join(run_dir, "expected.json")
    if os.path.exists(p):
        with open(p) as f:
            exp = json.load(f)
    return recs, env, exp


def split_cell(cell):
    """'B1-D-E01' -> ('B1', 'D', 'E01')."""
    parts = cell.split("-")
    if len(parts) >= 3 and parts[0] in rm.BUILDS:
        return parts[0], parts[1], "-".join(parts[2:])
    return None, None, cell


def med(vals):
    v = [x for x in vals if x is not None]
    return statistics.median(v) if v else None


def fmt_s(v):
    if v is None:
        return "n/a"
    return "%.1f" % v if v >= 10 else "%.2f" % v


def fmt_gib(v):
    return "n/a" if v is None else "%.2f" % (v / GiB)


INCLUDE_CONTAMINATED = False  # --include-contaminated: smoke review only, never for a report


def is_counts(r, state):
    """Counts-only records: explicitly timing-invalid (`timing_valid: false`, written by the runner
    since the fix round), the older battery records (`counts_only`), and the E16 control, whose result
    is a spawn count. Their timings are never aggregated or reported."""
    return r.get("timing_valid") is False or bool(r.get("counts_only")) or state == "E16"


def cells_of(recs):
    """(build, arm, state, counts) -> kept records; plus discarded and failed counts."""
    cells = collections.OrderedDict()
    discarded = collections.Counter()
    extra = collections.defaultdict(list)
    for r in recs:
        b, arm, state = split_cell(r.get("cell", ""))
        if not b:
            continue
        if r.get("discarded"):
            discarded[(b, arm, state)] += 1
            continue
        if "stats" not in r:
            extra[(b, arm, state)].append(r)
            continue
        st = r["stats"]
        counts = is_counts(r, state)
        if st.get("exit") != 0 or st.get("exec_log_present") is False:
            discarded[(b, arm, state + " (failed build)")] += 1  # issue 3: never a valid record
            continue
        if st.get("contaminated") and not INCLUDE_CONTAMINATED and not counts:
            discarded[(b, arm, state)] += 1
            continue
        cells.setdefault((b, arm, state, counts), []).append(r)
    return cells, discarded, extra


def cell_dir(run_dir, r):
    """The raw-data directory of one record: the `dir` the runner stored in it, or, for records
    written before the fix round, the runner's layout (which a later re-run may have overwritten:
    callers verify the directory against the record)."""
    if (r.get("stats") or {}).get("dir"):
        return os.path.join(run_dir, r["stats"]["dir"])
    b, arm, state = split_cell(r["cell"])
    if state == "warmclean":
        return os.path.join(run_dir, b + "-" + arm, "warm", "clean")
    if state in ("N", "NR"):
        return os.path.join(run_dir, b + "-" + arm, "warm", state, "r%d" % r["repeat"])
    if state == "E16":
        return os.path.join(run_dir, b + "-E16", "revert-v%d" % r["variant"])
    if state.startswith("E"):
        return os.path.join(run_dir, b + "-" + arm, "warm", state, "v%d" % r["variant"])
    if state in ("Nbare", "Ninst"):
        return os.path.join(run_dir, b + "-Nbare", "%s-r%d" % (state, r["repeat"]))
    if state == "restored":
        return os.path.join(run_dir, b + "-" + arm, "warm", "restore-null")
    return os.path.join(run_dir, b + "-" + arm, state, "r%d" % r.get("repeat", 0))


def add_precise_wall(run_dir, recs):
    """wall_precise_s = BEP wallTimeInMs + the trace's `Launch Blaze` interval (client launch and, on a
    cold server, its start-up). Exact to the millisecond, unlike the runner's client wall before
    217f626c, which was quantised to its 1 s poll.

    Records written since the fix round carry both values from measure time and are left alone. For
    older records the trace is read only if the directory still belongs to the record: its stats.json
    must have the record's BEP wall time. Otherwise the launch interval is left out (0) and the record
    is flagged `launch_unverified`.
    """
    for r in recs:
        st = r.get("stats")
        if not st or not st.get("bep") or st.get("wall_precise_s") is not None:
            continue
        bw = ((st["bep"] or {}).get("timing_ms") or {}).get("wallTimeInMs")
        if bw is None:
            continue
        launch = 0.0
        d = cell_dir(run_dir, r)
        if dir_belongs_to(d, bw):
            tr = buildstats.load_trace(os.path.join(d, "trace.json.gz"))
            if tr:
                launch = buildstats.phases(tr)[0].get("Launch Blaze", 0.0)
        else:
            st["launch_unverified"] = True
        st["wall_precise_s"] = round((bw + launch) / 1000.0, 3)
        st["launch_s"] = round(launch / 1000.0, 3)


def dir_belongs_to(d, bep_wall_ms):
    """True if the raw directory's stats.json was written by the build whose BEP wall is given."""
    p = os.path.join(d, "stats.json")
    if not os.path.exists(p):
        return False
    with open(p) as f:
        st = json.load(f)
    return ((st.get("bep") or {}).get("timing_ms") or {}).get("wallTimeInMs") == bep_wall_ms


def agg(rs, key):
    return rm.summarize_repeats([r["stats"].get(key) for r in rs])


def cache_hits(st):
    return (st.get("action_cache_hits") or 0) + (st.get("spawn_cache_hits") or 0)


def warmclean_record(recs, build, counts):
    """The series' clean build for `build`: the latest valid one of the same kind (timed or counts),
    else of the other kind (same tree)."""
    best = {True: None, False: None}
    for r in recs:
        b, _arm, state = split_cell(r.get("cell", ""))
        st = r.get("stats") or {}
        if b == build and state == "warmclean" and st.get("exit") == 0 and st.get("pairs_executed"):
            best[is_counts(r, state)] = r
    return best[counts] or best[not counts]


def demanded(recs, build, counts=False):
    """Spawns the build kind demands: those its series' clean build executed, from the record itself
    (issue 1: never from a directory a re-run may have overwritten)."""
    r = warmclean_record(recs, build, counts)
    return {tuple(x) for x in r["stats"]["pairs_executed"]} if r else None


def minimality_demanded(pairs_executed, exp, dem):
    lo = [p for p in exp["lo"] if dem is None or tuple(p) in dem]
    hi = [p for p in exp["hi"] if dem is None or tuple(p) in dem]
    return rm.minimality(pairs_executed, {"lo": lo, "hi": hi})


def classify_over(run_dir, build, eid, over, edited_path, edit_rec=None, clean_rec=None):
    """For each over-rebuilt (mnemonic, label): which inputs changed against the series' clean build.
    Uses the directories of the given records (verified against them), else the first variant
    directory in numeric order."""
    if not over:
        return {}
    if edit_rec is not None:
        log_dir = cell_dir(run_dir, edit_rec)
        bw = (((edit_rec.get("stats") or {}).get("bep") or {}).get("timing_ms") or {}).get("wallTimeInMs")
        if not dir_belongs_to(log_dir, bw):
            return {"unverified": {"why": "raw directory overwritten by a later run", "changed": []}}
    else:
        cell = os.path.join(run_dir, build + "-D", "warm", eid)
        vs = sorted((d for d in os.listdir(cell) if re.match(r"^v\d+$", d)),
                    key=lambda d: int(d[1:])) if os.path.isdir(cell) else []
        if not vs:
            return {}
        log_dir = os.path.join(cell, vs[0])
    want = {tuple(p) for p in over}
    cur = {}
    log = os.path.join(log_dir, "exec.json")
    for sp in buildstats.iter_spawns(log):
        k = (sp.get("mnemonic"), sp.get("targetLabel"))
        if k in want and not sp.get("cacheHit"):
            cur[k] = oracles._detail(sp)["inputs"]
    clean_dir = cell_dir(run_dir, clean_rec) if clean_rec is not None else \
        os.path.join(run_dir, build + "-D", "warm", "clean")
    clean = os.path.join(clean_dir, "exec.json.gz")
    if not os.path.exists(clean):
        clean = clean[:-3]
    base = {}
    for sp in buildstats.iter_spawns(clean):
        k = (sp.get("mnemonic"), sp.get("targetLabel"))
        if k in cur:
            base[k] = oracles._detail(sp)["inputs"]
    out = {}
    for k, ins in cur.items():
        b = base.get(k, {})
        changed = sorted(p for p in ins if b.get(p) != ins[p])
        if not changed:
            why = "spurious (no input differs from the clean build)"
        elif any(p.endswith(edited_path) for p in changed):
            why = "reads the edited file directly"
        else:
            exts = sorted({os.path.basename(p).split(".", 1)[-1] for p in changed})
            why = "generated inputs changed: " + ", ".join(exts[:6])
        out["%s %s" % k] = {"why": why, "changed": [c.split("/bin/")[-1] for c in changed[:6]]}
    return out


def build_report(run_dir, do_o1=False, do_o4=False, do_classify=False):
    recs, env, exp = load(run_dir)
    add_precise_wall(run_dir, recs)
    cells, discarded, extra = cells_of(recs)
    out = {"schema": "mc-perf-run/1", "run_id": os.path.basename(run_dir.rstrip("/")),
           "bench_version": env.get("bench_version"), "env": env,
           "calibration": env.get("calibration"), "cells": [], "oracles": {}, "growth": {},
           "gates": [], "discarded": {"%s-%s-%s" % k: v for k, v in discarded.items()}}
    failures = [r for r in recs if r.get("cell", "").startswith("FAILED")]
    out["series_failures"] = failures
    dem_cache = {}
    for (b, arm, state, counts), rs in cells.items():
        c = {"build": b, "arm": arm, "state": state, "profile": "U", "n": len(rs),
             "counts_only": counts}
        for key in ("wall_precise_s", "wall_s", "cpu_s", "tree_peak_footprint", "tree_peak_rss",
                    "executed_spawns", "actions_executed"):
            c[key] = agg(rs, key)
        c["cache_hits"] = rm.summarize_repeats([cache_hits(r["stats"]) for r in rs])
        c["cv"] = {k: rm.cv([r["stats"].get(k) for r in rs])
                   for k in ("wall_precise_s", "cpu_s", "tree_peak_footprint", "executed_spawns")}
        last = rs[len(rs) // 2]["stats"]
        c["critical_path"] = last.get("critical_path")
        c["phases_ms"] = last.get("phases_ms")
        c["class_peak_footprint"] = {
            k: max(r["stats"].get("class_peak_footprint", {}).get(k, 0) for r in rs)
            for k in set().union(*[r["stats"].get("class_peak_footprint", {}).keys() for r in rs])}
        c["class_sum_peak_footprint"] = {
            k: max(r["stats"].get("class_sum_peak_footprint", {}).get(k, 0) for r in rs)
            for k in set().union(*[r["stats"].get("class_sum_peak_footprint", {}).keys() for r in rs])}
        c["phase_peak_footprint"] = last.get("phase_peak_footprint")
        c["family_peak_footprint"] = last.get("family_peak_footprint")
        c["at_peak_by_class"] = last.get("at_peak_by_class")
        c["exec_by_mnemonic"] = last.get("exec_by_mnemonic")
        c["exec_wall_s_by_mnemonic"] = last.get("exec_wall_s_by_mnemonic")
        c["workers"] = (last.get("bep") or {}).get("workers")
        c["worker_pools"] = (last.get("bep") or {}).get("worker_pools")
        c["tests"] = (last.get("bep") or {}).get("tests")
        c["inputs_total"] = last.get("inputs_total")
        c["max_inputs"] = last.get("max_inputs")
        c["du_output_base_kb"] = med([r.get("du_output_base_kb") for r in rs])
        if state == "NR":
            heaps = [r.get("heap", {}) for r in rs]
            c["heap_after_gc_mb"] = med([_mb(h.get("used-heap-size-after-gc")) for h in heaps])
            c["peak_heap_mb"] = med([_mb(h.get("peak-heap-size")) for h in heaps])
        if state.startswith("E") and exp and state in exp.get("edits", {}) and b in exp["edits"][state]:
            if (b, counts) not in dem_cache:
                dem_cache[(b, counts)] = demanded(recs, b, counts)
            ms = [minimality_demanded(r["stats"].get("pairs_executed") or [], exp["edits"][state][b],
                                      dem_cache[(b, counts)]) for r in rs if "pairs_executed" in r["stats"]]
            if not ms:
                ms = [r["minimality"] for r in rs if r.get("minimality")]
            if ms:
                c["minimality"] = {"precision": min(m["precision"] for m in ms),
                                   "recall": min(m["recall"] for m in ms),
                                   "O": med([m["O"] for m in ms]), "E_lo": ms[0]["E_lo"],
                                   "E_hi": ms[0]["E_hi"], "over": ms[0]["over"][:40],
                                   "n_over": len(ms[0]["over"]), "missing": ms[0]["missing"][:40],
                                   "n_missing": len(ms[0]["missing"]),
                                   "over_by_mnemonic": dict(collections.Counter(
                                       x[0] for x in ms[0]["over"])),
                                   "missing_by_mnemonic": dict(collections.Counter(
                                       x[0] for x in ms[0]["missing"]))}
                if do_classify:
                    import edits as editsmod
                    c["minimality"]["over_classified"] = classify_over(
                        run_dir, b, state, ms[0]["over"], editsmod.EDITS[state].path,
                        edit_rec=rs[0], clean_rec=warmclean_record(recs, b, counts))
        if state == "E16":
            c["e16_pass"] = all(r.get("e16_pass") for r in rs)
        c["targets_s"] = TARGETS.get((b, state))
        out["cells"].append(c)
    for (b, arm, state), rs in extra.items():
        if state.endswith("-du"):
            r = rs[0]
            out.setdefault("disk_growth", {})["%s %s" % (b, state[:-3])] = {
                "kb_per_build": round((r["du_after_kb"] - r["du_before_kb"]) / max(r["builds"], 1), 1)}
    # Noise cell (P4-06 AC1): CV per KPI and the gate thresholds.
    have = {(c["build"], c["state"], c["arm"]) for c in out["cells"] if not c.get("counts_only")}
    want = [(b, st, "D") for b in rm.BUILDS for st in ["C", "N", "NR"] + rm.SERIES_EDITS[b]]
    want += [("B1", "C", "T"), ("B3", "C", "T"), ("B1", "Nbare", "D"), ("B1", "Ninst", "D")]
    out["pending"] = ["%s %s %s" % w for w in want if w not in have]
    nc = [c for c in out["cells"] if (c["build"], c["state"], c["arm"]) == ("B1", "E01", "D")
          and not c.get("counts_only")]
    if nc:
        c = nc[0]
        out["noise"] = {"cell": "B1 E01 D", "n": c["n"],
                        "cv": c["cv"], "gate_threshold": {k: rm.gate_threshold(v)
                                                          for k, v in c["cv"].items()}}
        for k, v in c["cv"].items():
            out["gates"].append({"kpi": k, "series": "B1 E01", "threshold": rm.gate_threshold(v),
                                 "rule": "max(5 %, 3 x CV)"})
    if do_o1:
        out["oracles"]["O1"] = o1_result(run_dir)
    if do_o4:
        out["oracles"]["O4"] = o4_result(run_dir)
    return out


def _mb(s):
    if not s:
        return None
    try:
        return float(str(s).rstrip("MB"))
    except ValueError:
        return None


def o1_result(run_dir):
    res = {}
    for b in ("B1", "B3"):
        a = os.path.join(run_dir, b + "-D", "O1a", "r0", "exec.json.gz")
        bb = os.path.join(run_dir, b + "-D", "O1b", "r0", "exec.json.gz")
        if os.path.exists(a) and os.path.exists(bb):
            res[b] = oracles.o1(a, bb, roots=[("<clone-a>", rm.OB_PREFIX), ("<clone-b>", "/private" +
                                                                            rm.OB_PREFIX)])
    return res


def o4_result(run_dir):
    res = {}
    for b in ("B1", "B2"):
        tag = "O4" if os.path.isdir(os.path.join(run_dir, b + "-D", "O4")) else "C"
        d1 = os.path.join(run_dir, b + "-D", tag, "r0")
        d2 = os.path.join(run_dir, b + "-D", tag, "r1")
        m1, m2 = os.path.join(d1, "manifest.json"), os.path.join(d2, "manifest.json")
        if not (os.path.exists(m1) and os.path.exists(m2)):
            continue
        with open(m1) as f:
            a = json.load(f)
        with open(m2) as f:
            c = json.load(f)
        bd1, bd2 = os.path.join(d1, "bundles"), os.path.join(d2, "bundles")
        b1 = [os.path.join(bd1, x) for x in os.listdir(bd1)] if os.path.isdir(bd1) else []
        b2 = [os.path.join(bd2, x) for x in os.listdir(bd2)] if os.path.isdir(bd2) else []
        res[b] = oracles.o4(a, c, b1, b2)
    return res


def archive_sha(run_dir):
    """SHA-256 over every raw file of the run (path + content), the KD-9 summary hash."""
    h = hashlib.sha256()
    n = 0
    for dp, dns, fns in sorted(os.walk(run_dir)):
        dns.sort()
        for fn in sorted(fns):
            p = os.path.join(dp, fn)
            if os.path.islink(p):
                continue
            h.update(os.path.relpath(p, run_dir).encode() + b"\0")
            with open(p, "rb") as f:
                for blk in iter(lambda: f.read(1 << 20), b""):
                    h.update(blk)
            n += 1
    return h.hexdigest(), n


def md(rep):
    L = []
    e = rep["env"]
    L.append("# Perf run %s" % rep["run_id"])
    L.append("")
    L.append("_Generated by `tool/perf/report.py` (T-0082). Schema `%s`, bench v%s._" % (
        rep["schema"], rep["bench_version"]))
    L.append("")
    L.append("Series: bench v%s · machine `%s` · rung ~S0 (69 packages, 11 features) · profile U · arms D/T" % (
        rep["bench_version"], e.get("machine_id")))
    L.append("Env: repo `%s` · %s · %s · %s · macOS %s · power %s · thermal %s · calibration %s" % (
        (e.get("repo_sha") or "")[:10], e.get("bazel"), e.get("flutter"), e.get("xcode"), e.get("macos"),
        e.get("power_source"), e.get("thermal_state"), json.dumps(e.get("calibration"))))
    if rep.get("archive"):
        L.append("Raw data: `tool/perf/perf-out/%s/` (git-ignored), %d files, SHA-256 `%s`" % (
            rep["run_id"], rep["archive"]["files"], rep["archive"]["sha256"]))
    L.append("")
    L.append("## Scenarios")
    L.append("")
    L.append("| Build | State | Arm | n | Wall s (BEP + launch) median [min-max] | CPU s | Peak Σfootprint GiB | ΣRSS GiB | "
             "Spawns executed | Cache hits | Critical path (top component) | Target s |")
    L.append("|---|---|---|---|---|---|---|---|---|---|---|---|")
    for c in rep["cells"]:
        if c.get("counts_only"):
            continue
        w = c["wall_precise_s"] or c["wall_s"] or {}
        cp = (c.get("critical_path") or {}).get("components") or [["", 0]]
        L.append("| %s | %s | %s | %d | %s [%s-%s] | %s | %s | %s | %s | %s | %s (%.1f s of %.1f s) | %s |" % (
            c["build"], c["state"], c["arm"], c["n"], fmt_s(w.get("median")), fmt_s(w.get("min")),
            fmt_s(w.get("max")), fmt_s((c["cpu_s"] or {}).get("median")),
            fmt_gib((c["tree_peak_footprint"] or {}).get("median")),
            fmt_gib((c["tree_peak_rss"] or {}).get("median")),
            _i((c["executed_spawns"] or {}).get("median")), _i((c["cache_hits"] or {}).get("median")),
            cp[0][0].replace("|", "/")[:70], cp[0][1] / 1000.0,
            ((c.get("critical_path") or {}).get("total_ms") or 0) / 1000.0,
            c.get("targets_s") if c.get("targets_s") is not None else ""))
    if rep.get("pending"):
        L.append("")
        L.append("**PENDING (AC)**, timed cells not yet measured on AC power: %s" % ", ".join(rep["pending"]))
    counts = [c for c in rep["cells"] if c.get("counts_only")]
    if counts:
        L.append("")
        L.append("## Counts-only cells (battery or a count control; timings not reported)")
        L.append("")
        L.append("| Build | State | Arm | n | Spawns executed | Cache hits | Tests passed | Note |")
        L.append("|---|---|---|---|---|---|---|---|")
        for c in counts:
            t = c.get("tests") or {}
            note = ("E16: 0 spawns after revert in every repeat: %s" % c.get("e16_pass")) \
                if c["state"] == "E16" else "battery"
            L.append("| %s | %s | %s | %d | %s | %s | %s | %s |" % (
                c["build"], c["state"], c["arm"], c["n"], _i((c["executed_spawns"] or {}).get("median")),
                _i((c["cache_hits"] or {}).get("median")),
                "%s/%s" % (t.get("passed"), t.get("total")) if t.get("total") else "", note))
    if rep.get("noise"):
        n = rep["noise"]
        L.append("")
        L.append("## Noise floor (%s, n = %d)" % (n["cell"], n["n"]))
        L.append("")
        L.append("| KPI | CV | Gate threshold max(5 %, 3 × CV) |")
        L.append("|---|---|---|")
        for k, v in n["cv"].items():
            t = n["gate_threshold"][k]
            L.append("| %s | %s | %s |" % (k, "n/a" if v is None else "%.2f %%" % (100 * v),
                                          "n/a" if t is None else "%.1f %%" % (100 * t)))
    L.append("")
    L.append("## Minimality (K4)")
    L.append("")
    L.append("| Build | Edit | O | E lo / hi (demanded) | Precision | Recall | Over-rebuilt (first 4) | Missing (first 3) |")
    L.append("|---|---|---|---|---|---|---|---|")
    for c in rep["cells"]:
        m = c.get("minimality")
        if not m:
            continue
        L.append("| %s | %s%s | %s | %d / %d | %.2f | %.2f | %s | %s |" % (
            c["build"], c["state"], " (counts)" if c.get("counts_only") else "", _i(m["O"]), m["E_lo"], m["E_hi"], m["precision"], m["recall"],
            "; ".join("%s %s" % (x[0], x[1]) for x in m["over"][:4]) + (" (+%d)" % (m["n_over"] - 4)
                                                                     if m["n_over"] > 4 else ""),
            "; ".join("%s %s" % (x[0], x[1]) for x in m["missing"][:3])))
    L.append("")
    L.append("## Memory (max over repeats, MiB)")
    L.append("")
    L.append("| Build | State | Arm | Tree peak | Largest single process per class | Σ per class |")
    L.append("|---|---|---|---|---|---|")
    for c in rep["cells"]:
        if c["state"] not in ("C", "E01", "E03", "E04", "NR", "warmclean") or c.get("counts_only"):
            continue
        cl = c.get("class_peak_footprint") or {}
        cs = c.get("class_sum_peak_footprint") or {}
        L.append("| %s | %s | %s | %s | %s | %s |" % (
            c["build"], c["state"], c["arm"], _mib((c["tree_peak_footprint"] or {}).get("max")),
            ", ".join("%s %s" % (k, _mib(v)) for k, v in sorted(cl.items(), key=lambda x: -x[1])[:6]),
            ", ".join("%s %s" % (k, _mib(v)) for k, v in sorted(cs.items(), key=lambda x: -x[1])[:6])))
    L.append("")
    L.append("## Cache & determinism")
    L.append("")
    for name, res in rep.get("oracles", {}).items():
        for b, r in res.items():
            if name == "O1":
                L.append("- **O1 %s:** hit rate %s (%s of %s cacheable spawns in clone B); misses by root cause: %s" % (
                    b, r["hit_rate"], r["hits_b"], r["cacheable_b"], json.dumps(r["root_causes"])))
            else:
                L.append("- **O4 %s:** %d first-party files compared, %d differ raw, %d unexplained after "
                         "signature stripping; identical: %s" % (b, r["compared"], r["differing"],
                                                                 len(r["differing_unexplained"]),
                                                                 r["identical"]))
    if rep.get("discarded"):
        L.append("")
        L.append("Discarded (contaminated) repeats, never averaged: %s" % json.dumps(rep["discarded"]))
    if rep.get("series_failures"):
        L.append("")
        L.append("Series failures: %s" % "; ".join(r.get("error", "")[:200] for r in rep["series_failures"]))
    L.append("")
    return "\n".join(L)


def _i(v):
    return "n/a" if v is None else "%d" % round(v)


def _mib(v):
    return "n/a" if v is None else "%d" % round(v / MiB)


def compact(rep):
    """KD-9: the committed summary stays under 200 KB. Lists are cut (their full lengths are kept);
    worker lists become per-mnemonic (count, Σ MiB, max MiB)."""
    for c in rep["cells"]:
        ws = c.get("workers") or []
        agg = {}
        for w in ws:
            a = agg.setdefault(w["mnemonic"], [0, 0, 0])
            a[0] += 1
            a[1] += w["mem_kb"] // 1024
            a[2] = max(a[2], w["mem_kb"] // 1024)
        c["workers"] = {k: {"processes": v[0], "sum_mib": v[1], "max_mib": v[2]} for k, v in agg.items()}
        cp = c.get("critical_path") or {}
        if cp.get("components"):
            cp["components"] = [[n[:110], t] for n, t in cp["components"][:3]]
        c.pop("worker_pools", None)
        for k in ("exec_by_mnemonic", "exec_wall_s_by_mnemonic"):
            v = c.get(k) or {}
            if c["state"] not in ("warmclean", "C") and len(v) > 6:
                key = (lambda kv: -kv[1]) if k.startswith("exec_wall") else (lambda kv: -kv[1]["executed"])
                c[k] = dict(sorted(v.items(), key=key)[:6])
        m = c.get("minimality")
        if m:
            m["over"] = m["over"][:5]
            m["missing"] = m["missing"][:5]
            oc = m.get("over_classified") or {}
            if oc:
                m["over_classified"] = dict(list(oc.items())[:3])
                m["over_why"] = dict(collections.Counter(v["why"] for v in oc.values()))
    return rep


def scrub_obj(o):
    """No personal paths in committed summaries."""
    home = os.path.expanduser("~")
    s = json.dumps(o, sort_keys=True)
    s = s.replace(home, "$HOME")
    return json.loads(s)


def main(argv=None):
    ap = argparse.ArgumentParser(prog="report.py")
    ap.add_argument("run_dir")
    ap.add_argument("--out", default=None)
    ap.add_argument("--o1", action="store_true")
    ap.add_argument("--o4", action="store_true")
    ap.add_argument("--classify", action="store_true")
    ap.add_argument("--archive", action="store_true", help="hash the raw data (slow on big runs)")
    ap.add_argument("--include-contaminated", action="store_true",
                    help="smoke review only: aggregate contaminated repeats too")
    a = ap.parse_args(argv)
    global INCLUDE_CONTAMINATED
    INCLUDE_CONTAMINATED = a.include_contaminated
    rep = build_report(a.run_dir, a.o1, a.o4, a.classify)
    if a.archive:
        sha, n = archive_sha(a.run_dir)
        rep["archive"] = {"sha256": sha, "files": n}
    rep = scrub_obj(compact(rep))
    text = md(rep)
    if a.out:
        os.makedirs(a.out, exist_ok=True)
        with open(os.path.join(a.out, rep["run_id"] + ".json"), "w") as f:
            json.dump(rep, f, sort_keys=True, separators=(",", ":"))  # KD-9: <= 200 KB
        with open(os.path.join(a.out, rep["run_id"] + ".md"), "w") as f:
            f.write(text)
    print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())

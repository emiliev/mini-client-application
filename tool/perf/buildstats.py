"""Per-build statistics from the BEP, the JSON trace profile and the JSON execution log (T-0082).

Facts relied on (Bazel 9.3.0, checked on real files, see F-0008 and F-0082):
 - BEP `buildMetrics.actionSummary` has `actionsExecuted`, `actionData[]` per mnemonic, `runnerCount[]`
   and `actionCacheStatistics` (`hits`, `misses`, `missDetails[]`). `timingMetrics.criticalPathTime` is a
   Duration string; `*InMs` fields are int64 strings in milliseconds.
 - The trace's `otherData.profile_start_ts` is the epoch time (ms) of ts = 0. Critical-path components
   are `X` events with `cat == "critical path component"`; actions are `cat == "action processing"` with
   `args.mnemonic` and `args.target`.
 - The JSON exec log is concatenated pretty-printed objects (F-0008); a spawn is a cache hit when
   `cacheHit` is true (disk or remote cache). Action-cache hits are not spawns and never appear.
"""
import gzip
import json
import os
import re

import execlog
import traceprof


def _int(v, default=0):
    try:
        return int(v)
    except (TypeError, ValueError):
        return default


def parse_bep(path):
    """Summary of a --build_event_json_file. Missing file -> {}."""
    if not os.path.exists(path):
        return {}
    bm, started, finished, tests = None, None, None, {"passed": 0, "failed": 0, "total": 0}
    with open(path) as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            ev = json.loads(line)
            if "buildMetrics" in ev:
                bm = ev["buildMetrics"]
            elif "started" in ev:
                started = ev["started"]
            elif "finished" in ev:
                finished = ev["finished"]
            elif "testSummary" in ev:
                ts = ev["testSummary"]
                tests["total"] += 1
                if ts.get("overallStatus") == "PASSED":
                    tests["passed"] += 1
                else:
                    tests["failed"] += 1
    out = {"tests": tests}
    if started:
        out["start_ms"] = _int(started.get("startTimeMillis"))
        out["command"] = started.get("command")
    if finished:
        out["exit_code"] = finished.get("exitCode", {}).get("code", 0)
        out["exit_name"] = finished.get("exitCode", {}).get("name", "SUCCESS")
    if not bm:
        return out
    a = bm.get("actionSummary", {})
    acs = a.get("actionCacheStatistics", {})
    out["actions_executed"] = _int(a.get("actionsExecuted"))
    out["actions_created"] = _int(a.get("actionsCreated"))
    out["by_mnemonic"] = {d["mnemonic"]: _int(d.get("actionsExecuted")) for d in a.get("actionData", [])
                          if _int(d.get("actionsExecuted"))}
    out["created_by_mnemonic"] = {d["mnemonic"]: _int(d.get("actionsCreated"))
                                  for d in a.get("actionData", [])}
    out["runners"] = {r["name"]: _int(r.get("count")) for r in a.get("runnerCount", [])}
    out["action_cache"] = {"hits": _int(acs.get("hits")), "misses": _int(acs.get("misses")),
                           "miss_reasons": {m["reason"]: _int(m.get("count"))
                                            for m in acs.get("missDetails", []) if m.get("count")}}
    out["timing_ms"] = traceprof.bep_timing(path)
    mm = bm.get("memoryMetrics", {})
    out["heap"] = {"used_post_build": _int(mm.get("usedHeapSizePostBuild")) or None,
                   "peak_post_gc": _int(mm.get("peakPostGcHeapSize")) or None}
    out["graph"] = {k: _int(v) for k, v in bm.get("buildGraphMetrics", {}).items()
                    if isinstance(v, (str, int))}
    out["workers"] = [{"mnemonic": w.get("mnemonic"), "pid": w.get("processId"),
                       "multiplex": w.get("isMultiplex", False),
                       "mem_kb": max((_int(s.get("workerMemoryInKb")) for s in w.get("workerStats", [])),
                                     default=0),
                       "actions": _int(w.get("actionsExecuted"))}
                      for w in bm.get("workerMetrics", [])]
    pools = bm.get("workerPoolMetrics", {}).get("workerPoolStats", [])
    out["worker_pools"] = {p["mnemonic"]: {k: _int(v) for k, v in p.items() if k.endswith("Count")}
                           for p in pools}
    art = bm.get("artifactMetrics", {})
    out["artifacts"] = {k: {"bytes": _int(v.get("sizeInBytes")), "count": _int(v.get("count"))}
                        for k, v in art.items() if isinstance(v, dict)}
    return out


def load_trace(path):
    if not os.path.exists(path):
        return None
    return traceprof.load_trace(path)


def critical_path(trace, top=12):
    """[(name, dur_ms)] of the critical-path components, longest first, plus the total in ms."""
    if not trace:
        return {"total_ms": 0, "components": []}
    ev = trace["traceEvents"]
    comps = [(e["name"], e.get("dur", 0) / 1000.0) for e in ev
             if e.get("cat") == "critical path component" and e.get("ph") == "X"]
    total = sum(d for _, d in comps)
    by_mnem = {}
    for name, d in comps:
        m = re.match(r"action '([^ ]+)", name)
        k = m.group(1) if m else name.split(" ")[0]
        by_mnem[k] = by_mnem.get(k, 0) + d
    comps.sort(key=lambda x: -x[1])
    return {"total_ms": round(total, 1), "n": len(comps),
            "components": [(n[:160], round(d, 1)) for n, d in comps[:top]],
            "by_first_word": {k: round(v, 1) for k, v in sorted(by_mnem.items(), key=lambda x: -x[1])[:10]}}


def phases(trace):
    """Phase totals (ms) from the build phase markers, and absolute epoch windows for alignment."""
    if not trace:
        return {}, []
    ev = trace["traceEvents"]
    start_ms = (trace.get("otherData") or {}).get("profile_start_ts")
    totals = traceprof.phase_totals(trace)
    for e in ev:  # client launch (server start-up on a cold server) is an X marker before ts 0
        if e.get("cat") == "build phase marker" and e.get("ph") == "X" and e.get("name") == "Launch Blaze":
            totals["Launch Blaze"] = round(e.get("dur", 0) / 1000.0, 3)
    markers = sorted((e["ts"], e["name"]) for e in ev
                     if e.get("cat") == "build phase marker" and e.get("ph") == "i")
    end = max((e.get("ts", 0) + e.get("dur", 0)) for e in ev if e.get("ph") in ("X", "i"))
    windows = []
    for i, (ts, name) in enumerate(markers):
        nxt = markers[i + 1][0] if i + 1 < len(markers) else end
        if start_ms is not None:
            windows.append((name, start_ms / 1000.0 + ts / 1e6, start_ms / 1000.0 + nxt / 1e6))
    return totals, windows


FAMILIES = {
    "codegen": ("DartCodegen", "DartSqlCodegen", "DartAggregateCodegen", "FlutterGenL10n"),
    # T-0098: the *Big pools (rules_dart >= 0.43 / 1.0), DartOutlineStable (0.40 to 0.45) and the tool builds.
    "kernel": ("DartKernel", "DartKernelBig", "DartKernelLink", "DartAnalyzerSummary", "DartAnalyzerSummaryBig",
               "DartImportCheck", "DartOutlineStable", "DartLinkCheck", "DartAnalyzerSdkSummary"),
    "analyze": ("DartAnalyze", "DartAnalyzeBig", "DartFix", "DartFormat", "DartFormatOptions"),
    "tools": ("DartModuleCompilerKernel", "DartModuleCompilerSnapshot", "DartPatchSnapshot", "DartTestRunnerSnapshot",
              "FlutterAssetsToolKernel", "FlutterAssetsToolSnapshot", "DartCompile"),
    "aot": ("FlutterKernelCompile", "FlutterAotMacho", "FlutterConstFinder", "FlutterIOSRetagDylib"),
    "native": ("CppCompile", "SwiftCompile", "ObjcLink", "CppLink", "SwiftPrecompileCModule",
               "CppArchive", "SwiftCompileModuleInterface"),
    "bundle": ("FlutterAssetBundle", "FlutterAssets", "FlutterIOSDebugAssets", "FlutterIOSCopyAssets", "BundleApp",
               "FlutterPlistMerge", "FlutterAppVersion", "FlutterAppleBundleVersion", "FlutterAppleInfoPlistVersion",
               "FlutterApplePlistValues",
               "ProcessAndSign", "StoryboardCompile", "AssetCatalogCompile"),
    "test": ("TestRunner", "FlutterExtractLibraryTags"),
}


def family_of(mnemonic):
    for fam, ms in FAMILIES.items():
        if mnemonic in ms:
            return fam
    return None


def action_intervals(trace):
    """[(family, start_epoch_s, end_epoch_s)] of spawned actions, for peak attribution."""
    if not trace:
        return []
    start_ms = (trace.get("otherData") or {}).get("profile_start_ts")
    if start_ms is None:
        return []
    base = start_ms / 1000.0
    out = []
    for e in trace["traceEvents"]:
        if e.get("cat") != "action processing" or e.get("ph") != "X":
            continue
        fam = family_of((e.get("args") or {}).get("mnemonic", ""))
        if fam:
            s = base + e["ts"] / 1e6
            out.append((fam, s, s + e.get("dur", 0) / 1e6))
    return out


def phase_peaks(tree, t0, windows, intervals):
    """Peak tree footprint per build phase and per active action family.

    `tree` is the sampler's [(t_rel, fp, rss, n)], `t0` the sampler's epoch start."""
    out_phase, out_fam = {}, {}
    for t_rel, fp, _rss, _n in tree:
        t = t0 + t_rel
        for name, s, e in windows:
            if s <= t < e:
                out_phase[name] = max(out_phase.get(name, 0), fp)
        for fam, s, e in intervals:
            if s <= t < e:
                out_fam[fam] = max(out_fam.get(fam, 0), fp)
    return out_phase, out_fam


def strip_config(path):
    """bazel-out/<config>/bin/x -> bazel-out/*/bin/x."""
    parts = path.split("/")
    if len(parts) > 2 and parts[0] == "bazel-out":
        parts[1] = "*"
    return "/".join(parts)


def iter_spawns(path):
    """Spawns of a JSON exec log, plain or gzip-compressed."""
    if path.endswith(".gz"):
        with gzip.open(path, "rt") as fh:
            yield from execlog.iter_json_objects(fh)
    else:
        yield from execlog.iter_spawns(path)


def parse_exec(path, keep_outputs=False):
    """Spawn summary of a JSON exec log: executed (mnemonic, label) pairs and counts."""
    out = {"spawns": 0, "executed": 0, "cache_hits": 0, "by_mnemonic": {}, "pairs_executed": [],
           "pairs_all": [], "exec_wall_s_by_mnemonic": {}, "runners": {}, "inputs_total": 0,
           "max_inputs": 0, "uncacheable": 0}
    if not os.path.exists(path) or os.path.getsize(path) == 0:
        return out
    pe, pa = set(), set()
    outputs = {} if keep_outputs else None
    for sp in iter_spawns(path):
        out["spawns"] += 1
        m = sp.get("mnemonic", "")
        lab = sp.get("targetLabel", "")
        hit = bool(sp.get("cacheHit", False))
        n_in = len(sp.get("inputs", []))
        out["inputs_total"] += n_in
        out["max_inputs"] = max(out["max_inputs"], n_in)
        if not sp.get("cacheable", True) or not sp.get("remotable", True):
            out["uncacheable"] += 1
        pa.add((m, lab))
        d = out["by_mnemonic"].setdefault(m, {"executed": 0, "cache_hit": 0})
        r = sp.get("runner", "")
        out["runners"][r] = out["runners"].get(r, 0) + 1
        if hit:
            out["cache_hits"] += 1
            d["cache_hit"] += 1
        else:
            out["executed"] += 1
            d["executed"] += 1
            pe.add((m, lab))
            w = (sp.get("metrics") or {}).get("executionWallTime", "0s")
            try:
                ws = float(str(w).rstrip("s"))
            except ValueError:
                ws = 0.0
            out["exec_wall_s_by_mnemonic"][m] = round(out["exec_wall_s_by_mnemonic"].get(m, 0) + ws, 3)
        if outputs is not None:
            for o in sp.get("actualOutputs", []):
                outputs[strip_config(o.get("path", ""))] = (o.get("digest") or {}).get("hash", "")
    out["pairs_executed"] = sorted(pe)
    out["pairs_all"] = sorted(pa)
    if outputs is not None:
        out["outputs"] = outputs
    return out


def gzip_file(path):
    """Compress `path` to `path.gz` in place (streaming) and return the new path."""
    if not os.path.exists(path):
        return None
    with open(path, "rb") as fi, gzip.open(path + ".gz", "wb", compresslevel=6) as fo:
        while True:
            b = fi.read(1 << 22)
            if not b:
                break
            fo.write(b)
    os.remove(path)
    return path + ".gz"

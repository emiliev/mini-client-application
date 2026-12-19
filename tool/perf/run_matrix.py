"""Scenario runner, lite (T-0082; plan 04 §5, §6). Python 3.9 stdlib; run as `python3 -I`.

  python3 -I tool/perf/run_matrix.py resolve  --run-id ID [--tree REF]   # expected sets, before measuring
  python3 -I tool/perf/run_matrix.py run      --run-id ID --tree REF --cells G…  # timed (a perf window)
  python3 -I tool/perf/run_matrix.py ab       --run-id ID --base REF --head REF …  # ABBA, two clones
  python3 -I tool/perf/run_matrix.py regen-check --run-id ID --tree REF  # the regenerating edits
  python3 -I tool/perf/run_matrix.py revert-all                        # emergency: restore edited files

T-0089: `--tree REF` builds a private clone of REF made under a run-owned directory (removed at the
end), never the checkout; every record carries the ref and the commit read from the clone, and a build
whose tree moved or is another commit fails its cell. Timed `run`s require it.

Cell groups (`--cells`):
  series:B1 … series:B4   warm server: clean (unmeasured), N ×5, NR ×3, then each edit: one warm-up
                          variant and `repeats` measured variants (B1 E01 ×10 is the noise cell)
  devsession:B1           E01 and E03 with nothing running, with the task's Simulator and the app
                          running (the resident load sampled on its own), and with nothing again
  e16:B1, e16:B3          E16 control: apply E01, build, revert, build with a private disk cache
  clean:B1:D …            fresh server, fresh output base, no disk cache, ×3
  o1                      two clones at different paths share a fresh disk cache; B1 and B3 clean
  series:B4:T             (T-0097) a series in arm T; B4's series records what stays resident
                          after the clean build and after the edits (`…-resident-after-*`)
  stock:SD:clean          (T-0097) the stock analyzer beside B4: `dart analyze` with a fresh cache
  stock:SD:warm, stock:SF:warm   … with a warm cache (SF: `flutter analyze`, the user's cache)
  stock:SF:warm:links     … with live `bazel-*` links in the root, as in a developer's checkout
  stock:SF:warm:links+excluded  … then again with `bazel-*/**` excluded in the root options
  clean:B4:W              (T-0097) arm W: 14 analyzer workers per mnemonic instead of 4
  clean:B4:A              (T-0097) arm A: the analysis and format groups only, no default outputs
  stockseries:SD|SF       … N ×5, then E01-E04, E30, E31 (warm-up + measured variants)

Every Bazel call goes through tool/bazelw with its own output base under /tmp/mc-perf-T-0082-*, and
every server is shut down (KD-4). Each measured build records: client wall time; CPU (wait4 rusage of
the client tree for --batch, plus the server tree's growth for warm builds); the sampler's Σfootprint
peaks per class and per phase; BEP; JSON trace; JSON exec log; contamination (foreign Bazel server,
Simulator, or a foreign process above one core).
"""
import argparse
import hashlib
import json
import os
import re
import shutil
import statistics
import subprocess
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import buildstats  # noqa: E402
import edits as editsmod  # noqa: E402
import env as envmod  # noqa: E402
import lock as lockmod  # noqa: E402
import sampler as samplermod  # noqa: E402

REPO = os.path.dirname(os.path.dirname(HERE))
OUT_ROOT = os.path.join(HERE, "perf-out")
OB_PREFIX = "/tmp/mc-perf-T-0082-"
# 1 = T-0016 skeleton; 2 = T-0082 runner, classes_v2, edit set lite; 3 = T-0089: committed generated
# code (edits regenerate, bounds without codegen), --tree clones, AOT-surviving B2 edits
BENCH_VERSION = 3

BUILDS = {
    "B1": ("build", ["--config=sim", "//app/mini_client:mini_client_ios"]),
    "B2": ("build", ["--config=device", "//app/mini_client:__mini_client_ios_app_framework"]),
    "B3": ("test", ["--build_tests_only", "--test_tag_filters=-ios_integration,-app", "//..."]),
    "B4": ("build", ["--config=lint", "//..."]),
    # B4 is the full lint build (the checks plus every default output) on every tree. Arm A is the checks
    # only, what `--config=analyze` asks for since T-0097 (it cannot be named here: the two configs would
    # attach the aspect twice); its bounds are B4's without the kernel groups (edits.analyze_only).
}
# Arm T: tool/bazelw --budget16 adds exactly these (plan 04 §3.3).
ARMS = {"D": ([], []), "T": (["--host_jvm_args=-Xmx3g"], ["--config=budget16"]),
        # T-0097 (question 5): Bazel starts at most 4 persistent workers per mnemonic
        # (--worker_max_instances, default 4) and .bazelrc sets nothing for the analyzer in arm D,
        # so a lint build runs at most 4 DartAnalyze and 4 DartAnalyzerSummary at once. Arm W lifts
        # both to the core count.
        "W": ([], ["--worker_max_instances=DartAnalyze=14", "--worker_max_instances=DartAnalyzerSummary=14"]),
        # T-0097: `--config=lint` adds its groups to `default` (`+dart_analyze,+dart_format`), so the
        # lint build also compiles and links every kernel. Arm A asks for the two checks only (a
        # value without + resets the list; the config's + lines after it add only those two).
        "A": ([], ["--output_groups=dart_analyze,dart_format"])}
COMMON = ["--lockfile_mode=error", "--color=no", "--curses=no"]
SERIES_EDITS = {
    "B1": ["E01", "E02", "E03", "E04", "E07", "E09", "E11"],
    "B2": ["E01", "E01A", "E03", "E03A", "E04", "E07", "E09", "E11"],  # E01A/E03A survive AOT
    "B3": ["E01", "E02", "E03", "E04", "E07", "E09", "E11", "E13",
           "E20", "E21", "E22", "E23", "E24", "E25", "E26",  # E20-E26: T-0094's edit matrix
           "E27", "E28", "E29"],  # T-0094 OPT 3: the test container, golden harness, common step
    "B4": ["E01", "E02", "E03", "E04", "E07", "E13", "E30", "E31"],  # T-0097: E31 last (it fails)
}
REPEATS = {"B1": 5, "B2": 3, "B3": 5, "B4": 5}
NOISE = ("B1", "E01", 10)
N_REPEATS, NR_REPEATS, CLEAN_REPEATS = 5, 3, 3
COOLDOWN_S = 60

# Processes outside the Bazel tree that Apple's build tools start through launchd (XPC) on behalf of
# our actions: their CPU is booked as helper CPU, not contamination. Matched on the executable's real
# path (proc_pidpath): an exact basename under an allowed directory. Tools that our actions run
# directly (swift-frontend, clang, ld, xcrun, codesign) are descendants of the Bazel tree and are never
# foreign; the same tools outside the tree (an IDE's clangd or sourcekit-lsp, a foreign xcodebuild) are
# contamination like anything else above one core.
BUILD_HELPERS = (
    (("/Applications/Xcode", "/Library/Developer/PrivateFrameworks/CoreSimulator.framework/"),
     ("ibtoold", "IBAgent-iOS", "Interface Builder Cocoa Touch Tool", "AssetCatalogSimulatorAgent",
      "com.apple.CoreSimulator.CoreSimulatorService", "SimLaunchHost.arm64", "simdiskimaged")),
    (("/usr/libexec/",), ("trustd", "syspolicyd", "amfid")),
)


def is_build_helper(exe, helpers=BUILD_HELPERS):
    """True when `exe` (an absolute executable path) is one of the allowlisted helper binaries."""
    if not exe:
        return False
    base = os.path.basename(exe)
    return any(exe.startswith(prefixes) and base in names for prefixes, names in helpers)


def exe_path(pid):
    """The executable path of pid (proc_pidpath), or ''."""
    buf = samplermod.ctypes.create_string_buffer(4096)
    n = samplermod._libproc.proc_pidpath(pid, buf, 4096)
    return buf.raw[:n].decode(errors="replace") if n > 0 else ""


class SeriesFailure(Exception):
    pass


# Scratch trees the harness may delete: the runner's own, and appmem.py's clone and output base.
SCRATCH_PREFIXES = tuple(p + s for p in ("/tmp/", "/private/tmp/")
                         for s in ("mc-perf-T-0082-", "mc-ob-T-0089-appmem-"))


def rm_tree(path):
    """Delete a Bazel output base or disk cache: they hold read-only directories, which
    shutil.rmtree(ignore_errors=True) silently leaves behind."""
    if not path or not os.path.lexists(path):
        return
    if not os.path.realpath(path).startswith(SCRATCH_PREFIXES) and not path.startswith(OB_PREFIX):
        raise ValueError("refusing to delete %s (not a perf scratch path)" % path)
    subprocess.run(["/bin/chmod", "-R", "u+w", path], capture_output=True)
    subprocess.run(["/bin/rm", "-rf", path], capture_output=True)


def fresh_dir(d):
    """`d`, or `d-a2`, `d-a3`… when `d` already holds a measurement; created empty."""
    cand, n = d, 1
    while os.path.exists(os.path.join(cand, "stats.json")) or os.path.exists(os.path.join(cand, "bep.json")):
        n += 1
        cand = "%s-a%d" % (d, n)
    os.makedirs(cand, exist_ok=True)
    return cand


def require_ok(stats, what, expect_exit=0):
    """Issue 3: every measured build must exit 0 and (unless bare) leave an exec log. T-0097: an
    edit that introduces a lint (E31) makes the lint build fail by design: its builds must exit
    `expect_exit` (1, Bazel's build failure) instead."""
    if stats.get("exit") != expect_exit:
        raise SeriesFailure("%s exited %s, see %s" % (what, stats.get("exit"),
                                                     os.path.join(stats.get("dir", "?"), "bazel.log")))
    if stats.get("tree_moved"):
        raise SeriesFailure("%s: the tree moved from %s to %s during the build" % (
            what, stats["tree_moved"][0], stats["tree_moved"][1]))
    if not stats.get("exec_log_present", True):
        raise SeriesFailure("%s left no execution log in %s" % (what, stats.get("dir", "?")))
    return True


def check_null(stats, what="warm-up null build"):
    """KD-8: a null build must execute 0 actions, otherwise the series fails."""
    n = stats.get("executed_spawns", 0)
    if n:
        raise SeriesFailure("%s executed %d spawns (must be 0): %s" % (
            what, n, ", ".join("%s %s" % tuple(p) for p in stats.get("pairs_executed", [])[:8])))
    return True


def cv(values):
    """Coefficient of variation (sample stdev / mean); None below 2 values or a zero mean."""
    vals = [v for v in values if v is not None]
    if len(vals) < 2:
        return None
    m = statistics.mean(vals)
    return statistics.stdev(vals) / m if m else None


def gate_threshold(c):
    """P4-06: gate threshold = max(5 %, 3 × CV)."""
    return None if c is None else max(0.05, 3 * c)


def summarize_repeats(values):
    vals = sorted(v for v in values if v is not None)
    if not vals:
        return None
    q = statistics.quantiles(vals, n=4) if len(vals) >= 2 else [vals[0]] * 3
    return {"median": statistics.median(vals), "min": vals[0], "max": vals[-1],
            "iqr": q[2] - q[0], "n": len(vals)}


# --- CPU accounting ------------------------------------------------------------------------------
def _rusage_v4(pid):
    """(own cpu s, reaped-children cpu s) of pid, or None."""
    buf = samplermod.ctypes.create_string_buffer(16 + 8 * 48)
    if samplermod._libproc.proc_pid_rusage(pid, samplermod.RUSAGE_INFO_V4, buf) != 0:
        return None
    v = samplermod._RU_STRUCT.unpack_from(buf, 16)
    k = samplermod.MACH_TO_NS * 1e-9
    return (v[0] + v[1]) * k, (v[10] + v[11]) * k


def tree_pids(root):
    pids = samplermod.list_pids()
    kids = {}
    for p in pids:
        kids.setdefault(samplermod.ppid_of(p), []).append(p)
    out, stack = [], [root]
    while stack:
        p = stack.pop()
        if p in out:
            continue
        out.append(p)
        stack.extend(kids.get(p, ()))
    return out


def tree_cpu(root):
    """CPU seconds of a live tree: Σ over live processes of own + reaped children (no double count:
    a live process is never in its parent's children time)."""
    if not root:
        return 0.0
    tot = 0.0
    for p in tree_pids(root):
        r = _rusage_v4(p)
        if r:
            tot += r[0] + r[1]
    return tot


class ForeignCpuWatch:
    """Marks a run when a process outside our tree uses more than `cores` cores over two consecutive
    intervals (KD-4: 'any process using more than one core')."""

    def __init__(self, own_tree_fn, cores=1.0, interval=2.0, helpers=BUILD_HELPERS, exe_fn=exe_path):
        self.own_tree_fn = own_tree_fn
        self.cores = cores
        self.interval = interval
        self.helpers = helpers
        self.exe_fn = exe_fn
        self.last = {}
        self.last_t = None
        self.hot = {}
        self.events = []
        self.helper_cpu = {}
        self.helper_max_cores = {}  # the highest per-interval rate of each helper, for re-validation
        self._names = {}
        self._paths = {}

    def name(self, pid):
        if pid not in self._names:
            self._names[pid] = samplermod.argv_of(pid)[:160]
        return self._names[pid]

    def path(self, pid):
        if pid not in self._paths:
            self._paths[pid] = self.exe_fn(pid)
        return self._paths[pid]

    def poll(self, now=None, sample=None):
        """`sample`: optional {pid: cpu_s} (tests); default reads every process."""
        now = time.time() if now is None else now
        if self.last_t is not None and now - self.last_t < self.interval:
            return []
        own = set(self.own_tree_fn()) | {os.getpid()}
        if sample is None:
            sample = {}
            for p in samplermod.list_pids():
                if p in own:
                    continue
                r = samplermod.rusage(p)
                if r:
                    sample[p] = r[2]
        new = []
        if self.last_t is not None:
            dt = now - self.last_t
            for p, c in sample.items():
                if p in own or p not in self.last:
                    continue
                rate = (c - self.last[p]) / dt
                if self.helpers and is_build_helper(self.path(p), self.helpers):
                    hk = os.path.basename(self.path(p))
                    self.helper_cpu[hk] = self.helper_cpu.get(hk, 0) + (c - self.last[p])
                    self.helper_max_cores[hk] = max(self.helper_max_cores.get(hk, 0.0), round(rate, 2))
                    continue
                nm = self.name(p)
                if rate > self.cores:
                    self.hot[p] = self.hot.get(p, 0) + 1
                    if self.hot[p] == 2:
                        ev = {"t": now, "pid": p, "cores": round(rate, 2), "cmd": nm}
                        self.events.append(ev)
                        new.append(ev)
                else:
                    self.hot.pop(p, None)
        self.last, self.last_t = sample, now
        return new


# --- Bazel ---------------------------------------------------------------------------------------
class Bazel:
    def __init__(self, output_base, repo=REPO, batch=False, startup=(), env=None):
        self.output_base = output_base
        self.repo = repo
        self.batch = batch
        self.startup = list(startup)
        self.env = env

    def argv(self, command, args):
        s = ["--output_base=" + self.output_base] + self.startup + (["--batch"] if self.batch else [])
        return [os.path.join(self.repo, "tool", "bazelw")] + s + [command] + list(args)

    def server_pid(self):
        return None if self.batch else lockmod.server_pid(self.output_base)

    def run_quiet(self, command, args=(), timeout=900):
        return subprocess.run(self.argv(command, args), cwd=self.repo, capture_output=True, text=True,
                              timeout=timeout, env=self.env)

    def info(self, keys):
        r = self.run_quiet("info", list(keys) + ["--lockfile_mode=error"])
        out = {}
        for ln in r.stdout.splitlines():
            k, _, v = ln.partition(": ")
            out[k.strip()] = v.strip()
        return out

    def shutdown(self):
        if not self.batch:
            self.run_quiet("shutdown", timeout=300)


MIN_BATTERY_PCT = 30


def battery_pct():
    m = re.search(r"(\d+)%", envmod.sh(["/usr/bin/pmset", "-g", "batt"]) or "")
    return int(m.group(1)) if m else None


def power_state():
    """Plan 04 §6.1: AC power and Low Power Mode off, else the run is marked."""
    src = envmod.power_source()
    out = envmod.sh(["/usr/bin/pmset", "-g"]) or ""
    m = re.search(r"(?:lowpowermode|powermode)\s+(\d+)", out)
    low = bool(m and m.group(1) != "0")
    return {"source": src, "low_power": low, "ok": src == "ac" and not low}


def instruments(d, explain, disk_cache):
    f = ["--profile=" + os.path.join(d, "trace.json.gz"), "--noslim_profile",
         "--experimental_profile_include_target_label", "--experimental_collect_worker_data_in_profiler",
         "--build_event_json_file=" + os.path.join(d, "bep.json"),
         "--execution_log_json_file=" + os.path.join(d, "exec.json"), "--noexecution_log_sort",
         "--disk_cache=" + (disk_cache or "")]
    if explain:
        f.append("--explain=" + os.path.join(d, "explain.log"))
    return f


def build_argv(bz, build, arm, d, explain=False, disk_cache=None, extra=(), bare=False):
    command, target_args = BUILDS[build]
    arm_flags = ARMS[arm][1]
    inst = ["--disk_cache=" + (disk_cache or "")] if bare else instruments(d, explain, disk_cache)
    return bz.argv(command, COMMON + arm_flags + inst + list(extra) + target_args)


def measure(argv, cwd, d, perf_lock, classes, env=None, log_name="bazel.log", extra_roots=None,
            poll=1.0, resident_fn=None):
    """One measured command (T-0097: shared by the Bazel builds and the stock analyzer, so both are
    measured the same way): the sampler on the client's tree plus `extra_roots()` (the Bazel
    server), the client's exit timed by a blocking wait4 and its reaped children's CPU, foreign CPU,
    the perf lock's contamination events, power and the tree's commit before and after.
    Returns {"stats": the common record, "peaks", "smp"}."""
    power0 = power_state()
    if not power0["ok"]:
        pct = battery_pct()
        if pct is not None and pct < MIN_BATTERY_PCT:
            raise SeriesFailure("battery at %d %% (< %d %%): no more builds on battery" % (
                pct, MIN_BATTERY_PCT))
    head0 = git_head(cwd)
    client = {"pid": None}

    def roots():
        r = [client["pid"]] if client["pid"] else []
        return r + (list(extra_roots()) if extra_roots else [])

    smp = samplermod.Sampler(roots, d, classes=classes, keep_argv=True)
    res = None
    if resident_fn:
        res = samplermod.Sampler(resident_fn, os.path.join(d, "resident"), classes=RESIDENT_CLASSES,
                                 group="resident", keep_argv=True)
    watch = ForeignCpuWatch(lambda: smp._tree | (res._tree if res else set()))
    ev0 = len(perf_lock.events) if perf_lock else 0
    log = open(os.path.join(d, log_name), "w")
    if res:
        res.start()
    smp.start()
    t0 = time.time()
    p = subprocess.Popen(argv, cwd=cwd, stdout=log, stderr=subprocess.STDOUT, env=env)
    client["pid"] = p.pid
    # The client is reaped by a blocking wait4 in its own thread, so its exit is timed exactly
    # (a poll loop quantised the wall time to the poll interval).
    done = {}

    def waiter():
        _pid, status, rus = os.wait4(p.pid, 0)
        done.update(t=time.time(), status=status, ru=rus)

    th = threading.Thread(target=waiter, daemon=True)
    th.start()
    while th.is_alive():
        if perf_lock:
            perf_lock.check()
        watch.poll()
        th.join(timeout=poll)
    p.returncode = os.waitstatus_to_exitcode(done["status"])
    ru = done["ru"]
    wall = done["t"] - t0
    log.close()
    peaks = smp.stop()
    res_stats = resident_stats(smp, res.stop(), res) if res else None
    cpu_client = ru.ru_utime + ru.ru_stime
    cont = (perf_lock.events[ev0:] if perf_lock else []) + watch.events
    power1 = power_state()
    head1 = git_head(cwd)
    if head0 != head1:  # someone moved the tree during the build: never a valid record
        cont = cont + [{"kind": "tree-moved", "before": head0, "after": head1}]
    if perf_lock is not None and not isinstance(perf_lock, SmokeLock) and \
            not (power0["ok"] and power1["ok"]):
        cont = cont + [{"kind": "power", "before": power0, "after": power1}]
    stats = {"argv": argv, "exit": p.returncode, "wall_s": round(wall, 3),
             "cpu_s": round(cpu_client, 2), "cpu_client_s": round(cpu_client, 2), "cpu_server_s": 0.0,
             "contaminated": bool(cont), "contamination": cont,
             "helper_cpu_s": {k: round(v, 1) for k, v in watch.helper_cpu.items()},
             "helper_max_cores": dict(watch.helper_max_cores),
             "sampler_t0": smp._t0, "dir": d, "tree_commit": head1,
             "tree_moved": [head0, head1] if head0 != head1 else None,
             "resident": res_stats}
    return {"stats": stats, "peaks": peaks, "smp": smp}


# --- the stock analyzer (T-0097) -----------------------------------------------------------------
# What a developer runs today, measured beside B4 with the same sampler and record shape. Both read
# the workspace's pub resolution (`.dart_tool/package_config.json`), which `setup_stock` writes.
#   SF: `flutter analyze`: the flutter tool starts `dart language-server`; its analysis cache is the
#       user's (~/.dartServer), so every SF build after the first of a machine is warm.
#   SD: `dart analyze --cache=<dir>`: the same analyzer with a cache the run owns: `clean` gives it a
#       fresh directory per repeat (nothing cached), the series reuses one (warm).
STOCK = {"SF": ["fvm", "flutter", "analyze", "--no-pub"], "SD": ["fvm", "dart", "analyze"]}
STOCK_EDITS = ["E01", "E02", "E03", "E04", "E30", "E31"]  # B4's edits without the regenerating ones
STOCK_TOOLS = ("tool/gen", "tool/mcgen", "tool/loc")  # standalone packages under the root, pub get'd
_ISSUE = re.compile(r"^\s*(error|warning|info) (?:•|-) .* (?:•|-) ([a-z0-9_]+)\s*$")


def stock_argv(kind, cache_dir=None):
    if kind not in STOCK:
        raise SeriesFailure("unknown stock analyzer kind %r (SF or SD)" % kind)
    argv = list(STOCK[kind])
    if kind == "SD" and cache_dir:
        argv.append("--cache=" + cache_dir)
    return argv


def stock_issues(text):
    """{severity: n} and {code: n} of an analyzer's text output (`flutter analyze` prints `•`,
    `dart analyze` `-`)."""
    sev, codes = {"error": 0, "warning": 0, "info": 0}, {}
    for ln in text.splitlines():
        m = _ISSUE.match(ln)
        if m:
            sev[m.group(1)] += 1
            codes[m.group(2)] = codes.get(m.group(2), 0) + 1
    return {"by_severity": sev, "by_code": codes, "total": sum(sev.values())}


def derive_samples(peaks, smp):
    """The sampler's part of a record: tree and class peaks, peak attribution, top processes."""
    by_class = {k: v["peak_footprint"] for k, v in peaks["by_class"].items()}
    at_peak = {}
    t_peak = peaks["tree_peak_footprint_t"]
    for t, _p, _pp, c, fp, _rss, _cpu in smp.rows:
        if t == t_peak:
            at_peak[c] = at_peak.get(c, 0) + fp
    class_sum, cur = {}, {}
    for t, _p, _pp, c, fp, _rss, _cpu in smp.rows:
        cur.setdefault(t, {}).setdefault(c, 0)
        cur[t][c] += fp
    for m in cur.values():
        for c, v in m.items():
            class_sum[c] = max(class_sum.get(c, 0), v)
    return {"tree_peak_footprint": peaks["tree_peak_footprint"], "tree_peak_rss": peaks["tree_peak_rss"],
            "class_peak_footprint": by_class, "class_sum_peak_footprint": class_sum,
            "at_peak_by_class": at_peak, "top_processes": peaks.get("top_processes", [])[:15],
            "samples": peaks["samples"]}


def run_stock(repo, kind, d, perf_lock=None, cache_dir=None, classes=None, poll=1.0, env=None):
    """One measured stock-analyzer run in `repo` (T-0097-AC1): the record has B4's shape (`build`
    is SF or SD, `arm` is "-"), no Bazel fields (spawns, BEP, trace: None), plus `issues`. The
    analyzer's exit code is recorded, never required: the stock check exits 1 on any issue, and the
    workspace has issues outside every Bazel target (the T-0097 parity table)."""
    d = fresh_dir(d)
    m = measure(stock_argv(kind, cache_dir), repo, d, perf_lock, classes, env=env,
                log_name="analyze.log", poll=poll)
    stats = m["stats"]
    stats.update({"build": kind, "arm": "-", "bare": True, "exec_log_present": True,
                  "cache_dir": cache_dir, "executed_spawns": None, "spawns": None,
                  "exec_by_mnemonic": None, "phases_ms": None, "critical_path": None, "bep": {},
                  "wall_precise_s": stats["wall_s"], "launch_s": 0.0})
    stats.update(derive_samples(m["peaks"], m["smp"]))
    with open(os.path.join(d, "analyze.log")) as f:
        stats["issues"] = stock_issues(f.read())
    with open(os.path.join(d, "stats.json"), "w") as f:
        json.dump(stats, f, indent=1, sort_keys=True)
    return stats


def setup_stock(repo, log_dir):
    """`pub get` (offline) at the workspace root and in the standalone tool packages, so the stock
    analyzer resolves what a developer's checkout resolves (untimed; recorded)."""
    out = []
    for rel, argv in [("", ["fvm", "flutter", "pub", "get", "--offline"])] + \
            [(t, ["fvm", "dart", "pub", "get", "--offline"]) for t in STOCK_TOOLS]:
        cwd = os.path.join(repo, rel) if rel else repo
        if not os.path.isdir(cwd):
            continue
        t0 = time.time()
        p = subprocess.run(argv, cwd=cwd, capture_output=True, text=True, timeout=1800)
        with open(os.path.join(log_dir, "pub-get-%s.log" % (rel.replace("/", "_") or "root")), "w") as f:
            f.write((p.stdout or "") + (p.stderr or ""))
        out.append({"dir": rel or ".", "exit": p.returncode, "s": round(time.time() - t0, 1)})
        if p.returncode != 0:
            raise SeriesFailure("`%s` in %s exited %d" % (" ".join(argv), cwd, p.returncode))
    return out


def run_build(bz, build, arm, d, perf_lock=None, explain=False, disk_cache=None, classes=None,
              keep_outputs=False, poll=1.0, bare=False, resident_fn=None):
    """One measured Bazel invocation. Returns the stats dict (also written to d/stats.json).
    `bare`: no profile, BEP or exec log (the instrument-overhead control).
    `resident_fn` (T-0089, the dev-session cell): a callable returning the root pids of a resident
    load (the task's Simulator and the app). Its tree is sampled on its own (`resident` in the
    stats: peak, mean, CPU, and the peak of Bazel tree + resident summed per sample); it is neither
    part of the Bazel tree's numbers nor foreign CPU.
    If `d` already holds a measurement (a re-run under the same run id), a fresh `d-aN` is used."""
    d = fresh_dir(d)
    argv = build_argv(bz, build, arm, d, explain, disk_cache, bare=bare)
    srv = bz.server_pid()
    cpu_srv0 = tree_cpu(srv) if srv else 0.0
    m = measure(argv, bz.repo, d, perf_lock, classes, env=bz.env, log_name="bazel.log",
                extra_roots=lambda: [s for s in [bz.server_pid()] if s], poll=poll,
                resident_fn=resident_fn)
    srv_after = bz.server_pid()
    cpu_srv = (tree_cpu(srv_after) - cpu_srv0) if srv_after else 0.0
    stats = m["stats"]
    stats.update({"build": build, "arm": arm, "bare": bare,
                  "cpu_s": round(stats["cpu_client_s"] + max(cpu_srv, 0.0), 2),
                  "cpu_server_s": round(cpu_srv, 2),
                  "exec_log_present": bare or os.path.exists(os.path.join(d, "exec.json"))})
    stats.update(derive(d, m["peaks"], m["smp"], keep_outputs))
    # Issue 1: everything the report needs is fixed in the record at measure time, so a re-run that
    # reuses a cell name can never pair an old record with new raw files.
    bw = ((stats.get("bep") or {}).get("timing_ms") or {}).get("wallTimeInMs")
    launch = (stats.get("phases_ms") or {}).get("Launch Blaze", 0.0)
    stats["launch_s"] = round(launch / 1000.0, 3)
    stats["wall_precise_s"] = round((bw + launch) / 1000.0, 3) if bw is not None else None
    with open(os.path.join(d, "stats.json"), "w") as f:
        json.dump(stats, f, indent=1, sort_keys=True)
    return stats


# The resident load of a dev session (T-0089): the app, then the Simulator's own processes.
RESIDENT_CLASSES = [["app", ["mini_client_ios"]],
                    ["springboard", ["SpringBoard"]],
                    ["simulator", ["launchd_sim", "CoreSimulator", "RuntimeRoot"]]]


def resident_stats(smp, rpeaks, res):
    """The resident load beside one build: its own peak and mean Σfootprint, its CPU, and the peak
    over time of Bazel tree + resident (samples paired by wall-clock time, nearest neighbour)."""
    rows = res.tree  # (t, Σfp, Σrss, n), t relative to res._t0
    if not rows:
        return {"peak_footprint": 0, "mean_footprint": 0, "samples": 0, "total_peak_footprint": None}
    off = res._t0 - smp._t0
    rt = [(t + off, fp) for t, fp, _r, _n in rows]
    j, total = 0, 0
    for t, fp, _r, _n in smp.tree:
        while j + 1 < len(rt) and abs(rt[j + 1][0] - t) <= abs(rt[j][0] - t):
            j += 1
        total = max(total, fp + rt[j][1])
    cpu = {}
    for _t, p, _pp, _c, _fp, _rss, cpu_s in res.rows:
        cpu.setdefault(p, [cpu_s, cpu_s])[1] = cpu_s
    return {"peak_footprint": max(fp for _t, fp in rt),
            "mean_footprint": int(sum(fp for _t, fp in rt) / len(rt)), "samples": len(rt),
            "total_peak_footprint": total or None,
            "class_peak_footprint": {k: v["peak_footprint"]
                                     for k, v in (rpeaks or {}).get("by_class", {}).items()},
            "cpu_s": round(sum(b - a for a, b in cpu.values()), 2),
            "top_processes": (rpeaks or {}).get("top_processes", [])[:8]}


def derive(d, peaks, smp, keep_outputs=False):
    """Everything computed from the files of one invocation."""
    bep = buildstats.parse_bep(os.path.join(d, "bep.json"))
    trace = buildstats.load_trace(os.path.join(d, "trace.json.gz"))
    totals, windows = buildstats.phases(trace)
    ph_peak, fam_peak = buildstats.phase_peaks(smp.tree, smp._t0, windows,
                                               buildstats.action_intervals(trace))
    ex = buildstats.parse_exec(os.path.join(d, "exec.json"), keep_outputs=keep_outputs)
    if keep_outputs:
        with open(os.path.join(d, "spawn_outputs.json"), "w") as f:
            json.dump(ex.pop("outputs", {}), f)  # an empty or missing log has no outputs
    cp = buildstats.critical_path(trace)
    # The sampler's part (peak attribution: Σ footprint per class at the tree peak; the peak of
    # each class's Σ over time) is shared with the stock analyzer's records (T-0097).
    out = derive_samples(peaks, smp)
    out.update({
        "bep": bep, "phases_ms": totals, "critical_path": cp,
        "phase_peak_footprint": ph_peak, "family_peak_footprint": fam_peak,
        "executed_spawns": ex["executed"], "spawn_cache_hits": ex["cache_hits"], "spawns": ex["spawns"],
        "exec_by_mnemonic": ex["by_mnemonic"], "exec_wall_s_by_mnemonic": ex["exec_wall_s_by_mnemonic"],
        "pairs_executed": ex["pairs_executed"], "spawn_runners": ex["runners"],
        "inputs_total": ex["inputs_total"], "max_inputs": ex["max_inputs"],
        "actions_executed": bep.get("actions_executed"),
        "action_cache_hits": (bep.get("action_cache") or {}).get("hits"),
    })
    return out


def minimality(executed_pairs, exp):
    """K4 against resolved bounds: `exp` = {"lo": [[m, l]…], "hi": [[m, l]…]}. First-party only."""
    o = {tuple(p) for p in executed_pairs if p[1].startswith("//")}
    lo = {tuple(p) for p in exp["lo"]}
    hi = {tuple(p) for p in exp["hi"]} | lo
    prec = (len(o & hi) / len(o)) if o else 1.0
    rec = (len(o & lo) / len(lo)) if lo else 1.0
    extra = sorted(o - hi)
    missing = sorted(lo - o)
    return {"O": len(o), "E_lo": len(lo), "E_hi": len(hi), "precision": round(prec, 4),
            "recall": round(rec, 4), "over": [list(x) for x in extra], "missing": [list(x) for x in missing]}


# --- the run -------------------------------------------------------------------------------------
class Run:
    def __init__(self, run_id, repo=REPO):
        self.id = run_id
        self.repo = repo
        # T-0089 (P-135 b): one id per invocation, in every record, so a summary never pairs records
        # of two invocations that reused a run id.
        self.invocation = "%d-%d" % (int(time.time() * 1000), os.getpid())
        # T-0089 (--tree): the ref asked for and the commit of the private clone that is built.
        self.tree = None  # {"ref", "commit", "root"} when the run builds a private clone
        self.extra_own_pids = []  # the dev-session cell's own launchd_sim: never an intruder
        self.dir = os.path.join(OUT_ROOT, run_id)
        os.makedirs(self.dir, exist_ok=True)
        self.editor = editsmod.Editor(repo, os.path.join(self.dir, editsmod.STATE_NAME))
        self.classes = samplermod.load_classes(os.path.join(HERE, "classes_v2.json"))
        self.expected = None
        p = os.path.join(self.dir, "expected.json")
        if os.path.exists(p):
            with open(p) as f:
                self.expected = json.load(f)
        self.results_path = os.path.join(self.dir, "results.jsonl")
        self.smoke = False
        self.counts_only = False  # battery: counts, hit rates and bytes only, never timings
        self.shared_machine = False  # counts on a machine other crew are using (no exclusivity)

    def record(self, rec):
        rec = dict(rec)
        rec["recorded"] = time.time()
        rec["invocation"] = self.invocation
        if self.tree:
            rec["tree"] = {"ref": self.tree["ref"], "commit": self.tree["commit"]}
            built = (rec.get("stats") or {}).get("tree_commit")
            if built is not None and built != self.tree["commit"]:
                # Written (so the evidence shows it), then the cell fails: never aggregated.
                rec["tree_mismatch"] = built
                with open(self.results_path, "a") as f:
                    f.write(json.dumps(rec, sort_keys=True) + "\n")
                raise SeriesFailure("built commit %s is not the tree %s asked for (%s)" % (
                    built, self.tree["commit"], self.tree["ref"]))
        if self.counts_only:
            rec["counts_only"] = "battery: counts and bytes only, timings not reported"
        # Issue 1: explicit, so counts-only or smoke records can never be averaged with timed ones.
        rec["timing_valid"] = not (self.counts_only or self.smoke or self.shared_machine)
        if self.shared_machine:
            rec["shared_machine"] = "counts only on a shared machine: timings never reported"
        with open(self.results_path, "a") as f:
            f.write(json.dumps(rec, sort_keys=True) + "\n")

    def cell_dir(self, *parts):
        d = os.path.join(self.dir, *parts)
        os.makedirs(d, exist_ok=True)
        return d

    def exp_for(self, build, eid):
        if not self.expected:
            return None
        return self.expected.get("edits", {}).get(eid, {}).get(build)

    def lean(self, s):
        """The stats kept in results.jsonl (the full file stays in the cell dir)."""
        keep = ("build", "arm", "exit", "wall_s", "cpu_s", "cpu_client_s", "cpu_server_s",
                "contaminated", "contamination", "tree_peak_footprint", "tree_peak_rss",
                "class_peak_footprint", "class_sum_peak_footprint", "at_peak_by_class",
                "phase_peak_footprint", "family_peak_footprint", "phases_ms", "critical_path",
                "executed_spawns", "spawn_cache_hits", "spawns", "exec_by_mnemonic",
                "actions_executed", "action_cache_hits", "inputs_total", "max_inputs",
                "exec_wall_s_by_mnemonic", "spawn_runners", "top_processes", "helper_cpu_s",
                "pairs_executed", "wall_precise_s", "launch_s", "helper_max_cores",
                "exec_log_present", "bare", "tree_commit", "tree_moved", "resident",
                "issues", "cache_dir", "bazel_links")  # T-0097: the stock analyzer's records
        out = {k: s.get(k) for k in keep}
        if s.get("dir"):
            out["dir"] = os.path.relpath(s["dir"], self.dir)
        b = s.get("bep", {})
        out["bep"] = {k: b.get(k) for k in ("by_mnemonic", "runners", "action_cache", "timing_ms",
                                            "heap", "tests", "exit_name", "workers", "worker_pools",
                                            "actions_created", "artifacts")}
        return out


def cooldown(min_s=COOLDOWN_S, max_load=2.0, max_extra_s=240):
    """Plan 04 §6.1: a 60 s idle cool-down, then (bounded) until the 1-min load is below max_load."""
    time.sleep(min_s)
    t0 = time.time()
    while os.getloadavg()[0] >= max_load and time.time() - t0 < max_extra_s:
        time.sleep(10)
    return round(os.getloadavg()[0], 2)


def apply_edit(editor, e, k):
    """Apply variant k; an edit to a generator input also regenerates (ADR-0019). The
    regeneration's own time is in `editor.last_regen`, never in the build. A failed regeneration
    fails the cell."""
    if e.regen and not editor.regen and os.path.exists(os.path.join(editor.root, "MODULE.bazel")):
        # A real workspace that cannot regenerate (the unit tests' trees have no MODULE.bazel).
        raise SeriesFailure("%s edits a generator input but the tree at %s does not regenerate: its "
                            "generated code would go stale" % (e.id, editor.root))
    try:
        editor.apply(e, k)
    except editsmod.RegenFailed as ex:
        raise SeriesFailure("%s v%d: %s" % (e.id, k, ex))
    return editor.last_regen_rec()


def measured_edit(run, bz, build, arm, eid, k, perf_lock, label, max_attempts=3):
    """Apply variant k (then k+1… if contaminated) and build; returns (stats, next k, dir, regen)."""
    e = editsmod.EDITS[eid]
    for _ in range(max_attempts):
        regen = apply_edit(run.editor, e, k)
        d = run.cell_dir(build + "-" + arm, "warm", eid, "v%d" % k)
        s = run_build(bz, build, arm, d, perf_lock, explain=True, classes=run.classes)
        k += 1
        require_ok(s, "%s %s variant %d" % (build, eid, k - 1), editsmod.expected_exit(e, build))
        if not s["contaminated"] or run.smoke or run.counts_only:  # timings never reported
            return s, k, s["dir"], regen
        run.record(dict({"cell": label, "variant": k - 1, "discarded": "contaminated",
                         "contamination": s["contamination"]}, **regen))
    raise SeriesFailure("%s %s: %d contaminated attempts in a row" % (build, eid, max_attempts))


def run_series(run, build, arm, perf_lock, edit_ids=None, repeats=None, n_null=N_REPEATS,
               n_nr=NR_REPEATS):
    """Warm-server series (KD-8): clean (unmeasured), N, NR, then edits (warm-up + measured)."""
    ob = OB_PREFIX + "%s-%s-%s" % (run.id, build, arm)
    rm_tree(ob)
    bz = Bazel(ob, run.repo, startup=ARMS[arm][0])
    edit_ids = SERIES_EDITS[build] if edit_ids is None else edit_ids
    try:
        d = run.cell_dir(build + "-" + arm, "warm", "clean")
        s = run_build(bz, build, arm, d, perf_lock, classes=run.classes)
        require_ok(s, "%s warm clean build" % build)
        run.record({"cell": "%s-%s-warmclean" % (build, arm), "stats": run.lean(s),
                    "du_output_base_kb": du_kb(ob)})
        buildstats.gzip_file(os.path.join(s["dir"], "exec.json"))
        run.record({"cell": "%s-%s-resident-after-clean" % (build, arm),
                    "resident": resident_snapshot(bz, run.cell_dir(build + "-" + arm, "warm", "resident-clean"),
                                                  run.classes)})
        for i in range(n_null):
            d = run.cell_dir(build + "-" + arm, "warm", "N", "r%d" % i)
            s = run_build(bz, build, arm, d, perf_lock, explain=True, classes=run.classes)
            require_ok(s, "null build %d" % i)
            check_null(s, "null build %d" % i)
            run.record({"cell": "%s-%s-N" % (build, arm), "repeat": i, "stats": run.lean(s)})
        for i in range(n_nr):
            bz.shutdown()
            d = run.cell_dir(build + "-" + arm, "warm", "NR", "r%d" % i)
            s = run_build(bz, build, arm, d, perf_lock, explain=True, classes=run.classes)
            require_ok(s, "null build after restart %d" % i)
            check_null(s, "null build after restart %d" % i)
            heap = bz.info(["used-heap-size-after-gc", "used-heap-size", "peak-heap-size",
                            "committed-heap-size", "max-heap-size"])
            run.record({"cell": "%s-%s-NR" % (build, arm), "repeat": i, "stats": run.lean(s),
                        "heap": heap})
        for eid in edit_ids:
            reps = repeats if repeats is not None else REPEATS[build]
            if (build, eid) == NOISE[:2] and repeats is None:
                reps = NOISE[2]
            label = "%s-%s-%s" % (build, arm, eid)
            du0 = du_kb(ob) if eid == "E01" else None
            k = 1
            # One unmeasured warm-up variant of the kind (plan 04 §6.1).
            regen = apply_edit(run.editor, editsmod.EDITS[eid], k)
            d = run.cell_dir(build + "-" + arm, "warm", eid, "warmup")
            s = run_build(bz, build, arm, d, perf_lock, explain=True, classes=run.classes)
            require_ok(s, "%s warm-up" % label, editsmod.expected_exit(editsmod.EDITS[eid], build))
            if regen:
                run.record(dict({"cell": label + "-warmup", "variant": k}, **regen))
            k += 1
            for i in range(reps):
                s, k, d, regen = measured_edit(run, bz, build, arm, eid, k, perf_lock, label)
                rec = dict({"cell": label, "repeat": i, "variant": k - 1, "stats": run.lean(s)},
                           **regen)
                exp = run.exp_for(build, eid)
                if exp and arm == "A":  # T-0097: the checks-only build runs no kernel, link or test
                    exp = editsmod.analyze_only(exp)
                if exp:
                    rec["minimality"] = minimality(s["pairs_executed"], exp)
                run.record(rec)
            if du0 is not None:
                run.record({"cell": label + "-du", "du_before_kb": du0, "du_after_kb": du_kb(ob),
                            "builds": reps + 1})
        run.record({"cell": "%s-%s-resident-after-edits" % (build, arm),
                    "resident": resident_snapshot(bz, run.cell_dir(build + "-" + arm, "warm", "resident-edits"),
                                                  run.classes)})
        # Restore the tree and check that the restored state builds to a 0-action null build.
        run.editor.revert_all()
        d = run.cell_dir(build + "-" + arm, "warm", "restore")
        s = run_build(bz, build, arm, d, perf_lock, classes=run.classes)
        require_ok(s, "%s restore build" % build)
        d = run.cell_dir(build + "-" + arm, "warm", "restore-null")
        s = run_build(bz, build, arm, d, perf_lock, explain=True, classes=run.classes)
        require_ok(s, "%s null build after the restore" % build)
        check_null(s, "null build after the series was reverted")
        run.record({"cell": "%s-%s-restored" % (build, arm), "stats": run.lean(s)})
    finally:
        run.editor.revert_all()
        bz.shutdown()
        rm_tree(ob)


def summarize_resident(procs):
    """procs: [(class, footprint, argv)] of one idle sample of a server tree (T-0097, question 3):
    the tree's total, and per class the number of processes, their sum and the largest. Worker
    processes are named by the tool they run (the argv's snapshot or script), so the analyzer's
    workers can be told from the kernel's."""
    by, workers = {}, []
    for c, fp, a in procs:
        b = by.setdefault(c, {"n": 0, "sum": 0, "max": 0})
        b["n"] += 1
        b["sum"] += fp
        b["max"] = max(b["max"], fp)
        if c != "bazel-server":
            tool = re.findall(r"[\w.-]+\.(?:snapshot|dart|aot|jar)\b", a)
            workers.append({"class": c, "footprint": fp, "tool": tool[-1] if tool else a[-80:]})
    workers.sort(key=lambda w: -w["footprint"])
    return {"total_footprint": sum(fp for _c, fp, _a in procs), "processes": len(procs),
            "by_class": by, "workers": workers[:40]}


def resident_snapshot(bz, d, classes, seconds=3.0, interval=0.5):
    """What stays resident after a build: the idle server tree (server and persistent workers)
    sampled for `seconds`; the last sample is summarised (summarize_resident). None without a
    server."""
    srv = bz.server_pid()
    if not srv:
        return None
    smp = samplermod.Sampler([srv], d, interval=interval, classes=classes, keep_argv=True)
    smp.start()
    time.sleep(seconds)
    smp.stop()
    if not smp.rows:
        return None
    t_last = smp.rows[-1][0]
    argv = {k[0]: v[2] for k, v in smp.procs.items()}
    procs = [(c, fp, argv.get(p, "")) for t, p, _pp, c, fp, _rss, _cpu in smp.rows if t == t_last]
    return summarize_resident(procs)


# --- the stock analyzer's cells (T-0097-AC1) -----------------------------------------------------
def bazel_links(root):
    """The `bazel-*` convenience links in a tree's root: {name, target, live}. The stock analyzer
    walks every directory under the root, and these links lead into the output base (T-0097)."""
    out = []
    for n in sorted(os.listdir(root)):
        p = os.path.join(root, n)
        if n.startswith("bazel-") and os.path.islink(p):
            out.append({"name": n, "target": os.readlink(p), "live": os.path.exists(p)})
    return out


def drop_bazel_links(root):
    for lk in bazel_links(root):
        os.remove(os.path.join(root, lk["name"]))


def ensure_stock_setup(run):
    if getattr(run, "stock_setup", None) is not None:
        return run.stock_setup
    if not run.tree:
        raise SeriesFailure("the stock analyzer's cells run `pub get` in the tree: they need --tree")
    res = setup_stock(run.repo, run.cell_dir("stock-setup"))
    run.record({"cell": "stock-setup", "pub_get": res})
    run.stock_setup = res
    return res


def make_links(run, perf_lock):
    """A lint build (unmeasured) in an output base the cell owns, which leaves live `bazel-*`
    links in the tree's root, as a developer's checkout has them. Returns its Bazel."""
    bz = Bazel(OB_PREFIX + "%s-links" % run.id, run.repo)
    rm_tree(bz.output_base)
    s = run_build(bz, "B4", "D", run.cell_dir("stock-links", "build"), perf_lock, classes=run.classes)
    require_ok(s, "the lint build that makes the bazel-* links")
    run.record({"cell": "stock-links-build", "stats": run.lean(s), "bazel_links": bazel_links(run.repo)})
    return bz


def stock_rec(run, rec, s):
    """A measured stock record; a contaminated one in a timed run is marked discarded (the stock
    cells do not re-measure: a report drops it and the TL re-runs the cell)."""
    rec = dict(rec, stats=run.lean(s))
    if s.get("contaminated") and not (run.smoke or run.counts_only or run.shared_machine):
        rec["discarded"] = "contaminated"
    return rec


def stock_cache(run, kind, tag):
    return OB_PREFIX + "%s-%s-cache-%s" % (run.id, kind, tag) if kind == "SD" else None


# T-0097: the root options file with the `bazel-*` links excluded (the change measured by
# `…:links+excluded`; applied and reverted by the run's editor, never a corpus edit).
EXCLUDE_LINKS = editsmod.Edit(
    "X01", "exclude bazel-* from the stock analyzer", "analysis_options.yaml",
    [editsmod.Replace("analyzer:\n  exclude:\n",
                      "analyzer:\n  exclude:\n    - \"bazel-*\" # mc-perf X01\n    - \"bazel-*/**\" # mc-perf X01\n")],
    [], {})


def run_stock_cell(run, kind, mode, perf_lock, repeats, links=None):
    """`stock:SD:clean` (a fresh cache per repeat), `stock:SD:warm`, `stock:SF:warm` (one unmeasured
    warm-up, then `repeats`). `links`: None removes any `bazel-*` links first; "links" measures
    with live links in the root (a developer's checkout; one lint build first, unmeasured);
    "links+excluded" measures that, then the same with `bazel-*/**` excluded in the root options
    file (EXCLUDE_LINKS). Records `<kind>-<mode>[-links|-links-excluded]`."""
    if kind == "SF" and mode == "clean":
        raise SeriesFailure("SF has no clean mode: `flutter analyze` keeps its cache in ~/.dartServer")
    if mode not in ("clean", "warm"):
        raise SeriesFailure("stock mode %r: clean or warm" % mode)
    if links not in (None, "links", "links+excluded"):
        raise SeriesFailure("stock links mode %r: links or links+excluded" % links)
    ensure_stock_setup(run)
    lbz = make_links(run, perf_lock) if links else None
    if not links:
        drop_bazel_links(run.repo)
    variants = [("", False)] if not links else [("-links", False)] + (
        [("-links-excluded", True)] if links == "links+excluded" else [])
    caches = []
    try:
        for suffix, exclude in variants:
            label = "%s-%s%s" % (kind, mode, suffix)
            if exclude:
                apply_edit(run.editor, EXCLUDE_LINKS, 1)
            if mode == "warm":
                cache = stock_cache(run, kind, "warm" + suffix)
                caches.append(cache)
                rm_tree(cache)
                s = run_stock(run.repo, kind, run.cell_dir("stock", label, "warmup"), perf_lock, cache,
                              run.classes)
                run.record({"cell": label + "-warmup", "stats": run.lean(s),
                            "bazel_links": bazel_links(run.repo)})
            for i in range(repeats):
                if mode == "clean":
                    cache = stock_cache(run, kind, "r%d%s" % (i, suffix))
                    caches.append(cache)
                    rm_tree(cache)
                    load = round(os.getloadavg()[0], 2) if run.counts_only else cooldown()
                else:
                    load = round(os.getloadavg()[0], 2)
                s = run_stock(run.repo, kind, run.cell_dir("stock", label, "r%d" % i), perf_lock, cache,
                              run.classes)
                s["bazel_links"] = bazel_links(run.repo)
                run.record(stock_rec(run, {"cell": label, "repeat": i, "load_before": load}, s))
                if mode == "clean":
                    rm_tree(cache)
            if exclude:
                run.editor.revert(EXCLUDE_LINKS)
    finally:
        run.editor.revert(EXCLUDE_LINKS)
        for c in caches:
            rm_tree(c)
        if lbz is not None:
            lbz.shutdown()
            rm_tree(lbz.output_base)
            drop_bazel_links(run.repo)


def run_stock_series(run, kind, perf_lock, edit_ids=None, repeats=None, n_null=N_REPEATS):
    """The stock analyzer's edit series, as B4's: on a warm cache (SD: the run's own; SF: the
    user's), one unmeasured warm-up, `n_null` runs with nothing changed (`<kind>-N`), then each edit
    of STOCK_EDITS: a warm-up variant and `repeats` measured variants (`<kind>-<edit>`). Stock
    re-analyses the whole root each time; the analysis cache is what an edit can reuse."""
    ensure_stock_setup(run)
    drop_bazel_links(run.repo)
    edit_ids = STOCK_EDITS if edit_ids is None else edit_ids
    cache = stock_cache(run, kind, "series")
    rm_tree(cache)
    reps = repeats if repeats is not None else REPEATS["B4"]
    try:
        s = run_stock(run.repo, kind, run.cell_dir("stock", kind + "-series", "warmup"), perf_lock,
                      cache, run.classes)
        run.record({"cell": "%s-series-warmup" % kind, "stats": run.lean(s)})
        for i in range(n_null):
            s = run_stock(run.repo, kind, run.cell_dir("stock", kind + "-series", "N", "r%d" % i),
                          perf_lock, cache, run.classes)
            run.record(stock_rec(run, {"cell": "%s-N" % kind, "repeat": i}, s))
        for eid in edit_ids:
            e = editsmod.EDITS[eid]
            k = 1
            regen = apply_edit(run.editor, e, k)
            s = run_stock(run.repo, kind, run.cell_dir("stock", kind + "-series", eid, "warmup"), perf_lock,
                          cache, run.classes)
            if regen:
                run.record(dict({"cell": "%s-%s-warmup" % (kind, eid), "variant": k}, **regen))
            for i in range(reps):
                k += 1
                regen = apply_edit(run.editor, e, k)
                s = run_stock(run.repo, kind, run.cell_dir("stock", kind + "-series", eid, "v%d" % k),
                              perf_lock, cache, run.classes)
                run.record(stock_rec(run, dict({"cell": "%s-%s" % (kind, eid), "repeat": i,
                                                "variant": k}, **regen), s))
    finally:
        run.editor.revert_all()
        rm_tree(cache)


def run_e16(run, build, perf_lock, repeats=5, arm="D"):
    """E16 control: with a private, fresh disk cache, apply E01 → build → revert → build. The second
    build must execute 0 spawns: all disk-cache hits."""
    ob = OB_PREFIX + "%s-%s-e16" % (run.id, build)
    dc = OB_PREFIX + "%s-%s-e16-disk" % (run.id, build)
    for p in (ob, dc):
        rm_tree(p)
    bz = Bazel(ob, run.repo, startup=ARMS[arm][0])
    try:
        d = run.cell_dir(build + "-E16", "clean")
        s = run_build(bz, build, arm, d, perf_lock, disk_cache=dc, classes=run.classes)
        require_ok(s, "E16 base build")
        e = editsmod.EDITS["E01"]
        for i in range(repeats):
            k = 101 + i
            run.editor.apply(e, k)
            d = run.cell_dir(build + "-E16", "apply-v%d" % k)
            require_ok(run_build(bz, build, arm, d, perf_lock, disk_cache=dc, classes=run.classes),
                       "E16 apply build v%d" % k)
            run.editor.revert(e)
            d = run.cell_dir(build + "-E16", "revert-v%d" % k)
            s = run_build(bz, build, arm, d, perf_lock, explain=True, disk_cache=dc, classes=run.classes)
            require_ok(s, "E16 revert build v%d" % k)
            run.record({"cell": "%s-%s-E16" % (build, arm), "repeat": i, "variant": k,
                        "stats": run.lean(s), "e16_pass": s["executed_spawns"] == 0 and s["exit"] == 0})
    finally:
        run.editor.revert_all()
        bz.shutdown()
        rm_tree(ob)
        rm_tree(dc)


DEV_EDITS = ("E01", "E03")
DEV_PHASES = ("quiet", "dev", "quiet2")  # quiet twin, resident load, quiet twin again (drift control)


def find_ipa(output_base):
    import glob
    hits = sorted(glob.glob(os.path.join(output_base, "execroot", "_main", "bazel-out", "*", "bin",
                                         "app", "mini_client", "mini_client_ios.ipa")))
    if not hits:
        raise SeriesFailure("no mini_client_ios.ipa in %s" % output_base)
    return hits[-1]


def run_devsession(run, perf_lock, edit_ids=DEV_EDITS, repeats=3, sim_factory=None,
                   install_and_launch=None, settle_s=20):
    """T-0089 item 8, plan 04 B5 and §7's resident load: B1 edits while the task's Simulator and the
    app run, against the same edits with nothing running, on one warm server.

    Order: clean (unmeasured), a null build that must execute 0 actions, one warm-up variant per
    edit; then `repeats` fresh variants of each edit per phase: `quiet` (no Simulator), `dev`
    (`mc-T-0089-perf` booted, the app this build produced installed and launched; its tree is the
    resident load, sampled apart from Bazel's), `quiet2` (Simulator deleted again). Records:
    `B1-D-<edit>-<phase>`; a dev record's `stats.resident` has the resident peak and the total
    (Bazel tree + resident) peak. Hot reload is not measured: the rules' dev tool is gone (plan 06
    delta 17), so a dev-session edit is a rebuild."""
    import appmem as appmemmod
    build, arm = "B1", "D"
    ob = OB_PREFIX + "%s-%s-dev" % (run.id, build)
    rm_tree(ob)
    bz = Bazel(ob, run.repo, startup=ARMS[arm][0])
    sim = (sim_factory or appmemmod.Simulator)()
    roots = []
    k = {}

    def launch(udid, ipa):
        app = appmemmod.unpack(ipa, run.cell_dir(build + "-" + arm, "dev", "app-bundle"))
        appmemmod.simctl("install", udid, app)
        out = appmemmod.simctl("launch", udid, appmemmod.BUNDLE_ID)
        return int(out.strip().rsplit(":", 1)[-1])

    try:
        s = run_build(bz, build, arm, run.cell_dir(build + "-" + arm, "dev", "clean"), perf_lock,
                      classes=run.classes)
        require_ok(s, "dev session clean build")
        s = run_build(bz, build, arm, run.cell_dir(build + "-" + arm, "dev", "null"), perf_lock,
                      explain=True, classes=run.classes)
        require_ok(s, "dev session null build")
        check_null(s, "dev session null build")
        ipa = find_ipa(ob)
        for eid in edit_ids:
            k[eid] = 1
            apply_edit(run.editor, editsmod.EDITS[eid], 1)
            require_ok(run_build(bz, build, arm, run.cell_dir(build + "-" + arm, "dev", eid, "warmup"),
                                 perf_lock, explain=True, classes=run.classes), "dev %s warm-up" % eid)
        for phase in DEV_PHASES:
            if phase == "dev":
                udid = sim.create()
                pid = (install_and_launch or launch)(udid, ipa)
                time.sleep(settle_s)
                lsim = appmemmod.launchd_sim_pid(udid)
                roots[:] = [lsim] if lsim else []
                run.extra_own_pids[:] = roots  # our own Simulator is not an intruder
                run.record({"cell": "%s-%s-dev-resident" % (build, arm), "udid": udid, "app_pid": pid,
                            "launchd_sim": lsim, "app": appmemmod.footprint(pid) if pid else None,
                            "simulator": appmemmod.simulator_memory(udid, pid)})
            elif phase == "quiet2":
                sim.delete()
                roots[:] = []
                run.extra_own_pids[:] = []
            for eid in edit_ids:
                for i in range(repeats):
                    k[eid] += 1
                    regen = apply_edit(run.editor, editsmod.EDITS[eid], k[eid])
                    st = run_build(bz, build, arm,
                                   run.cell_dir(build + "-" + arm, "dev", phase, eid, "v%d" % k[eid]),
                                   perf_lock, explain=True, classes=run.classes,
                                   resident_fn=(lambda: list(roots)) if phase == "dev" else None)
                    require_ok(st, "dev %s %s v%d" % (phase, eid, k[eid]))
                    rec = dict({"cell": "%s-%s-%s-%s" % (build, arm, eid, phase), "repeat": i,
                                "variant": k[eid], "stats": run.lean(st)}, **regen)
                    if st["contaminated"] and not (run.smoke or run.counts_only):
                        rec = dict(rec, discarded="contaminated", contamination=st["contamination"])
                    run.record(rec)
        run.editor.revert_all()
        s = run_build(bz, build, arm, run.cell_dir(build + "-" + arm, "dev", "restore"), perf_lock,
                      classes=run.classes)
        require_ok(s, "dev session restore build")
        s = run_build(bz, build, arm, run.cell_dir(build + "-" + arm, "dev", "restore-null"), perf_lock,
                      explain=True, classes=run.classes)
        require_ok(s, "dev session null build after the restore")
        check_null(s, "dev session null build after the series was reverted")
    finally:
        run.editor.revert_all()
        run.extra_own_pids[:] = []
        sim.delete()
        bz.shutdown()
        rm_tree(ob)


def du_kb(path):
    r = subprocess.run(["/usr/bin/du", "-sk", path], capture_output=True, text=True)
    try:
        return int(r.stdout.split()[0])
    except (IndexError, ValueError):
        return None


def manifest(output_base, subdirs=("app", "feature", "utility")):
    """O4: path -> SHA-256 of every first-party regular file under bazel-out/*/bin/{app,feature,utility}
    (runfiles trees and symlinks skipped). App bundles (.ipa/.app/.framework) are expanded with
    signatures stripped by oracles.py at analysis time; here the raw bytes are hashed."""
    execroot = os.path.join(output_base, "execroot", "_main", "bazel-out")
    out = {}
    if not os.path.isdir(execroot):
        return out
    for cfg in sorted(os.listdir(execroot)):
        for sub in subdirs:
            base = os.path.join(execroot, cfg, "bin", sub)
            for dp, dns, fns in os.walk(base):
                dns[:] = [x for x in dns if not x.endswith(".runfiles")]
                for fn in fns:
                    p = os.path.join(dp, fn)
                    # Excluded with a reason (plan 04 O4): a runfiles manifest maps runfiles to
                    # absolute paths in the output base by design; it is not a build output.
                    if fn.endswith(".runfiles_manifest"):
                        continue
                    if os.path.islink(p) or not os.path.isfile(p):
                        continue
                    h = hashlib.sha256()
                    with open(p, "rb") as f:
                        for b in iter(lambda: f.read(1 << 20), b""):
                            h.update(b)
                    out[os.path.relpath(p, execroot)] = h.hexdigest()
    return out


def keep_bundles(output_base, dest):
    """Copy the app artefacts (ipa / App.framework) for the O4 signature-stripped comparison."""
    bin_glob = os.path.join(output_base, "execroot", "_main", "bazel-out")
    kept = []
    if not os.path.isdir(bin_glob):
        return kept
    for cfg in os.listdir(bin_glob):
        app = os.path.join(bin_glob, cfg, "bin", "app", "mini_client")
        if not os.path.isdir(app):
            continue
        for fn in os.listdir(app):
            if fn.endswith(".ipa") or fn.endswith(".framework") or fn.endswith(".app") or fn == "App.framework":
                src = os.path.join(app, fn)
                dst = os.path.join(dest, cfg + "__" + fn)
                # Issue 2: a re-run must not fail after its build because an earlier copy exists.
                if os.path.isdir(dst) and not os.path.islink(dst):
                    shutil.rmtree(dst)
                elif os.path.lexists(dst):
                    os.remove(dst)
                if os.path.isdir(src):
                    shutil.copytree(src, dst, symlinks=True)
                else:
                    shutil.copy2(src, dst)
                kept.append(dst)
    return kept


CLEAN_BATCH = False  # see run_clean


def run_clean(run, build, arm, perf_lock, repeats=CLEAN_REPEATS, keep_manifest=False, env=None,
              repo=None, disk_cache=None, tag="C"):
    """Clean cells (KD-8 / plan 04 §5.1): a fresh server (plan 04 allows `--batch` or a fresh server)
    in a fresh output base, warm repository cache, no disk cache, committed lockfile
    (--lockfile_mode=error); the server is shut down after the build.

    Not `--batch`: Bazel 9.3.0 in batch mode crashes after a successful build when multiplex workers
    are alive (`IllegalStateException: Shutdown in progress` in WorkerMultiplexer.destroyProcess, exit
    37; F-0082). CPU is then the fresh server tree's CPU, read while its workers are still alive."""
    repo = repo or run.repo
    for i in range(repeats):
        load = round(os.getloadavg()[0], 2) if run.counts_only else cooldown()
        ob = OB_PREFIX + "%s-%s-%s-%s-r%d" % (run.id, build, arm, tag, i)
        rm_tree(ob)
        bz = Bazel(ob, repo, batch=CLEAN_BATCH, startup=ARMS[arm][0], env=env)
        d = run.cell_dir(build + "-" + arm, tag, "r%d" % i)
        try:
            s = run_build(bz, build, arm, d, perf_lock, disk_cache=disk_cache, classes=run.classes,
                          keep_outputs=keep_manifest)
            d = s["dir"]
            rec = {"cell": "%s-%s-%s" % (build, arm, tag), "repeat": i, "load_before": load,
                   "stats": run.lean(s), "du_output_base_kb": du_kb(ob)}
            ok = s["exit"] == 0 and s.get("exec_log_present", True)
            if keep_manifest and ok:
                with open(os.path.join(d, "manifest.json"), "w") as f:
                    json.dump(manifest(ob), f)
                bdir = os.path.join(d, "bundles")
                os.makedirs(bdir, exist_ok=True)
                rec["bundles"] = [os.path.relpath(b, run.dir) for b in keep_bundles(ob, bdir)]
            run.record(rec)  # recorded even when it failed (the report drops it), then the cell fails
            require_ok(s, "%s clean build %s r%d" % (build, tag, i))
        finally:
            bz.shutdown()
            rm_tree(ob)
        buildstats.gzip_file(os.path.join(d, "exec.json"))


def run_nbare(run, build, perf_lock, repeats=5, arm="D"):
    """Instrument-overhead control for K2.1: on one warm server, null builds alternate bare (no
    profile, BEP, exec log, explain) and instrumented (as every other cell), ABAB."""
    ob = OB_PREFIX + "%s-%s-nbare" % (run.id, build)
    rm_tree(ob)
    bz = Bazel(ob, run.repo, startup=ARMS[arm][0])
    try:
        d = run.cell_dir(build + "-Nbare", "clean")
        s = run_build(bz, build, arm, d, perf_lock, classes=run.classes, bare=True)
        require_ok(s, "Nbare base build")
        for i in range(repeats):
            for bare in (True, False):
                tag = "Nbare" if bare else "Ninst"
                d = run.cell_dir(build + "-Nbare", "%s-r%d" % (tag, i))
                s = run_build(bz, build, arm, d, perf_lock, explain=not bare, classes=run.classes,
                              bare=bare)
                require_ok(s, "%s %d" % (tag, i))
                check_null(s, "%s %d" % (tag, i))
                run.record({"cell": "%s-%s-%s" % (build, arm, tag), "repeat": i, "stats": run.lean(s)})
    finally:
        bz.shutdown()
        rm_tree(ob)


def run_o1(run, perf_lock):
    """O1 quick: clone A and clone B (different path and length, TMPDIR, TZ, LANG) at the same commit
    share a fresh disk cache. A builds B1 and B3 clean, then B does."""
    sha = subprocess.run(["git", "rev-parse", "HEAD"], cwd=run.repo, capture_output=True,
                         text=True).stdout.strip()
    root = OB_PREFIX + "%s-o1-clones" % run.id
    a = root + "/a"
    b = "/private" + root + "/b/with/a/much/longer/path/than/clone/a"  # other path, other length
    dc = OB_PREFIX + "%s-o1-disk" % run.id
    for p in (root, dc):
        rm_tree(p)
    for p in (a, b):
        os.makedirs(os.path.dirname(p), exist_ok=True)
        subprocess.run(["git", "clone", "-q", "--no-hardlinks", run.repo, p], check=True)
        subprocess.run(["git", "checkout", "-q", sha], cwd=p, check=True)
    env_b = dict(os.environ)
    tmp_b = OB_PREFIX + "%s-o1-tmpdir-b" % run.id
    os.makedirs(tmp_b, exist_ok=True)
    env_b.update({"TMPDIR": tmp_b, "TZ": "Pacific/Kiritimati", "LANG": "de_DE.UTF-8",
                  "LC_ALL": "de_DE.UTF-8"})
    try:
        for clone, env, tag in ((a, None, "O1a"), (b, env_b, "O1b")):
            for build in ("B1", "B3"):
                run_clean(run, build, "D", perf_lock, repeats=1, env=env, repo=clone, disk_cache=dc,
                          tag=tag)
        run.record({"cell": "O1-disk-cache", "du_kb": du_kb(dc), "commit": sha})
    finally:
        rm_tree(root)
        rm_tree(dc)
        rm_tree(tmp_b)


def calibrate():
    """A fixed CPU micro-benchmark, recorded as this run's machine reference (no reference exists
    before this baseline; plan 04 §6.1 drift needs one)."""
    buf = b"\x5a" * (256 << 20)
    t0 = time.perf_counter()
    for _ in range(4):
        hashlib.sha256(buf).digest()
    return {"sha256_1GiB_s": round(time.perf_counter() - t0, 3)}


# --- A/B (T-0083; plan 04 §6.1 "Order", §6.2) ----------------------------------------------------
AB_KPIS = ("wall_precise_s", "cpu_s", "tree_peak_footprint")
AB_CONTROL = ("B1", "E11")  # an asset edit: no codegen, no Dart compile, untouched by a codegen patch
AB_CONTROL_LIMIT = 0.05


def abba_order(pair):
    """Pair 0 runs A then B, pair 1 B then A, and so on: ABBA ABBA…"""
    return ("A", "B") if pair % 2 == 0 else ("B", "A")


def geomean(values):
    import math
    vals = [v for v in values if v and v > 0]
    if not vals:
        return None
    return math.exp(sum(math.log(v) for v in vals) / len(vals))


AB_COUNT_KPIS = ("executed_spawns",)  # counts: valid on any machine, never a timing


def ab_summary(records, control=AB_CONTROL, limit=AB_CONTROL_LIMIT, invocation=None, requested=None):
    """Paired geometric mean of B/A per cell and KPI, with min, max and n; the verdict is
    `inconclusive` when the control cell's wall time moves by more than ±limit.

    T-0089 (P-135): only records of `invocation` are paired (a run id can be reused); timing KPIs
    pair only timing-valid records (smoke, counts-only and shared-machine records give counts only);
    `requested` = {cell: pairs asked for}: a cell with fewer valid pairs is inconclusive, and so is
    the whole verdict."""
    pairs = {}
    for r in records:
        if r.get("discarded") or not r.get("ab") or "stats" not in r:
            continue
        if invocation is not None and r.get("invocation") != invocation:
            continue
        st = r["stats"]
        if st.get("exit") != 0:
            continue
        # A contaminated repeat still counts spawns; only its timings are invalid.
        valid = r.get("timing_valid", True) is not False and not st.get("contaminated")
        key = (r["ab"]["cell"], r["ab"]["pair"])
        pairs.setdefault(key, {})[r["ab"]["side"]] = (st, valid)
    cells, counts = {}, {}
    for (cell, _pair), sides in sorted(pairs.items()):
        if "A" not in sides or "B" not in sides:
            continue
        (sa, va), (sb, vb) = sides["A"], sides["B"]
        for kpi in AB_COUNT_KPIS:
            a, b = sa.get(kpi), sb.get(kpi)
            if a is not None and b is not None:
                counts.setdefault(cell, {}).setdefault(kpi, []).append((a, b))
        if not (va and vb):
            continue
        for kpi in AB_KPIS:
            a, b = sa.get(kpi), sb.get(kpi)
            if a and b:
                cells.setdefault(cell, {}).setdefault(kpi, []).append(b / a)
    out = {"cells": {}, "counts": {}, "short": {}}
    for cell, kpis in cells.items():
        out["cells"][cell] = {
            kpi: {"geomean": round(geomean(rs), 4), "min": round(min(rs), 4), "max": round(max(rs), 4),
                  "n": len(rs)} for kpi, rs in kpis.items()}
    for cell, kpis in counts.items():
        out["counts"][cell] = {kpi: {"A": [a for a, _b in v], "B": [b for _a, b in v]}
                               for kpi, v in kpis.items()}
    for cell, want in sorted((requested or {}).items()):
        got = out["cells"].get(cell, {}).get("wall_precise_s", {}).get("n", 0)
        if got < want:
            out["short"][cell] = {"pairs": got, "requested": want}
    ctrl = out["cells"].get("%s-%s" % control, {}).get("wall_precise_s") if control else None
    if control is None:
        # A rules migration touches every cell, the control included: no control rule applies.
        out["verdict"] = ("inconclusive (fewer pairs than requested: %s)" % ", ".join(
            "%s %d/%d" % (c, v["pairs"], v["requested"]) for c, v in sorted(out["short"].items()))
            if out["short"] else "complete (no control cell: every cell may move)")
    elif ctrl is None:
        out["verdict"] = "inconclusive (no control pairs)"
    elif abs(ctrl["geomean"] - 1.0) > limit:
        out["verdict"] = "inconclusive (control %s-%s moved %+.1f %%)" % (
            control[0], control[1], 100 * (ctrl["geomean"] - 1))
    elif out["short"]:
        out["verdict"] = "inconclusive (fewer pairs than requested: %s)" % ", ".join(
            "%s %d/%d" % (c, v["pairs"], v["requested"]) for c, v in sorted(out["short"].items()))
    else:
        out["verdict"] = "conclusive (control within ±%d %%)" % round(100 * limit)
    return out


class CloneFailed(SeriesFailure):
    pass


def git_head(repo):
    """The commit checked out in `repo` (read from the tree itself), or None."""
    r = subprocess.run(["git", "rev-parse", "HEAD"], cwd=repo, capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else None


def clone_at(repo, ref, dest):
    """A private clone of `repo` at `ref` (edits are applied there, never in the checkout).

    T-0089: returns the commit read back from the clone, and fails (CloneFailed, with the clone
    removed) if it is not the commit `ref` names in `repo`."""
    r = subprocess.run(["git", "rev-parse", "--verify", "-q", ref + "^{commit}"], cwd=repo,
                       capture_output=True, text=True)
    if r.returncode or not r.stdout.strip():
        raise CloneFailed("no commit named %r in %s" % (ref, repo))
    sha = r.stdout.strip()
    rm_tree(os.path.dirname(dest))
    try:
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        for argv, cwd in ((["git", "clone", "-q", "--no-hardlinks", "--no-checkout", repo, dest], None),
                          (["git", "checkout", "-q", "--detach", sha], dest)):
            p = subprocess.run(argv, cwd=cwd, capture_output=True, text=True)
            if p.returncode:
                raise CloneFailed("%s failed (exit %d): %s" % (" ".join(argv[:3]), p.returncode,
                                                               (p.stderr or "")[-600:]))
        got = git_head(dest)
        if got != sha:
            raise CloneFailed("the clone at %s is on %s, not %s (%s)" % (dest, got, sha, ref))
    except BaseException:
        rm_tree(os.path.dirname(dest))
        raise
    return sha


AB_MAX_ATTEMPTS = 3


def run_ab(run, perf_lock, base_ref, builds=("B1", "B3"), edit_ids=("E01", "E03", "E07"), pairs=4,
           clean_pairs=2, branch_ref="HEAD", clone_fn=clone_at, max_attempts=AB_MAX_ATTEMPTS,
           null_pairs=0, nr_pairs=0, clean_cells=None, control=AB_CONTROL):
    """ABBA A/B between two checkouts (A = `base_ref`, B = `branch_ref`), separate output bases.

    Incremental cells: one warm server per side and build kind, a warm-up variant per edit, then
    `pairs` measured pairs in ABBA order, each repeat with a fresh variant. Clean cells: `clean_pairs`
    ABBA pairs of fresh-server builds. Every record carries `ab: {cell, pair, side}`.
    T-0089: `null_pairs` / `nr_pairs` measure null builds and null builds after a restart (ABBA, on
    the warm servers, before the edits); `clean_cells` = [(build, arm)…] (default: arm D of
    `builds`); edits that do not apply to a build kind are skipped for it.

    T-0089 (P-135): a contaminated repeat is recorded as discarded and re-measured (a fresh variant
    for edits, a fresh output base for clean builds), at most `max_attempts` times; a cell left with
    fewer pairs than requested makes the summary inconclusive. A clone that fails is removed and the
    cell fails (SeriesFailure), with no traceback and nothing left in /tmp."""
    roots, shas = {}, {}
    timed = not (run.smoke or run.counts_only or run.shared_machine)
    try:
        for side, ref in (("A", base_ref), ("B", branch_ref)):
            roots[side] = OB_PREFIX + "%s-ab%s/src" % (run.id, side)
            shas[side] = clone_fn(run.repo, ref, roots[side])
    except (CloneFailed, subprocess.CalledProcessError, OSError) as e:
        for s in roots:
            rm_tree(os.path.dirname(roots[s]))
        run.record({"cell": "AB-setup", "error": "clone failed: %s" % e})
        raise CloneFailed("A/B clone failed: %s" % e)
    run.record({"cell": "AB-setup", "A": shas["A"], "B": shas["B"],
                "refs": {"A": base_ref, "B": branch_ref}})
    requested = {}
    editors = {}
    for s in roots:
        state = os.path.join(run.dir, "ab%s%s" % (s, editsmod.STATE_NAME))
        if discard_stale_state(state, roots[s]):
            run.record({"cell": "stale-state-discarded", "state": os.path.basename(state)})
        editors[s] = editsmod.Editor(roots[s], state)

    def measured(s, build, label, pair, make_dir, before=None, extra_fn=None):
        """One A/B repeat on side `s`'s warm server, re-measuring contaminated attempts (`before`
        runs first on every attempt: a fresh variant, or a server restart). Returns stats or None."""
        for attempt in range(max_attempts):
            if before:
                before()
            st = run_build(bzs[s], build, "D", make_dir(), perf_lock, explain=True,
                           classes=run.classes)
            require_ok(st, "A/B %s %s %s pair %d" % (s, build, label, pair),
                       editsmod.expected_exit(editsmod.EDITS[label], build) if label in editsmod.EDITS else 0)
            if st.get("tree_commit") not in (None, shas[s]):
                raise SeriesFailure("A/B %s built %s, not %s" % (s, st.get("tree_commit"), shas[s]))
            base = {"cell": "AB-%s-%s" % (build, label), "attempt": attempt,
                    "ab": {"cell": "%s-%s" % (build, label), "pair": pair, "side": s}}
            base.update(extra_fn() if extra_fn else {})
            if st["contaminated"] and timed:
                run.record(dict(base, discarded="contaminated", contamination=st["contamination"]))
                continue
            run.record(dict(base, stats=run.lean(st)))
            return st
        return None

    clean_cells = [tuple(c) for c in (clean_cells if clean_cells is not None
                                      else [(b, "D") for b in builds])]
    try:
        for build in builds:
            eids = [x for x in edit_ids if build in editsmod.EDITS[x].builds]
            if control and build == control[0] and control[1] not in eids:
                eids.append(control[1])
            bzs = {s: Bazel(OB_PREFIX + "%s-ab%s-%s" % (run.id, s, build), roots[s]) for s in roots}
            if hasattr(perf_lock, "own_output_bases"):
                for bz in bzs.values():
                    perf_lock.own_output_bases.extend([bz.output_base, os.path.realpath(bz.output_base)])
            try:
                for s, bz in bzs.items():
                    rm_tree(bz.output_base)
                    require_ok(run_build(bz, build, "D", run.cell_dir("AB", s, build, "warm-clean"),
                                         perf_lock, classes=run.classes), "A/B %s %s warm clean" % (s, build))
                    st = run_build(bz, build, "D", run.cell_dir("AB", s, build, "warm-null"), perf_lock,
                                   classes=run.classes)
                    require_ok(st, "A/B %s %s null" % (s, build))
                    check_null(st, "A/B %s %s null" % (s, build))
                # Null builds (K2.1) and null builds after a server restart (K2.2), ABBA.
                for label, n in (("N", null_pairs), ("NR", nr_pairs)):
                    if n:
                        requested["%s-%s" % (build, label)] = n
                    for i in range(n):
                        for s in abba_order(i):
                            st = measured(s, build, label, i,
                                          lambda s=s, i=i, label=label: run.cell_dir(
                                              "AB", s, build, label, "p%d" % i),
                                          before=bzs[s].shutdown if label == "NR" else None)
                            if st is not None:
                                check_null(st, "A/B %s %s %s pair %d" % (s, build, label, i))
                k = {s: {} for s in roots}
                for eid in eids:
                    e = editsmod.EDITS[eid]
                    requested["%s-%s" % (build, eid)] = pairs
                    for s, bz in bzs.items():  # one unmeasured warm-up variant per side
                        k[s][eid] = 1
                        apply_edit(editors[s], e, 1)
                        require_ok(run_build(bz, build, "D", run.cell_dir("AB", s, build, eid, "warmup"),
                                             perf_lock, explain=True, classes=run.classes),
                                   "A/B %s %s %s warm-up" % (s, build, eid), editsmod.expected_exit(e, build))
                    for i in range(pairs):
                        for s in abba_order(i):
                            def apply_next(s=s, e=e, eid=eid):
                                k[s][eid] += 1
                                apply_edit(editors[s], e, k[s][eid])
                            measured(s, build, eid, i,
                                     lambda s=s, eid=eid: run.cell_dir("AB", s, build, eid,
                                                                       "v%d" % k[s][eid]),
                                     before=apply_next,
                                     extra_fn=lambda s=s, eid=eid: dict(
                                         {"variant": k[s][eid]}, **editors[s].last_regen_rec()))
                for s in roots:
                    editors[s].revert_all()
            finally:
                for s, bz in bzs.items():
                    editors[s].revert_all()
                    bz.shutdown()
                    rm_tree(bz.output_base)
        for cell in clean_cells:
            build, arm = cell[0], cell[1]
            # T-0098: `BUILD:ARM:dc` is the full-cache-hit cell: a fresh server and an empty output base
            # against a disk cache that one unmeasured build of the same side has filled. Every action
            # (and, for `test`, every test result) comes from the cache; nothing executes.
            cached = len(cell) > 2 and cell[2] == "dc"
            label = ("C" if arm == "D" else "C" + arm) + ("dc" if cached else "")
            requested["%s-%s" % (build, label)] = clean_pairs
            caches = {}
            if cached:
                for s in ("A", "B"):
                    caches[s] = OB_PREFIX + "%s-ab%s-%s-%s-cache" % (run.id, s, build, label)
                    rm_tree(caches[s])
                    ob = OB_PREFIX + "%s-ab%s-%s-%s-fill" % (run.id, s, build, label)
                    rm_tree(ob)
                    if hasattr(perf_lock, "own_output_bases"):
                        perf_lock.own_output_bases.extend([ob, os.path.realpath(ob)])
                    bz = Bazel(ob, roots[s], startup=ARMS[arm][0])
                    try:
                        st = run_build(bz, build, arm, run.cell_dir("AB", s, build, label, "fill"),
                                       perf_lock, disk_cache=caches[s], classes=run.classes)
                    finally:
                        bz.shutdown()
                        rm_tree(ob)
                    require_ok(st, "A/B %s %s disk-cache fill %s" % (s, build, arm))
            for i in range(clean_pairs):
                for s in abba_order(i):
                    for attempt in range(max_attempts):
                        cooldown()
                        ob = OB_PREFIX + "%s-ab%s-%s-%s-p%d-a%d" % (run.id, s, build, label, i, attempt)
                        rm_tree(ob)
                        if hasattr(perf_lock, "own_output_bases"):
                            perf_lock.own_output_bases.extend([ob, os.path.realpath(ob)])
                        bz = Bazel(ob, roots[s], startup=ARMS[arm][0])
                        try:
                            st = run_build(bz, build, arm, run.cell_dir("AB", s, build, label, "p%d" % i),
                                           perf_lock, disk_cache=caches.get(s), classes=run.classes)
                        finally:
                            bz.shutdown()
                            rm_tree(ob)
                        require_ok(st, "A/B %s %s clean %s p%d" % (s, build, arm, i))
                        if st.get("tree_commit") not in (None, shas[s]):
                            raise SeriesFailure("A/B %s built %s, not %s" % (s, st.get("tree_commit"),
                                                                            shas[s]))
                        base = {"cell": "AB-%s-%s" % (build, label), "attempt": attempt,
                                "ab": {"cell": "%s-%s" % (build, label), "pair": i, "side": s}}
                        if st["contaminated"] and timed:
                            run.record(dict(base, discarded="contaminated",
                                            contamination=st["contamination"]))
                            continue
                        run.record(dict(base, stats=run.lean(st)))
                        break
            for c in caches.values():
                rm_tree(c)
    finally:
        for s in roots:
            editors[s].revert_all()
            rm_tree(os.path.dirname(roots[s]))
    with open(run.results_path) as f:
        summary = ab_summary([json.loads(ln) for ln in f if ln.strip()], invocation=run.invocation,
                             requested=requested, control=control)
    run.record({"cell": "AB-summary", "summary": summary})
    return summary


# --- expected-set resolution (before measuring) --------------------------------------------------
AQUERY = {
    "B1": ["--config=sim", "deps(//app/mini_client:mini_client_ios)"],
    "B2": ["--config=device", "deps(//app/mini_client:__mini_client_ios_app_framework)"],
    "B3": ["--output_groups=+dart_analyze,+dart_format", "set(//...)"],
    "B4": ["--config=lint", "set(//...)"],
}


def aquery_pairs(bz, build):
    args = ["--lockfile_mode=error", "--disk_cache=", "--output=jsonproto", "--include_commandline=false",
            "--include_artifacts=false"] + AQUERY[build][:-1] + [AQUERY[build][-1]]
    r = bz.run_quiet("aquery", args, timeout=1800)
    if r.returncode:
        raise RuntimeError("aquery %s failed: %s" % (build, r.stderr[-1500:]))
    d = json.loads(r.stdout or "{}")
    t = {x["id"]: x["label"] for x in d.get("targets", [])}
    return sorted({(a["mnemonic"], t.get(a.get("targetId"), "")) for a in d.get("actions", [])})


def missing_targets(stderr):
    """The labels a failed query names as undeclared (`no such target '//p:x'`), or []."""
    return sorted(set(re.findall(r"no such target '([^']+)'", stderr or "")))


def no_such_target(stderr):
    """True when a query failed only because it names a target this tree does not declare."""
    return bool(missing_targets(stderr))


class UnexpectedAbsent(RuntimeError):
    pass


def make_query(run_query, expect_absent=()):
    """A memoised `bazel query` for resolve: (q(expr) -> labels, the list of absent terms).
    `run_query(expr)` returns a CompletedProcess. A term naming only labels in `expect_absent`
    resolves to no labels and is recorded; any other missing label raises UnexpectedAbsent."""
    cache, absent = {}, []

    def q(expr):
        if expr not in cache:
            r = run_query(expr)
            missing = missing_targets(r.stderr) if r.returncode else []
            if missing and set(missing) <= set(expect_absent):
                absent.append(expr)
                cache[expr] = []
            elif missing:
                raise UnexpectedAbsent("term %r names targets this tree does not declare: %s (if "
                                       "that is expected, pass --expect-absent)" % (
                                           expr, ", ".join(sorted(set(missing) - set(expect_absent)))))
            elif r.returncode:
                raise RuntimeError("query failed: %s: %s" % (expr, r.stderr[-800:]))
            else:
                cache[expr] = [ln for ln in r.stdout.splitlines() if ln.startswith("//")]
        return cache[expr]
    return q, absent


def rules_pins(repo):
    """The rules releases a tree pins, read from its MODULE.bazel (`rules_dart-vX` / `rules_flutter-vX`
    tags, or the module versions), so a bounds file says which rules it was resolved for."""
    try:
        with open(os.path.join(repo, "MODULE.bazel")) as f:
            text = f.read()
    except OSError:
        return None
    out = {}
    for name in ("rules_dart", "rules_flutter"):
        m = re.search(r"%s-v(\d+\.\d+\.\d+)" % name, text) or \
            re.search(r'name\s*=\s*"(?:ai_)?%s"\s*,\s*version\s*=\s*"([^"]+)"' % name, text)
        out[name] = m.group(1) if m else None
    return out


def resolve(run_id, repo=REPO, tree=None, clone_fn=None, expect_absent=()):
    """Expected sets (aquery, query: no build). T-0089 review 5: holds the perf lock shared, so its
    Bazel server never starts inside a timed window."""
    with lockmod.SharedProbe(LOCK_PATH):
        return _resolve(run_id, repo, tree, clone_fn, expect_absent)


def _resolve(run_id, repo, tree, clone_fn, expect_absent=()):
    """`expect_absent`: labels this tree is known not to declare (the E13 `.feature` on the old
    pins), written into the bounds file. A term whose query fails on any other missing label is
    an error naming the term and the label: a typo or a renamed target must never shrink a
    bound silently (T-0089 review, step 0)."""
    expect_absent = sorted(set(expect_absent))
    run = Run(run_id, repo)
    if tree:
        setup_tree(run, tree, clone_fn)
        repo = run.repo
    bz = Bazel(OB_PREFIX + "%s-resolve" % run_id, repo)
    q, absent = make_query(lambda expr: bz.run_quiet("query", ["--lockfile_mode=error", expr],
                                                     timeout=900), expect_absent)

    try:
        pairs = {b: aquery_pairs(bz, b) for b in BUILDS}
        out = {"bench_version": BENCH_VERSION, "created": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
               "groups": editsmod.GROUPS, "hi_only": editsmod.HI_ONLY, "edits": {}, "terms": {}, "pair_counts": {},
               "rules": editsmod.RULES, "bounds_version": editsmod.BOUNDS_VERSION,
               "pins": rules_pins(repo),
               "commit": git_head(repo),
               "tree": {"ref": run.tree["ref"], "commit": run.tree["commit"]} if run.tree else None}
        for b, ps in pairs.items():
            out["pair_counts"][b] = len(ps)
        for eid, e in editsmod.EDITS.items():
            for b in e.builds:
                terms = editsmod.expected_terms(e, b, repo)
                lo = editsmod.resolve_terms(terms["lo"], q, pairs[b])
                hi = editsmod.resolve_terms(terms["hi"], q, pairs[b], hi=True) | lo
                out["edits"].setdefault(eid, {})[b] = {"lo": sorted(lo), "hi": sorted(hi)}
                out["terms"].setdefault(eid, {})[b] = terms
        out["expected_absent"] = expect_absent
        out["absent_targets"] = sorted(set(absent))
        with open(os.path.join(run.dir, "expected.json"), "w") as f:
            json.dump(out, f, indent=1, sort_keys=True)
        with open(os.path.join(run.dir, "aquery_pairs.json"), "w") as f:
            json.dump(pairs, f)
        return out
    finally:
        bz.shutdown()
        rm_tree(bz.output_base)
        teardown_tree(run)


# --- CLI -----------------------------------------------------------------------------------------
def git_modified(repo, paths):
    """Repo-relative paths among `paths` that `git status` reports as changed."""
    r = subprocess.run(["git", "status", "--porcelain", "--"] + list(paths), cwd=repo,
                       capture_output=True, text=True)
    return sorted({ln[3:].strip() for ln in r.stdout.splitlines() if ln.strip()})


def leftover_edits(run, out_root=None, modified_fn=None):
    """Issue 6: reasons to refuse before the first apply, else [].

    - another run's edit state file exists: a crashed run's edits may still be in the tree;
    - an edit-corpus file is modified in the checkout and this run's own state does not hold its
      pre-image (it would become the new pre-image, and the revert would keep the old edit)."""
    out_root = out_root or OUT_ROOT
    problems = []
    own = os.path.realpath(os.path.join(run.dir, editsmod.STATE_NAME))
    if os.path.isdir(out_root):
        for d in sorted(os.listdir(out_root)):
            st = os.path.join(out_root, d, editsmod.STATE_NAME)
            if os.path.exists(st) and os.path.realpath(st) != own:
                problems.append("another run's edit state exists: %s (revert it: run_matrix.py "
                                "revert-all)" % st)
    modified = (modified_fn or (lambda paths: git_modified(run.repo, paths)))(editsmod.all_paths(run.repo))
    for rel in modified:
        if rel not in run.editor.pre:
            problems.append("edit-corpus file modified in the checkout without a recorded "
                            "pre-image: %s" % rel)
    return problems


class SmokeLock:
    """Smoke runs (untimed, never reported): no exclusive lock and no refusal, but intruders are
    still recorded so the contamination path is exercised."""

    def __init__(self, own_output_bases=()):
        self.own_output_bases = list(own_output_bases)
        self.own_server_pids = ()
        self.events = []
        self.contaminated = False

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        return False

    def check(self):
        own = self.own_server_pids() if callable(self.own_server_pids) else self.own_server_pids
        found = lockmod.find_intruders(lockmod.list_processes(), own, (), self.own_output_bases)
        if found:
            self.contaminated = True
            self.events.append({"t": time.time(), "intruders": found})
        return found


def tree_root(run_id):
    return OB_PREFIX + "%s-tree/src" % run_id


def setup_tree(run, ref, clone_fn=None):
    """T-0089 (isolation by construction): the run builds a private clone of `ref` made under a
    run-owned directory, never the checkout. Every record carries the ref and the commit read from
    the clone; a build whose tree is not that commit fails its cell."""
    root = tree_root(run.id)
    sha = (clone_fn or clone_at)(run.repo, ref, root)
    run.tree = {"ref": ref, "commit": sha, "root": root, "source": run.repo}
    run.repo = root
    state = os.path.join(run.dir, editsmod.STATE_NAME)
    if discard_stale_state(state, root):
        run.record({"cell": "stale-state-discarded", "state": os.path.basename(state)})
    run.editor = editsmod.Editor(root, state)
    return sha


def discard_stale_state(state_path, root):
    """T-0089 review 3: a crashed run's edit state for a tree that has just been recreated (the same
    run id re-run: a fresh clone at the same path) holds the old clone's pre-images; applying or
    reverting with it would write the old commit's bytes into the new clone. The old clone, and
    every edit in it, is gone, so the state is deleted. Returns True when it was."""
    if not os.path.exists(state_path):
        return False
    try:
        with open(state_path) as f:
            recorded = json.load(f).get("root")
    except (OSError, ValueError):
        recorded = None
    if recorded is None:  # unreadable, or written before T-0089: its tree is unknown
        raise SeriesFailure("edit state %s names no tree: revert it first (run_matrix.py "
                            "revert-all)" % state_path)
    if os.path.realpath(recorded) != os.path.realpath(root):
        return False  # another tree's state: leftover_edits refuses it
    os.remove(state_path)
    return True


def teardown_tree(run):
    """Revert, prove the clone is byte-identical to its commit, and remove it. Returns the dirty
    paths found (empty when clean)."""
    if not run.tree:
        return []
    try:
        run.editor.revert_all()
        dirty = git_dirty(run.tree["root"])
    except (RuntimeError, OSError) as e:  # review 7: a check that could not run is not "clean"
        dirty = ["not verified: %s" % e]
    rm_tree(os.path.dirname(run.tree["root"]))
    return dirty


def git_dirty(repo):
    """Tracked or untracked-but-not-ignored paths that differ from HEAD (`git status --porcelain`).
    Raises RuntimeError when git fails: an empty answer from a failed git is not a clean tree."""
    r = subprocess.run(["git", "status", "--porcelain", "--untracked-files=all"], cwd=repo,
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError("git status in %s exited %d: %s" % (repo, r.returncode,
                                                                (r.stderr or "").strip()[-300:]))
    return [ln for ln in r.stdout.splitlines() if ln.strip()]


def non_exclusive_lock(own, probe=True):
    """Smoke and shared-machine runs: intruders are recorded (SmokeLock), and the perf lock is held
    shared (P-135 a) so the run cannot start inside, or overlap, an exclusive timed window."""
    import contextlib
    stack = contextlib.ExitStack()
    if probe:
        stack.enter_context(lockmod.SharedProbe(LOCK_PATH))
    lk = stack.enter_context(SmokeLock(own))
    return stack, lk


LOCK_PATH = lockmod.LOCK_PATH


def use_bounds(run, path):
    """T-0089-AC1: the K4 bounds come from a committed file (written and committed before the edit
    cells run), copied into the run with its SHA-256; minimality is computed against it."""
    with open(path, "rb") as f:
        raw = f.read()
    data = json.loads(raw)
    if data.get("bounds_version") != editsmod.BOUNDS_VERSION:
        raise ValueError("%s has bounds_version %s; this corpus is %s" % (
            path, data.get("bounds_version"), editsmod.BOUNDS_VERSION))
    data["source"] = {"path": os.path.relpath(os.path.abspath(path), REPO),
                      "sha256": hashlib.sha256(raw).hexdigest()}
    with open(os.path.join(run.dir, "expected.json"), "w") as f:
        json.dump(data, f, indent=1, sort_keys=True)
    run.expected = data
    return data


def run_cells(run_id, cells, repeats=None, edits_filter=None, n_null=N_REPEATS, n_nr=NR_REPEATS,
              clean_repeats=CLEAN_REPEATS, smoke=False, counts_only=False, ab_opts=None,
              shared_machine=False, tree=None, clone_fn=None, sim_device=None, bounds=None):
    if any(c.partition(":")[0] == "ab" for c in cells) and not (ab_opts or {}).get("base_ref"):
        # P-135 d: `run --cells ab` has no base ref; the `ab` subcommand is the way in.
        print("REFUSED: the A/B cell needs a base ref: use `run_matrix.py ab --run-id ID --base REF "
              "[--head REF]`, not `run --cells ab`", file=sys.stderr)
        return 2
    run = Run(run_id)
    run.smoke = smoke
    run.counts_only = counts_only
    if shared_machine and not counts_only:
        # Timed cells keep the exclusive-machine gate exactly as it is.
        raise ValueError("--shared-machine is only accepted together with --counts-only")
    run.shared_machine = shared_machine
    if bounds:
        use_bounds(run, bounds)
    if tree:
        try:
            setup_tree(run, tree, clone_fn)
        except SeriesFailure as e:  # a failed clone, or a state file that names no tree
            run.record({"cell": "FAILED tree", "error": str(e)})
            print("FAILED: %s" % e, file=sys.stderr)
            return 1
    rc = 1
    try:
        rc = _run_cells(run, cells, repeats, edits_filter, n_null, n_nr, clean_repeats, smoke,
                        counts_only, ab_opts, shared_machine, sim_device)
    finally:
        dirty = teardown_tree(run)
        if dirty:
            run.record({"cell": "FAILED tree-restore", "dirty": dirty[:50]})
            print("FAILED: the private clone was not byte-identical after the revert: %s" %
                  "; ".join(dirty[:10]), file=sys.stderr)
            rc = 1
    return rc


def _run_cells(run, cells, repeats, edits_filter, n_null, n_nr, clean_repeats, smoke, counts_only,
               ab_opts, shared_machine, sim_device=None):
    if not os.path.exists(os.path.join(run.dir, "env.json")):
        env = envmod.capture(run.repo, profile="U", bazel=os.path.join(run.repo, "tool", "bazelw"))
        env["tree"] = dict(run.tree) if run.tree else None
        env["bench_version"] = BENCH_VERSION
        env["calibration"] = calibrate()
        env["smoke"] = smoke
        with open(os.path.join(run.dir, "env.json"), "w") as f:
            json.dump(env, f, indent=2)
    problems = leftover_edits(run)
    if problems:
        print("REFUSED: %s" % "; ".join(problems), file=sys.stderr)
        return 2
    if not smoke and not counts_only and not power_state()["ok"]:
        print("REFUSED: timed runs need AC power with Low Power Mode off: %s" % power_state(),
              file=sys.stderr)
        return 2
    if not smoke and not shared_machine:
        cooldown(min_s=0, max_extra_s=900)  # the lock refuses at load >= 2 (counts-only too)
    own = []
    failed = []
    # On a shared machine (counts only) other crew's servers are expected: they are recorded
    # (SmokeLock) but neither refuse the run nor discard repeats, since no timing is reported.
    if smoke or shared_machine:
        stack, lk = non_exclusive_lock(own)
    else:
        stack = lk = lockmod.PerfLock(own_output_bases=own)
    with stack:
        lk.own_output_bases = own  # series add their output bases as they start
        own_bases = own

        def own_pids():
            pids = list(run.extra_own_pids)
            for ob in list(own_bases):
                p = lockmod.server_pid(ob)
                if p:
                    pids.append(p)
            return pids
        lk.own_server_pids = own_pids
        for cell in cells:
            kind, _, rest = cell.partition(":")
            run.record({"cell": "begin " + cell})
            try:
                if kind == "series":
                    # T-0097: `series:B4:T` runs the series in arm T (default D).
                    b, _, arm = rest.partition(":")
                    arm = arm or "D"
                    ob = OB_PREFIX + "%s-%s-%s" % (run.id, b, arm)
                    own_bases.extend([ob, os.path.realpath(ob)])
                    ids = SERIES_EDITS[b] if not edits_filter else [e for e in SERIES_EDITS[b]
                                                                    if e in edits_filter]
                    run_series(run, b, arm, lk, ids, repeats, n_null, n_nr)
                elif kind == "stock":
                    # T-0097: stock:SD:clean, stock:SD:warm, stock:SF:warm, …:links
                    parts = rest.split(":")
                    links = parts[-1] if parts[-1] in ("links", "links+excluded") else None
                    parts = parts[:-1] if links else parts
                    if len(parts) != 2:
                        raise SeriesFailure("stock cell %r: stock:<SF|SD>:<clean|warm>[:links]" % cell)
                    if links:
                        ob = OB_PREFIX + "%s-links" % run.id
                        own_bases.extend([ob, os.path.realpath(ob)])
                    reps = clean_repeats if parts[1] == "clean" else (repeats or N_REPEATS)
                    run_stock_cell(run, parts[0], parts[1], lk, reps, links=links)
                elif kind == "stockseries":
                    ids = STOCK_EDITS if not edits_filter else [e for e in STOCK_EDITS if e in edits_filter]
                    run_stock_series(run, rest, lk, ids, repeats, n_null)
                elif kind == "devsession":
                    if rest not in ("", "B1"):
                        raise SeriesFailure("the dev-session cell is B1 only (plan 04 B5)")
                    ob = OB_PREFIX + "%s-B1-dev" % run.id
                    own_bases.extend([ob, os.path.realpath(ob)])
                    ids = [e for e in DEV_EDITS if not edits_filter or e in edits_filter]
                    run_devsession(run, lk, ids, repeats or 3,
                                   sim_factory=(lambda: __import__("appmem").Simulator(device=sim_device))
                                   if sim_device else None)
                elif kind == "e16":
                    ob = OB_PREFIX + "%s-%s-e16" % (run.id, rest)
                    own_bases.extend([ob, os.path.realpath(ob)])
                    run_e16(run, rest, lk, repeats=repeats or 5)
                elif kind == "o4":
                    # O4 pairs (B1, B2): two clean builds in different output bases, own tag so
                    # timed clean cells never overwrite them.
                    for b in ("B1", "B2"):
                        for i in range(2):
                            ob = OB_PREFIX + "%s-%s-%s-O4-r%d" % (run.id, b, "D", i)
                            own_bases.extend([ob, os.path.realpath(ob)])
                        run_clean(run, b, "D", lk, 2, keep_manifest=True, tag="O4")
                elif kind == "clean":
                    b, _, arm = rest.partition(":")
                    for i in range(clean_repeats):
                        ob = OB_PREFIX + "%s-%s-%s-C-r%d" % (run.id, b, arm, i)
                        own_bases.extend([ob, os.path.realpath(ob)])
                    run_clean(run, b, arm, lk, clean_repeats, keep_manifest=b in ("B1", "B2"))
                elif kind == "nbare":
                    ob = OB_PREFIX + "%s-%s-nbare" % (run.id, rest)
                    own_bases.extend([ob, os.path.realpath(ob)])
                    run_nbare(run, rest, lk)
                elif kind == "ab":
                    print(json.dumps(run_ab(run, lk, **(ab_opts or {})), indent=1))
                elif kind == "o1":
                    for tag in ("O1a", "O1b"):
                        for b in ("B1", "B3"):
                            ob = OB_PREFIX + "%s-%s-D-%s-r0" % (run.id, b, tag)
                            own_bases.extend([ob, os.path.realpath(ob)])
                    run_o1(run, lk)
                else:
                    raise SystemExit("unknown cell group %r" % cell)
                run.record({"cell": "end " + cell})
            except SeriesFailure as e:
                failed.append(cell)
                run.record({"cell": "FAILED " + cell, "error": str(e)})
                print("SERIES FAILURE in %s: %s" % (cell, e), file=sys.stderr)
    if failed:  # issue 5: a failed cell is a failed run
        print("FAILED cell groups: %s" % ", ".join(failed), file=sys.stderr)
        return 1
    return 0


def regen_check(run_id, tree, clone_fn=None, verify_fn=None, pub_get_fn=None):
    """T-0089-AC1 evidence (runs the code generators, no Bazel): on a private clone of `tree`, every
    regenerating edit applies, regenerates (timed), passes `tool/gen.sh --check`, reverts byte for
    byte and passes `--check` again. Untimed: the regeneration times are tooling numbers.

    T-0089 review: holds the perf lock shared (5); a failed `pub get` and a clone that is not clean
    at teardown are problems, in the RESULT line and the exit code (6)."""
    with lockmod.SharedProbe(LOCK_PATH):
        return _regen_check(run_id, tree, clone_fn, verify_fn, pub_get_fn)


def _pub_get(root):
    p = subprocess.run(["fvm", "dart", "pub", "get", "--offline"], cwd=root, capture_output=True,
                       text=True)
    return p.returncode


def _regen_check(run_id, tree, clone_fn, verify_fn, pub_get_fn):
    run = Run(run_id)
    setup_tree(run, tree, clone_fn)
    log_path = os.path.join(run.dir, "regen-check.log")

    def log(msg):
        print(msg)
        with open(log_path, "a") as f:
            f.write(msg + "\n")
    problems = []
    try:
        log("tree %s = %s, clone %s" % (tree, run.tree["commit"], run.repo))
        rc = (pub_get_fn or _pub_get)(run.repo)
        log("fvm dart pub get --offline: exit %d" % rc)
        if rc != 0:
            problems.append("fvm dart pub get --offline exited %d" % rc)
        else:
            problems += (verify_fn or editsmod.verify_regen)(run.repo, log=log)
    finally:
        try:
            dirty = teardown_tree(run)
        except RuntimeError as e:  # git status itself failed
            dirty = [str(e)]
        if dirty:
            problems.append("clone not clean at teardown: %s" % dirty[:10])
        for pr in problems:
            log("PROBLEM: " + pr)
        log("RESULT: %s" % ("OK" if not problems else "%d problem(s)" % len(problems)))
    return 0 if not problems else 1


def edit_states(out_root=None):
    """Every edit state file under the output root: the top-level one `edits.py apply` writes, and
    each run directory's (`.mc-perf-edits.json`, `abA.mc-perf-edits.json`…). Plain files at the top
    level are not run directories and are skipped."""
    out_root = out_root or OUT_ROOT
    found = []
    if not os.path.isdir(out_root):
        return found
    for name in sorted(os.listdir(out_root)):
        p = os.path.join(out_root, name)
        if os.path.isdir(p):
            try:
                found += [os.path.join(p, st) for st in sorted(os.listdir(p))
                          if st.endswith(editsmod.STATE_NAME) and os.path.isfile(os.path.join(p, st))]
            except OSError:
                continue
        elif name.endswith(editsmod.STATE_NAME) and os.path.isfile(p):
            found.append(p)
    return found


def revert_all_states(out_root=None, default_root=None):
    """The emergency revert: every state file, each on the tree it recorded. One that fails is
    reported and the rest still run. Returns (files reverted, [errors])."""
    n, errors = 0, []
    for st in edit_states(out_root):
        try:
            n += len(editsmod.Editor.from_state(st, default_root or REPO).revert_all())
        except Exception as e:  # noqa: BLE001: the emergency command must reach every state
            errors.append("%s: %s" % (st, e))
    return n, errors


class Terminated(SystemExit):
    """SIGTERM (a background job's time cap): unwinds like an exception, so every `finally` runs:
    reverts, `bazel shutdown`, clone removal and the simulator's deletion."""


def install_term_handler():
    """T-0089 review 4: SIGTERM becomes Terminated(143). A second SIGTERM during the cleanup is
    ignored, so it cannot cut a revert or a simulator deletion short."""
    import signal

    def on_term(signum, _frame):
        signal.signal(signal.SIGTERM, signal.SIG_IGN)
        raise Terminated(128 + signum)
    signal.signal(signal.SIGTERM, on_term)


TREE_HELP = ("build a private clone of this git ref (made under a run-owned directory, removed at "
             "the end), never the checkout; every record carries the commit read from the clone. "
             "Required for timed runs")


def main(argv=None):
    install_term_handler()  # before any clone, build or simulator exists
    ap = argparse.ArgumentParser(prog="run_matrix.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("resolve")
    r.add_argument("--run-id", required=True)
    r.add_argument("--tree", default=None, help="resolve on a private clone of this ref")
    r.add_argument("--out", default=None, help="also write the bounds here (to commit)")
    r.add_argument("--expect-absent", nargs="*", default=[], metavar="LABEL",
                   help="labels this tree does not declare (written into the bounds file); any "
                        "other missing label fails the resolve")
    r = sub.add_parser("run")
    r.add_argument("--run-id", required=True)
    r.add_argument("--cells", nargs="+", required=True)
    r.add_argument("--tree", default=None, help=TREE_HELP)
    r.add_argument("--repeats", type=int, default=None, help="override edit repeats (smoke)")
    r.add_argument("--edits", nargs="*", default=None, help="only these edits (smoke)")
    r.add_argument("--n-null", type=int, default=N_REPEATS)
    r.add_argument("--n-nr", type=int, default=NR_REPEATS)
    r.add_argument("--clean-repeats", type=int, default=CLEAN_REPEATS)
    r.add_argument("--counts-only", action="store_true",
                   help="off AC power: counts, hit rates and byte identity only; every record is "
                        "flagged and its timings are never reported")
    r.add_argument("--shared-machine", action="store_true",
                   help="with --counts-only: skip the load wait and the exclusive-machine refusal "
                        "(other crew may be building); every record is flagged timing-invalid")
    r.add_argument("--smoke", action="store_true",
                   help="untimed smoke: no exclusive lock; numbers are never reported")
    r.add_argument("--sim-device", default=None, help="devsession: the simulator device type")
    r.add_argument("--bounds", default=None,
                   help="a committed bounds file (tool/perf/bounds/*.json) for K4 minimality")
    b = sub.add_parser("ab", help="ABBA A/B: --base (A) against --head (B), two private clones")
    b.add_argument("--run-id", required=True)
    b.add_argument("--base", required=True, help="side A: a git ref (the 'before')")
    b.add_argument("--head", default="HEAD", help="side B: a git ref (default: this checkout's HEAD)")
    b.add_argument("--builds", nargs="*", default=["B1", "B3"],
                   help="warm cells (null builds and edits) on these build kinds")
    b.add_argument("--edits", nargs="*", default=["E01", "E03", "E07"])
    b.add_argument("--pairs", type=int, default=4, help="ABBA pairs per incremental cell (>= 4)")
    b.add_argument("--null-pairs", type=int, default=0, help="ABBA pairs of null builds (N)")
    b.add_argument("--nr-pairs", type=int, default=0,
                   help="ABBA pairs of null builds after a server restart (NR)")
    b.add_argument("--clean", nargs="*", default=None, metavar="BUILD:ARM",
                   help="clean cells, e.g. B1:D B1:T B2:D (default: arm D of --builds); BUILD:ARM:dc is a "
                        "fresh server and output base against a full disk cache (full cache hit)")
    b.add_argument("--clean-pairs", type=int, default=2, help="ABBA pairs per clean cell (>= 2)")
    b.add_argument("--no-control", action="store_true",
                   help="no control cell (old against new rules: every cell may move); the verdict "
                        "then only checks that every cell has its pairs")
    b.add_argument("--smoke", action="store_true", help="untimed: proves the tooling only")
    b.add_argument("--counts-only", action="store_true")
    b.add_argument("--shared-machine", action="store_true")
    g = sub.add_parser("regen-check", help="the regenerating edits on a private clone (runs the "
                                           "code generators, no Bazel, untimed)")
    g.add_argument("--run-id", required=True)
    g.add_argument("--tree", required=True)
    sub.add_parser("revert-all")
    a = ap.parse_args(argv)
    if a.cmd in ("regen-check", "resolve"):
        try:
            if a.cmd == "regen-check":
                return regen_check(a.run_id, a.tree)
            out = resolve(a.run_id, tree=a.tree, expect_absent=a.expect_absent)
        except lockmod.LockBusy as e:
            print("REFUSED: %s" % e, file=sys.stderr)
            return 2
        except UnexpectedAbsent as e:
            print("FAILED: %s" % e, file=sys.stderr)
            return 1
    if a.cmd == "ab":
        clean = None if a.clean is None else [tuple(c.split(":")) if ":" in c else (c, "D")
                                              for c in a.clean]
        try:
            return run_cells(a.run_id, ["ab"], smoke=a.smoke, counts_only=a.counts_only,
                             shared_machine=a.shared_machine, ab_opts={
                                 "base_ref": a.base, "branch_ref": a.head, "builds": a.builds,
                                 "edit_ids": a.edits, "pairs": a.pairs, "clean_pairs": a.clean_pairs,
                                 "null_pairs": a.null_pairs, "nr_pairs": a.nr_pairs,
                                 "clean_cells": clean,
                                 "control": None if a.no_control else AB_CONTROL})
        except lockmod.LockBusy as e:
            print("REFUSED: %s" % e, file=sys.stderr)
            return 2
        except ValueError as e:
            print("REFUSED: %s" % e, file=sys.stderr)
            return 2
    if a.cmd == "resolve":
        if a.out:
            with open(a.out, "w") as f:
                json.dump(out, f, indent=1, sort_keys=True)
                f.write("\n")
        print(json.dumps({e: {b: (len(v["lo"]), len(v["hi"])) for b, v in bs.items()}
                          for e, bs in out["edits"].items()}, indent=1))
        return 0
    if a.cmd == "run":
        if not a.tree and not (a.smoke or a.counts_only):
            # T-0089 item 2: a timed run never measures a checkout people work in.
            print("REFUSED: timed runs build a private clone: add --tree <git ref> (e.g. "
                  "--tree origin/main)", file=sys.stderr)
            return 2
        try:
            return run_cells(a.run_id, a.cells, a.repeats, a.edits, a.n_null, a.n_nr, a.clean_repeats,
                             a.smoke, a.counts_only, shared_machine=a.shared_machine, tree=a.tree,
                             sim_device=a.sim_device, bounds=a.bounds)
        except lockmod.LockBusy as e:
            print("REFUSED: %s" % e, file=sys.stderr)
            return 2
        except ValueError as e:
            print("REFUSED: %s" % e, file=sys.stderr)
            return 2
    if a.cmd == "revert-all":
        n, errors = revert_all_states()
        print("reverted %d file(s)" % n)
        for e in errors:
            print("NOT REVERTED: %s" % e, file=sys.stderr)
        return 1 if errors else 0
    return 2


if __name__ == "__main__":
    sys.exit(main())

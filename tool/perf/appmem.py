"""App memory at run time on a task-owned iOS simulator (T-0089 item 7; plan 04 B5, §7).

  python3 -I tool/perf/appmem.py run --run-id ID (--tree REF | --app PATH) [--launches 3]
                                     [--idle-s 60] [--screenshots] [--proof]
  python3 -I tool/perf/appmem.py cleanup        # shut down and delete mc-T-0089-perf, if it exists

What one run does:
 1. the app: `--tree REF` builds `//app/mini_client:mini_client_ios` (`--config=sim`) from a private
    clone of REF with its own output base (/tmp/mc-ob-T-0089-appmem-*), records the commit read from
    the clone, shuts the server down and removes both; `--app` takes a built `.ipa` or `.app`;
 2. the simulator: creates `mc-T-0089-perf` (never any other device; an existing one of that name is a
    leftover of this tool and is deleted first), boots it, installs the app; `simctl list devices`
    goes into the run dir before and after;
 3. per launch (cold: the app is terminated first): finds the app's pid and its Dart VM service URL
    (from the device log), samples the app's `phys_footprint` every 0.5 s (KD-2, libproc, no fork),
    and records checkpoints: **launch** (the router exists and 5 s have passed), after each journey
    step, **journey** (back at home), and **idle** (after `--idle-s`);
 4. the journey is driven through the VM service, the way a deep link would arrive, with no product
    code and no tap: it finds the app's `GoRouter` (`getInstances`), builds each location with the
    app's own `AppLocations` / `GeneratedLocations` (`invoke` of a static method, or a static field's
    value), and calls `router.push(location)`; then `pop()` back to home. Steps: home → characters → a
    details page → search → settings → the catalogue → three generated flows → back;
 5. the Dart heap at each checkpoint from `getMemoryUsage` (heap used, capacity, external), and the
    VM's own RSS;
 6. the Simulator's own processes are reported separately: Σfootprint of the device's `launchd_sim`
    tree without the app, its five largest, and the host-side CoreSimulatorService;
 7. teardown always: terminate, shutdown and delete the simulator (also on error or Ctrl-C).

Build modes: debug only. The rules refuse a profile or release app for the simulator ("The iOS
simulator runs debug builds only"; Flutter runs AOT on devices only), so profile-mode numbers need
a physical device (Q-014, out of scope). `--mode profile` is refused with that reason.

Timed-ness: `--proof` marks the run as a tooling proof (not a result). A result run needs a quiet
machine: no other Bazel server or simulator (checked with lock.find_intruders, own device excluded).
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import threading
import time
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lock as lockmod  # noqa: E402
import sampler as samplermod  # noqa: E402

REPO = os.path.dirname(os.path.dirname(HERE))
OUT_ROOT = os.path.join(HERE, "perf-out")
SIM_NAME = "mc-T-0089-perf"
DEVICE = "iPhone 17 Pro"
RUNTIME = "com.apple.CoreSimulator.SimRuntime.iOS-26-2"
BUNDLE_ID = "com.emiliev.miniclient"
OB_PREFIX = "/tmp/mc-ob-T-0089-appmem-"
TARGET = "//app/mini_client:mini_client_ios"
CHARACTER_ID = 100000  # in mc_fixtures_characters (the detail snapshot)
SEARCH_QUERY = "man"  # matches several fixture characters
VM_LINE = re.compile(r"Dart VM service is listening on (http://127\.0\.0\.1:\d+/[^\s]*)")


DEBUG_CAVEAT = ("debug build (JIT, the VM service on, asserts on): its memory overstates what a "
                "release app uses; profile and release need a device (Q-014)")


class AppMemError(Exception):
    pass


# --- simctl --------------------------------------------------------------------------------------
def simctl(*args, check=True, timeout=300):
    p = subprocess.run(["xcrun", "simctl"] + list(args), capture_output=True, text=True,
                       timeout=timeout)
    if check and p.returncode:
        raise AppMemError("simctl %s failed (exit %d): %s" % (" ".join(args[:2]), p.returncode,
                                                              (p.stderr or "")[-400:]))
    return p.stdout


def devices_named(name, listing=None):
    """UDIDs of every device called exactly `name` (any runtime)."""
    d = json.loads(listing if listing is not None else simctl("list", "devices", "-j"))
    return [dev["udid"] for devs in d.get("devices", {}).values() for dev in devs
            if dev.get("name") == name]


class Simulator:
    """The task-owned simulator. Only ever touches the device it created (by UDID)."""

    def __init__(self, name=SIM_NAME, device=DEVICE, runtime=RUNTIME, sim=simctl):
        if not name.startswith("mc-T-0089-"):
            raise ValueError("refusing a simulator not named for T-0089: %s" % name)
        self.name, self.device, self.runtime, self.sim = name, device, runtime, sim
        self.udid = None

    def create(self):
        for old in devices_named(self.name, self.sim("list", "devices", "-j")):
            self.sim("shutdown", old, check=False)
            self.sim("delete", old)
        self.udid = self.sim("create", self.name, self.device, self.runtime).strip()
        self.sim("boot", self.udid)
        self.sim("bootstatus", self.udid, "-b", timeout=600)
        return self.udid

    def delete(self):
        if not self.udid:
            return False
        self.sim("shutdown", self.udid, check=False)
        self.sim("delete", self.udid, check=False)
        gone = self.udid not in json.dumps(json.loads(self.sim("list", "devices", "-j")))
        self.udid = None if gone else self.udid
        return gone


def listing_text():
    return simctl("list", "devices", check=False)


# --- the app -------------------------------------------------------------------------------------
def build_app(ref, run_dir, repo=REPO, keep=False):
    """Clone `ref`, build the sim app with an own output base, copy the .app out. Returns
    (app_path, commit). The clone and the output base are removed (the server shut down first)."""
    sys.path.insert(0, HERE)
    import run_matrix as rm
    tag = os.path.basename(run_dir)
    clone, ob = OB_PREFIX + tag + "-src/src", OB_PREFIX + tag + "-ob"
    rm.rm_tree(ob)  # a killed earlier run with this id
    try:
        sha = rm.clone_at(repo, ref, clone)  # T-0089 item 2: never the checkout
    except (rm.CloneFailed, ValueError) as e:  # clone_at removes a half-made clone itself
        raise AppMemError("the clone of %s failed: %s" % (ref, e))
    bazelw = os.path.join(clone, "tool", "bazelw")
    try:
        if not os.path.exists(bazelw):
            raise AppMemError("%s has no tool/bazelw: not this repository" % ref)
        log = open(os.path.join(run_dir, "build.log"), "w")
        t0 = time.time()
        p = subprocess.run([bazelw, "--output_base=" + ob, "build", "--config=sim", TARGET], cwd=clone,
                           stdout=log, stderr=subprocess.STDOUT)
        log.close()
        if p.returncode:
            raise AppMemError("the app build failed (exit %d), see %s/build.log" % (p.returncode, run_dir))
        files = subprocess.run([bazelw, "--output_base=" + ob, "cquery", "--config=sim",
                                "--output=files", TARGET], cwd=clone, capture_output=True,
                               text=True).stdout.split()
        ipa = [f for f in files if f.endswith(".ipa")]
        if not ipa:
            raise AppMemError("no .ipa among the outputs of %s" % TARGET)
        app = unpack(os.path.join(clone, ipa[0]), run_dir)
        if git_head(clone) != sha:
            raise AppMemError("the clone moved during the build")
        with open(os.path.join(run_dir, "build.json"), "w") as f:
            json.dump({"ref": ref, "commit": sha, "build_s_untimed": round(time.time() - t0, 1)}, f)
        return app, sha
    finally:
        if os.path.exists(bazelw) and os.path.isdir(ob):
            subprocess.run([bazelw, "--output_base=" + ob, "shutdown"], cwd=clone, capture_output=True)
        if not keep:
            for p in (os.path.dirname(clone), ob):
                subprocess.run(["/bin/chmod", "-R", "u+w", p], capture_output=True)
                subprocess.run(["/bin/rm", "-rf", p], capture_output=True)


def git_head(repo):
    r = subprocess.run(["git", "rev-parse", "HEAD"], cwd=repo, capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else None


def unpack(path, run_dir):
    """A built `.app` from an `.ipa` (unzipped into the run dir) or a `.app` (copied)."""
    dest = os.path.join(run_dir, "app")
    shutil.rmtree(dest, ignore_errors=True)
    os.makedirs(dest)
    if path.endswith(".ipa"):
        subprocess.run(["/usr/bin/unzip", "-q", path, "-d", dest], check=True)
        apps = [os.path.join(dest, "Payload", x) for x in os.listdir(os.path.join(dest, "Payload"))
                if x.endswith(".app")]
    else:
        tgt = os.path.join(dest, os.path.basename(path.rstrip("/")))
        shutil.copytree(path, tgt, symlinks=True)
        apps = [tgt]
    if len(apps) != 1:
        raise AppMemError("expected one .app in %s" % path)
    return apps[0]


# --- process memory ------------------------------------------------------------------------------
def footprint(pid):
    """{footprint, rss, lifetime_max, cpu_s} of pid, or None if it is gone."""
    ru = samplermod.rusage(pid)
    if ru is None:
        return None
    fp, rss, cpu, lmax, _start = ru
    return {"footprint": fp, "rss": rss, "lifetime_max": lmax, "cpu_s": round(cpu, 2)}


def launchd_sim_pid(udid, procs=None):
    """The device's launchd_sim (its argv names the device directory)."""
    for pid, _ppid, cmd in (procs if procs is not None else lockmod.list_processes()):
        if "launchd_sim" in cmd and udid in cmd:
            return pid
    return None


def descendants(root, procs):
    kids = {}
    for pid, ppid, _cmd in procs:
        kids.setdefault(ppid, []).append(pid)
    out, stack = [], [root]
    while stack:
        p = stack.pop()
        if p in out:
            continue
        out.append(p)
        stack.extend(kids.get(p, ()))
    return out


def proc_name(pid, cmd=""):
    """The executable's name from proc_pidpath (runtime paths hold spaces, so argv is no guide)."""
    import ctypes
    buf = ctypes.create_string_buffer(4096)
    n = samplermod._libproc.proc_pidpath(pid, buf, 4096)
    if n > 0:
        return os.path.basename(buf.raw[:n].decode(errors="replace"))
    return os.path.basename(cmd.split(" ")[0]) or "?"


def simulator_memory(udid, app_pid, procs=None, fp_fn=footprint):
    """The Simulator's own processes, without the app: Σfootprint of the device's launchd_sim tree,
    its five largest, and the host-side CoreSimulatorService (shared by every device)."""
    procs = procs if procs is not None else lockmod.list_processes()
    names = {pid: cmd for pid, _pp, cmd in procs}
    root = launchd_sim_pid(udid, procs)
    out = {"launchd_sim": root, "tree_footprint": 0, "tree_processes": 0, "top": [],
           "core_simulator_service": None}
    if root:
        rows = []
        for p in descendants(root, procs):
            if p == app_pid:
                continue
            m = fp_fn(p)
            if m:
                rows.append((m["footprint"], p, proc_name(p, names.get(p, "?"))))
        out["tree_footprint"] = sum(r[0] for r in rows)
        out["tree_processes"] = len(rows)
        out["top"] = [{"pid": p, "name": n, "footprint": f} for f, p, n in sorted(rows, reverse=True)[:5]]
    for pid, _pp, cmd in procs:
        if cmd.split(" ")[0].endswith("com.apple.CoreSimulator.CoreSimulatorService"):
            m = fp_fn(pid)
            out["core_simulator_service"] = m["footprint"] if m else None
    return out


class FootprintSeries:
    """The app's footprint every `interval` s on a thread, with labelled checkpoints."""

    def __init__(self, pid, interval=0.5, fp_fn=footprint, clock=time.time):
        self.pid, self.interval, self.fp_fn, self.clock = pid, interval, fp_fn, clock
        self.rows = []
        self._stop = threading.Event()
        self._t0 = clock()
        self._th = None

    def start(self):
        self._th = threading.Thread(target=self._loop, daemon=True)
        self._th.start()
        return self

    def sample(self):
        m = self.fp_fn(self.pid)
        if m:
            self.rows.append((round(self.clock() - self._t0, 2), m["footprint"]))
        return m

    def _loop(self):
        while not self._stop.is_set():
            self.sample()
            self._stop.wait(self.interval)

    def stop(self):
        self._stop.set()
        if self._th:
            self._th.join()

    def peak(self):
        return max((fp for _t, fp in self.rows), default=0)


# --- the Dart VM service -------------------------------------------------------------------------
def id_list(ids):
    """A list parameter as the VM service's HTTP interface reads it: `[a, b]`, unquoted and
    separated by a comma and a space (JSON quotes, or `[a,b]` with two items, are refused)."""
    return "[%s]" % ", ".join(ids)


class VmService:
    """JSON-RPC over the VM service's HTTP GET interface (stdlib only). `invoke` and `getInstances`
    need no expression compiler, so they work on an app started without the flutter tool."""

    def __init__(self, url, opener=None):
        self.base = url.rstrip("/")
        self.opener = opener or (lambda u: urllib.request.urlopen(u, timeout=30))
        self.isolate = None

    def call(self, method, **params):
        q = urllib.parse.urlencode({k: id_list(v) if isinstance(v, (list, tuple)) else v
                                    for k, v in params.items()})
        with self.opener("%s/%s?%s" % (self.base, method, q)) as r:
            d = json.load(r)
        if "error" in d:
            raise AppMemError("%s: %s" % (method, json.dumps(d["error"])[:400]))
        return d.get("result", d)

    def main_isolate(self):
        if not self.isolate:
            vm = self.call("getVM")
            isos = [i for i in vm.get("isolates", []) if i.get("name") == "main"] or vm.get("isolates", [])
            if not isos:
                raise AppMemError("no isolate yet")
            self.isolate = isos[0]["id"]
        return self.isolate

    def memory(self):
        m = self.call("getMemoryUsage", isolateId=self.main_isolate())
        vm = self.call("getVM")
        return {"heap_used": m.get("heapUsage"), "heap_capacity": m.get("heapCapacity"),
                "external": m.get("externalUsage"), "vm_current_rss": vm.get("_currentRSS"),
                "vm_max_rss": vm.get("_maxRSS")}

    def library(self, uri_suffix):
        iso = self.call("getIsolate", isolateId=self.main_isolate())
        libs = [lib for lib in iso.get("libraries", []) if lib["uri"].endswith(uri_suffix)]
        if not libs:
            raise AppMemError("no library %s" % uri_suffix)
        return self.call("getObject", isolateId=self.isolate, objectId=libs[0]["id"])

    def cls(self, uri_suffix, name):
        lib = self.library(uri_suffix)
        for c in lib.get("classes", []):
            if c["name"] == name:
                return c["id"]
        raise AppMemError("no class %s in %s" % (name, uri_suffix))

    def instances(self, class_id, limit=5):
        r = self.call("getInstances", isolateId=self.main_isolate(), objectId=class_id, limit=limit)
        return [i["id"] for i in r.get("instances", [])]

    def invoke(self, target, selector, args=()):
        r = self.call("invoke", isolateId=self.main_isolate(), targetId=target, selector=selector,
                      argumentIds=list(args))
        if r.get("type") in ("@Error", "Error"):
            raise AppMemError("%s.%s: %s" % (target, selector, r.get("message", "")[:300]))
        return r

    def field(self, obj_id, name):
        o = self.call("getObject", isolateId=self.main_isolate(), objectId=obj_id)
        for f in o.get("fields", []):
            decl = f.get("decl") or {}
            if decl.get("name") == name or f.get("name") == name:
                return f.get("value")
        raise AppMemError("no field %s on %s" % (name, obj_id))


def int_ref(n):
    return "objects/int-%d" % n


B36 = "0123456789abcdefghijklmnopqrstuvwxyz"


def string_plan(s):
    """How `make_string` builds `s` in the app: a list of pieces, each ("b36", n) (the String
    n.toRadixString(36): a run of [0-9a-z] that does not start with 0, at most 11 characters so n is a
    Smi), ("zero",) for a "0", ("slash",) or ("dash",). Other characters are refused."""
    plan, run = [], ""

    def flush():
        nonlocal run
        while run:
            if run[0] == "0":
                plan.append(("zero",))
                run = run[1:]
                continue
            piece, run = run[:11], run[11:]
            plan.append(("b36", int(piece, 36)))
    for ch in s:
        if ch in B36:
            run += ch
        elif ch in "/-":
            flush()
            plan.append(("slash",) if ch == "/" else ("dash",))
        else:
            raise ValueError("make_string builds [0-9a-z/-] only, not %r in %r" % (ch, s))
    flush()
    return plan


def b36(n):
    out = ""
    while n:
        n, d = divmod(n, 36)
        out = B36[d] + out
    return out or "0"


class Journey:
    """Navigation through the app's own router and location helpers."""

    def __init__(self, vm):
        self.vm = vm
        self.router = None
        self.loc = self.gen = None

    def ready(self):
        """True once the GoRouter exists (the app has run main and built its router)."""
        try:
            cid = self.vm.cls("go_router/src/router.dart", "GoRouter")
            inst = self.vm.instances(cid, 2)
        except (AppMemError, OSError):
            return False
        if not inst:
            return False
        self.router = inst[0]
        self.loc = self.vm.cls("app_core/src/locations/app_locations.dart", "AppLocations")
        self.gen = self.vm.cls("app_core/src/locations/generated_locations.dart", "GeneratedLocations")
        return True

    def location(self, kind, arg=None):
        """A location String in the app's heap. Const locations are inlined by the compiler (their
        static fields stay uninitialised), so a path is built in the app from pieces (`make_string`);
        parameterised ones come from the app's own static helpers."""
        if kind == "path":
            return self.make_string(arg)
        if kind == "character":
            return self.vm.invoke(self.loc, "character", [int_ref(arg)])["id"]
        if kind == "search":
            return self.vm.invoke(self.loc, "search", [self.make_string(arg)])["id"]
        raise ValueError(kind)

    def make_string(self, s):
        """A Dart String equal to `s`, built in the app's heap with `invoke` only: runs of [0-9a-z]
        are `n.toRadixString(36)`, "/" is the first character of `AppLocations.search()`, "-" of
        `(-1).toString()`, and the pieces are joined with String `+`."""
        vm = self.vm
        out = None
        for piece in string_plan(s):
            if piece[0] == "b36":
                ref = vm.invoke(int_ref(piece[1]), "toRadixString", [int_ref(36)])["id"]
            elif piece[0] == "zero":
                ref = vm.invoke(int_ref(0), "toString")["id"]
            elif piece[0] == "slash":
                ref = vm.invoke(vm.invoke(self.loc, "search")["id"], "substring",
                                [int_ref(0), int_ref(1)])["id"]
            else:
                ref = vm.invoke(vm.invoke(int_ref(-1), "toString")["id"], "substring",
                                [int_ref(0), int_ref(1)])["id"]
            out = ref if out is None else vm.invoke(out, "+", [ref])["id"]
        got = vm.call("getObject", isolateId=vm.main_isolate(), objectId=out).get("valueAsString")
        if got != s:
            raise AppMemError("built %r, wanted %r" % (got, s))
        return out

    def push(self, loc_id):
        self.vm.invoke(self.router, "push", [loc_id])

    def can_pop(self):
        return self.vm.invoke(self.router, "canPop").get("valueAsString") == "true"

    def pop(self):
        self.vm.invoke(self.router, "pop", [])

    def current(self):
        """Where the router is: the uri of the top match of `routerDelegate.currentConfiguration`
        (a pushed route is an ImperativeRouteMatch with its own match list), or None."""
        vm = self.vm
        try:
            deleg = vm.field(self.router, "routerDelegate")
            conf = vm.field(deleg["id"], "currentConfiguration")
            matches = vm.call("getObject", isolateId=vm.main_isolate(),
                              objectId=vm.field(conf["id"], "matches")["id"])
            elems = matches.get("elements") or []
            uri = vm.field(conf["id"], "uri")
            if elems:
                try:
                    inner = vm.field(elems[-1]["id"], "matches")
                    uri = vm.field(inner["id"], "uri")
                except AppMemError:
                    pass
            return vm.invoke(uri["id"], "toString").get("valueAsString")
        except (AppMemError, KeyError, TypeError):
            return None


GENERATED_PATHS = ("/discovery-explore", "/discovery-home", "/discovery-trending")
STEPS = ([("characters", "path", "/characters"), ("details", "character", CHARACTER_ID),
          ("search", "search", SEARCH_QUERY), ("settings", "path", "/settings"),
          ("catalogue", "path", "/catalogue")]
         + [("flow:" + p.strip("/"), "path", p) for p in GENERATED_PATHS])


# --- one launch ----------------------------------------------------------------------------------
def find_vm_url(udid, pid, since, timeout=90, sim=simctl):
    """The VM service URL the app's engine logged (device log, by pid)."""
    t0 = time.time()
    while time.time() - t0 < timeout:
        out = sim("spawn", udid, "log", "show", "--style", "compact", "--start", since,
                  "--predicate", 'processID == %d AND eventMessage CONTAINS "Dart VM service"' % pid,
                  check=False, timeout=60)
        m = VM_LINE.search(out or "")
        if m:
            return m.group(1)
        time.sleep(2)
    raise AppMemError("no VM service URL for pid %d in %d s" % (pid, timeout))


def screenshot(udid, path):
    raw = path + ".raw.png"
    simctl("io", udid, "screenshot", raw, check=False)
    if os.path.exists(raw):
        subprocess.run(["/usr/bin/sips", "-Z", "1200", raw, "--out", path], capture_output=True)
        os.remove(raw)


def one_launch(udid, n, run_dir, idle_s=60, settle_s=5, step_s=3, shots=False, log=print):
    simctl("terminate", udid, BUNDLE_ID, check=False)
    time.sleep(2)
    since = time.strftime("%Y-%m-%d %H:%M:%S")
    out = simctl("launch", udid, BUNDLE_ID)
    m = re.search(r":\s*(\d+)\s*$", out.strip())
    if not m:
        raise AppMemError("no pid in `simctl launch` output: %r" % out)
    pid = int(m.group(1))
    t_launch = time.time()
    series = FootprintSeries(pid).start()
    rec = {"launch": n, "pid": pid, "checkpoints": {}, "steps": []}
    try:
        vm = VmService(find_vm_url(udid, pid, since))
        j = Journey(vm)
        t0 = time.time()
        while not j.ready():
            if time.time() - t0 > 60:
                raise AppMemError("the router did not appear in 60 s")
            time.sleep(0.5)
        rec["router_ready_s"] = round(time.time() - t_launch, 2)
        time.sleep(settle_s)

        def checkpoint(name):
            m = series.sample()
            rec["checkpoints"][name] = {"t_s": round(time.time() - t_launch, 2), "app": m,
                                        "dart": vm.memory(), "location": j.current()}
            if shots:
                screenshot(udid, os.path.join(run_dir, "launch%d-%s.png" % (n, name.replace(":", "-"))))
            log("launch %d %-24s footprint %6.1f MiB  heap %6.1f MiB  at %s" % (
                n, name, (m or {}).get("footprint", 0) / 2 ** 20,
                (rec["checkpoints"][name]["dart"]["heap_used"] or 0) / 2 ** 20,
                rec["checkpoints"][name]["location"]))
        checkpoint("launch")
        pushed = 0
        for name, kind, arg in STEPS:
            j.push(j.location(kind, arg))
            pushed += 1
            time.sleep(step_s)
            m2 = series.sample()
            rec["steps"].append({"step": name, "location": j.current(),
                                 "footprint": (m2 or {}).get("footprint")})
            if shots and n == 1:  # what each step shows, once (the checkpoints are every launch)
                screenshot(udid, os.path.join(run_dir, "launch1-step%02d-%s.png" % (
                    pushed, name.replace(":", "-"))))
        pops = 0
        while j.can_pop() and pops < pushed + 2:  # "back": to home
            j.pop()
            pops += 1
            time.sleep(0.7)
        rec["pops"] = pops
        time.sleep(step_s)
        checkpoint("journey")
        time.sleep(idle_s)
        checkpoint("idle")
        rec["simulator"] = simulator_memory(udid, pid)
    finally:
        series.stop()
        rec["peak_footprint"] = series.peak()
        rec["series"] = series.rows
    return rec


def quiet_machine(udid):
    """Intruders for a result run: other Bazel servers or simulators (our own device excluded)."""
    procs = lockmod.list_processes()
    own = set(descendants(launchd_sim_pid(udid, procs), procs)) if udid else set()
    return [i for i in lockmod.find_intruders(procs) if i["pid"] not in own]


def run(run_id, tree=None, app=None, launches=3, idle_s=60, shots=False, proof=False, mode="debug",
        log=print):
    if mode != "debug":
        raise AppMemError("%s mode cannot run on the simulator: the rules refuse a non-debug simulator "
                          "app and Flutter runs AOT on devices only (needs a device, Q-014)" % mode)
    if bool(tree) == bool(app):
        raise AppMemError("give exactly one of --tree REF or --app PATH")
    run_dir = os.path.join(OUT_ROOT, run_id)
    os.makedirs(run_dir, exist_ok=True)
    result = {"run_id": run_id, "mode": mode, "proof": proof, "launches": [], "device": DEVICE,
              "runtime": RUNTIME, "simulator": SIM_NAME, "timing_valid": False,
              "note": "tooling proof, not a result" if proof else "",
              "caveat": DEBUG_CAVEAT}
    import run_matrix as rm
    rm.install_term_handler()  # T-0089 review 4: before the build and the simulator
    # T-0089 review 5: a proof holds the perf lock shared (never inside a timed window); a result
    # run holds it exclusively (no other run, no foreign Bazel server or simulator at the start).
    lock = lock_fn(proof)
    with lock:
        return _run_locked(run_id, run_dir, result, tree, app, launches, idle_s, shots, proof, log)


def lock_fn(proof):
    import run_matrix as rm
    if proof:
        return lockmod.SharedProbe(rm.LOCK_PATH)
    return lockmod.PerfLock(path=rm.LOCK_PATH)


def _run_locked(run_id, run_dir, result, tree, app, launches, idle_s, shots, proof, log):
    sim = Simulator()
    with open(os.path.join(run_dir, "simctl-list-before.txt"), "w") as f:
        f.write(listing_text())
    try:
        if tree:
            app_path, sha = build_app(tree, run_dir)
            result.update(tree={"ref": tree, "commit": sha})
        else:
            app_path = unpack(os.path.abspath(app), run_dir)
            result.update(app=os.path.basename(app))
        udid = sim.create()
        result["udid"] = udid
        time.sleep(15)  # a fresh device shows system banners for a while (F-0009 gotcha 5)
        simctl("install", udid, app_path)
        intr = quiet_machine(udid)
        result["intruders_at_start"] = intr
        result["timing_valid"] = not proof and not intr
        for n in range(1, launches + 1):
            result["launches"].append(one_launch(udid, n, run_dir, idle_s=idle_s, shots=shots, log=log))
            with open(os.path.join(run_dir, "appmem.json"), "w") as f:
                json.dump(result, f, indent=1)
        result["summary"] = summarize(result["launches"])
    finally:
        simctl("terminate", sim.udid, BUNDLE_ID, check=False) if sim.udid else None
        result["simulator_deleted"] = sim.delete()
        with open(os.path.join(run_dir, "simctl-list-after.txt"), "w") as f:
            f.write(listing_text())
        with open(os.path.join(run_dir, "appmem.json"), "w") as f:
            json.dump(result, f, indent=1)
    return result


def summarize(launches):
    """Median over launches per checkpoint: app footprint, Dart heap, Simulator tree."""
    import statistics
    out = {}
    for cp in ("launch", "journey", "idle"):
        fps = [l["checkpoints"][cp]["app"]["footprint"] for l in launches
               if l["checkpoints"].get(cp, {}).get("app")]
        heaps = [l["checkpoints"][cp]["dart"]["heap_used"] for l in launches
                 if l["checkpoints"].get(cp, {}).get("dart", {}).get("heap_used") is not None]
        out[cp] = {"app_footprint_median": statistics.median(fps) if fps else None,
                   "app_footprint_min": min(fps) if fps else None,
                   "app_footprint_max": max(fps) if fps else None,
                   "dart_heap_median": statistics.median(heaps) if heaps else None, "n": len(fps)}
    peaks = [l.get("peak_footprint") for l in launches if l.get("peak_footprint")]
    sims = [l["simulator"]["tree_footprint"] for l in launches if l.get("simulator")]
    out["app_peak_median"] = statistics.median(peaks) if peaks else None
    out["simulator_tree_median"] = statistics.median(sims) if sims else None
    return out


def cleanup():
    n = 0
    for udid in devices_named(SIM_NAME):
        simctl("shutdown", udid, check=False)
        simctl("delete", udid, check=False)
        n += 1
    return n


def main(argv=None):
    import run_matrix as rm
    rm.install_term_handler()  # T-0089 review 4: first, before anything is cloned or booted
    ap = argparse.ArgumentParser(prog="appmem.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("run")
    r.add_argument("--run-id", required=True)
    r.add_argument("--tree", default=None, help="build the app from a private clone of this ref")
    r.add_argument("--app", default=None, help="a built .ipa or .app")
    r.add_argument("--launches", type=int, default=3)
    r.add_argument("--idle-s", type=float, default=60)
    r.add_argument("--mode", default="debug", choices=["debug", "profile"])
    r.add_argument("--screenshots", action="store_true", help="a screenshot per checkpoint (<=1200 px)")
    r.add_argument("--proof", action="store_true", help="a tooling proof: never a result")
    sub.add_parser("cleanup")
    a = ap.parse_args(argv)
    if a.cmd == "cleanup":
        print("deleted %d simulator(s) named %s" % (cleanup(), SIM_NAME))
        return 0
    try:
        res = run(a.run_id, a.tree, a.app, a.launches, a.idle_s, a.screenshots, a.proof, a.mode)
    except AppMemError as e:
        print("FAILED: %s" % e, file=sys.stderr)
        return 1
    except lockmod.LockBusy as e:
        print("REFUSED: %s" % e, file=sys.stderr)
        return 2
    print(json.dumps(dict(res.get("summary") or {}, caveat=DEBUG_CAVEAT), indent=1))
    return 0 if res.get("simulator_deleted") else 3


if __name__ == "__main__":
    sys.exit(main())

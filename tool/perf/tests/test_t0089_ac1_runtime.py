"""T-0089-AC1 (harness for items 7 and 8): the run-time memory tool (`appmem.py`) and the dev-session
cell. simctl, the VM service, the app and Bazel are faked: no simulator is created or touched, no
Bazel server starts."""
import io
import json
import os
import shutil
import tempfile
import time
import unittest

import helpers  # noqa: F401
import appmem
import edits
import run_matrix as rm


class FakeVm:
    """A Dart heap of Strings and ints, answering invoke / getObject like the VM service does."""

    def __init__(self):
        self.objs = {}
        self.n = 0
        self.calls = []

    def new(self, value):
        self.n += 1
        oid = "objects/%d/0" % self.n
        self.objs[oid] = value
        return oid

    def value(self, oid):
        if oid.startswith("objects/int-"):
            return int(oid[len("objects/int-"):])
        return self.objs[oid]

    def call(self, method, **p):
        self.calls.append((method, p))
        if method == "getObject":
            return {"valueAsString": self.value(p["objectId"])}
        raise AssertionError(method)

    def main_isolate(self):
        return "isolates/1"

    def invoke(self, target, selector, args=()):
        recv = self.value(target) if not target.startswith("classes/") else target
        a = [self.value(x) for x in args]
        if target == "classes/loc":
            if selector == "search":
                return {"id": self.new("/search" + ("?q=" + a[0] if a else ""))}
            if selector == "character":
                return {"id": self.new("/characters/%d" % a[0])}
        if selector == "toRadixString":
            return {"id": self.new(appmem.b36(recv) if a[0] == 36 else str(recv))}
        if selector == "toString":
            return {"id": self.new(str(recv))}
        if selector == "substring":
            return {"id": self.new(recv[a[0]:a[1]])}
        if selector == "+":
            return {"id": self.new(recv + a[0])}
        raise AssertionError((target, selector))


class StringPlanTest(unittest.TestCase):
    def test_T_0089_AC1_make_string_builds_locations_in_the_app_heap(self):
        vm = FakeVm()
        j = appmem.Journey(vm)
        j.loc = "classes/loc"
        for s in ("/characters", "/settings", "/catalogue", "/discovery-explore", "/discovery-home",
                  "/a0b", "/0/00x", "/notifications-details-recommendations"):
            oid = j.make_string(s)
            self.assertEqual(vm.value(oid), s)
        self.assertEqual(vm.value(j.location("character", 100000)), "/characters/100000")
        self.assertEqual(vm.value(j.location("search", "man")), "/search?q=man")

    def test_T_0089_AC1_string_plan_pieces_are_smis_without_leading_zeros(self):
        for s in ("recommendations", "0abc", "a00", "x" * 30):
            for piece in appmem.string_plan(s):
                if piece[0] == "b36":
                    self.assertLess(piece[1], 2 ** 62)
                    self.assertNotEqual(appmem.b36(piece[1])[0], "0")
        with self.assertRaises(ValueError):
            appmem.string_plan("/Caps")

    def test_T_0089_AC1_id_lists_use_the_http_interface_format(self):
        self.assertEqual(appmem.id_list(["objects/int-0", "objects/int-1"]),
                         "[objects/int-0, objects/int-1]")
        self.assertEqual(appmem.id_list([]), "[]")

    def test_T_0089_AC1_the_journey_covers_the_brief(self):
        names = [s[0] for s in appmem.STEPS]
        self.assertEqual(names[:5], ["characters", "details", "search", "settings", "catalogue"])
        self.assertEqual(len([n for n in names if n.startswith("flow:")]), 3)


class VmServiceTest(unittest.TestCase):
    def test_T_0089_AC1_vm_service_http_calls_and_errors(self):
        seen = []

        def opener(url):
            seen.append(url)
            if "/getVM?" in url:
                body = {"result": {"isolates": [{"id": "isolates/9", "name": "main"}],
                                   "_currentRSS": 5, "_maxRSS": 6}}
            elif "/getMemoryUsage?" in url:
                body = {"result": {"heapUsage": 1, "heapCapacity": 2, "externalUsage": 3}}
            else:
                body = {"error": {"code": -32602, "message": "Invalid params"}}
            return io.BytesIO(json.dumps(body).encode())
        vm = appmem.VmService("http://127.0.0.1:1/tok=/", opener=opener)
        self.assertEqual(vm.memory(), {"heap_used": 1, "heap_capacity": 2, "external": 3,
                                       "vm_current_rss": 5, "vm_max_rss": 6})
        self.assertTrue(seen[0].startswith("http://127.0.0.1:1/tok=/getVM?"))
        with self.assertRaises(appmem.AppMemError):
            vm.invoke("objects/1/0", "pop", ["objects/int-1", "objects/int-2"])
        self.assertIn("argumentIds=%5Bobjects%2Fint-1%2C+objects%2Fint-2%5D", seen[-1])

    def test_T_0089_AC1_vm_url_is_read_from_the_device_log(self):
        line = ("2026-12-04 17:26:25.675 Df mini_client_ios[9161:25dbfb] (Flutter) flutter: The Dart VM "
                "service is listening on http://127.0.0.1:64180/mzjgwT6bLvY=/\n")
        url = appmem.find_vm_url("U", 9161, "now", timeout=5, sim=lambda *a, **k: line)
        self.assertEqual(url, "http://127.0.0.1:64180/mzjgwT6bLvY=/")


class SimulatorTest(unittest.TestCase):
    def fake_simctl(self, devices):
        calls = []

        def sim(*args, check=True, timeout=300):
            calls.append(args)
            if args[:2] == ("list", "devices"):
                return json.dumps({"devices": {"rt": [{"name": n, "udid": u} for n, u in devices]}})
            if args[0] == "create":
                devices.append((args[1], "NEW"))
                return "NEW\n"
            if args[0] == "delete":
                devices[:] = [d for d in devices if d[1] != args[1]]
            return ""
        return sim, calls

    def test_T_0089_AC1_simulator_is_task_owned_and_deleted(self):
        devices = [("mc-T-0091-engineer-955", "OTHER"), ("iPhone 17 Pro", "SHARED"),
                   ("mc-T-0089-perf", "LEFTOVER")]
        sim, calls = self.fake_simctl(devices)
        s = appmem.Simulator(sim=sim)
        self.assertEqual(s.create(), "NEW")
        touched = {a[1] for a in calls if a[0] in ("shutdown", "delete", "boot", "bootstatus")}
        self.assertEqual(touched, {"LEFTOVER", "NEW"})  # never another agent's or a shared device
        self.assertTrue(s.delete())
        self.assertEqual([d[1] for d in devices], ["OTHER", "SHARED"])
        with self.assertRaises(ValueError):
            appmem.Simulator(name="mc-T-0091-engineer-955")

    def test_T_0089_AC1_profile_mode_is_refused_with_the_reason(self):
        with self.assertRaises(appmem.AppMemError) as cm:
            appmem.run("x", app="/nonexistent.app", mode="profile")
        self.assertIn("simulator", str(cm.exception))
        self.assertIn("Q-014", str(cm.exception))


class MemoryTest(unittest.TestCase):
    def test_T_0089_AC1_simulator_processes_are_reported_without_the_app(self):
        procs = [(1, 0, "/sbin/launchd"), (50, 1, "launchd_sim /Users/x/Devices/UDID-1/data/var/run/"
                                                 "launchd_bootstrap.plist"),
                 (51, 50, "/RuntimeRoot/SpringBoard"), (52, 50, "/x/mini_client_ios.app/mini_client_ios"),
                 (53, 51, "child"), (60, 1, "launchd_sim /Devices/UDID-2/data"),
                 (61, 60, "other-sim-process"),
                 (70, 1, "/Library/.../com.apple.CoreSimulator.CoreSimulatorService")]
        fps = {50: 10, 51: 200, 52: 999, 53: 5, 61: 7777, 70: 40}

        def fp(pid):
            return {"footprint": fps[pid]} if pid in fps else None
        m = appmem.simulator_memory("UDID-1", 52, procs, fp_fn=fp)
        self.assertEqual(m["launchd_sim"], 50)
        self.assertEqual(m["tree_footprint"], 215)  # app (999) and the other device (7777) excluded
        self.assertEqual(m["top"][0]["footprint"], 200)
        self.assertEqual(m["core_simulator_service"], 40)

    def test_T_0089_AC1_footprint_series_and_summary(self):
        vals = iter([10, 30, 20])
        s = appmem.FootprintSeries(1, fp_fn=lambda p: {"footprint": next(vals)})
        for _ in range(3):
            s.sample()
        self.assertEqual(s.peak(), 30)
        mk = lambda fp, h: {"app": {"footprint": fp}, "dart": {"heap_used": h}}  # noqa: E731
        launches = [{"checkpoints": {"launch": mk(1, 10), "journey": mk(4, 40), "idle": mk(3, 30)},
                     "peak_footprint": 5, "simulator": {"tree_footprint": 100}},
                    {"checkpoints": {"launch": mk(2, 20), "journey": mk(6, 60), "idle": mk(5, 50)},
                     "peak_footprint": 7, "simulator": {"tree_footprint": 120}},
                    {"checkpoints": {"launch": mk(3, 30), "journey": mk(5, 50), "idle": mk(4, 40)},
                     "peak_footprint": 6, "simulator": {"tree_footprint": 110}}]
        s = appmem.summarize(launches)
        self.assertEqual(s["launch"]["app_footprint_median"], 2)
        self.assertEqual(s["journey"]["app_footprint_max"], 6)
        self.assertEqual(s["idle"]["dart_heap_median"], 40)
        self.assertEqual((s["app_peak_median"], s["simulator_tree_median"]), (6, 110))


class ResidentStatsTest(unittest.TestCase):
    def test_T_0089_AC1_resident_load_is_summed_with_the_bazel_tree_by_time(self):
        class S:
            pass
        smp, res = S(), S()
        smp._t0, res._t0 = 100.0, 99.5
        smp.tree = [(0.0, 1000, 0, 1), (1.0, 3000, 0, 1), (2.0, 2000, 0, 1)]
        res.tree = [(0.5, 10, 0, 1), (1.5, 500, 0, 1), (2.5, 20, 0, 1)]  # = 0, 1, 2 s on smp's clock
        res.rows = [(0.5, 7, 1, "app", 10, 0, 1.0), (2.5, 7, 1, "app", 20, 0, 3.5)]
        st = rm.resident_stats(smp, {"by_class": {"app": {"peak_footprint": 20}}}, res)
        self.assertEqual(st["peak_footprint"], 500)
        self.assertEqual(st["total_peak_footprint"], 3500)
        self.assertEqual(st["cpu_s"], 2.5)
        self.assertEqual(st["class_peak_footprint"], {"app": 20})


class DevSessionTest(unittest.TestCase):
    """run_devsession with Bazel, the build, simctl and the app faked."""

    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0089-dev-")
        self.repo = os.path.join(self.root, "repo")
        for rel in edits.all_paths():
            os.makedirs(os.path.join(self.repo, os.path.dirname(rel)), exist_ok=True)
            with open(os.path.join(edits.REPO, rel), "rb") as f, \
                    open(os.path.join(self.repo, rel), "wb") as g:
                g.write(f.read())
        self.before = edits.tree_hash(self.repo, edits.all_paths())
        self.saved = (rm.OUT_ROOT, rm.run_build, rm.Bazel, rm.OB_PREFIX, rm.find_ipa,
                      appmem.launchd_sim_pid, appmem.simulator_memory, appmem.footprint)
        rm.OUT_ROOT, rm.OB_PREFIX = os.path.join(self.root, "out"), os.path.join(self.root, "ob-")
        rm.find_ipa = lambda ob: "/x.ipa"
        appmem.launchd_sim_pid = lambda udid, procs=None: 4242
        appmem.simulator_memory = lambda udid, pid, procs=None: {"tree_footprint": 1}
        appmem.footprint = lambda pid: {"footprint": 2}
        self.builds = []
        test = self

        class B:
            def __init__(s, ob, repo, batch=False, startup=(), env=None):
                s.output_base, s.repo = ob, repo

            def shutdown(s):
                pass

            def server_pid(s):
                return None

        def fake_build(bz, build, arm, d, *a, resident_fn=None, **k):
            test.builds.append((os.path.relpath(d, rm.OUT_ROOT), resident_fn() if resident_fn else None,
                                list(test.run.extra_own_pids)))
            null = d.endswith("/null") or d.endswith("restore-null")
            return {"exit": 0, "executed_spawns": 0 if null else 3, "pairs_executed": [],
                    "contaminated": False, "contamination": [], "dir": d, "exec_log_present": True,
                    "resident": {"peak_footprint": 9} if resident_fn else None}
        rm.run_build, rm.Bazel = fake_build, B

        class Sim:
            def __init__(s):
                s.udid, s.events = None, test.sim_events

            def create(s):
                s.udid = "UDID"
                s.events.append("create")
                return s.udid

            def delete(s):
                if s.udid:
                    s.events.append("delete")
                s.udid = None
                return True
        self.sim_events = []
        self.Sim = Sim

    def tearDown(self):
        (rm.OUT_ROOT, rm.run_build, rm.Bazel, rm.OB_PREFIX, rm.find_ipa, appmem.launchd_sim_pid,
         appmem.simulator_memory, appmem.footprint) = self.saved
        shutil.rmtree(self.root, ignore_errors=True)

    def test_T_0089_AC1_dev_session_measures_quiet_dev_quiet_and_always_deletes_the_simulator(self):
        self.run = rm.Run("dev", repo=self.repo)
        rm.run_devsession(self.run, rm.SmokeLock(), repeats=2, sim_factory=self.Sim,
                          install_and_launch=lambda udid, ipa: 777, settle_s=0)
        with open(self.run.results_path) as f:
            recs = [json.loads(ln) for ln in f]
        cells = [r["cell"] for r in recs if "stats" in r]
        for eid in ("E01", "E03"):
            for phase in ("quiet", "dev", "quiet2"):
                self.assertEqual(cells.count("B1-D-%s-%s" % (eid, phase)), 2, (eid, phase))
        dev = [b for b in self.builds if "/dev/dev/" in b[0]]
        self.assertTrue(dev and all(b[1] == [4242] and b[2] == [4242] for b in dev))
        quiet = [b for b in self.builds if "/dev/quiet" in b[0]]
        self.assertTrue(quiet and all(b[1] is None and b[2] == [] for b in quiet))
        self.assertEqual(self.sim_events, ["create", "delete"])
        variants = [r["variant"] for r in recs if r.get("cell", "").startswith("B1-D-E01-")]
        self.assertEqual(len(set(variants)), len(variants))  # a fresh variant every repeat
        self.assertTrue(any(r.get("cell") == "B1-D-dev-resident" for r in recs))
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()), self.before)

    def test_T_0089_AC1_dev_session_deletes_the_simulator_when_a_build_fails(self):
        self.run = rm.Run("dev2", repo=self.repo)
        good = rm.run_build

        def failing(bz, build, arm, d, *a, **k):
            s = good(bz, build, arm, d, *a, **k)
            if "/dev/dev/" in d:
                s["exit"] = 1
            return s
        rm.run_build = failing
        with self.assertRaises(rm.SeriesFailure):
            rm.run_devsession(self.run, rm.SmokeLock(), repeats=1, sim_factory=self.Sim,
                              install_and_launch=lambda udid, ipa: 777, settle_s=0)
        self.assertEqual(self.sim_events, ["create", "delete"])
        self.assertEqual(self.run.extra_own_pids, [])
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()), self.before)


class BoundsFileTest(unittest.TestCase):
    def test_T_0089_AC1_committed_bounds_are_copied_into_the_run_with_their_hash(self):
        d = tempfile.mkdtemp(prefix="mc-t0089-bounds-")
        saved = rm.OUT_ROOT
        rm.OUT_ROOT = d
        try:
            p = os.path.join(d, "b.json")
            with open(p, "w") as f:
                json.dump({"bounds_version": edits.BOUNDS_VERSION, "edits": {"E01": {"B1": {
                    "lo": [["DartKernel", "//a:a"]], "hi": [["DartKernel", "//a:a"]]}}}}, f)
            run = rm.Run("b")
            data = rm.use_bounds(run, p)
            self.assertEqual(run.exp_for("B1", "E01")["lo"], [["DartKernel", "//a:a"]])
            self.assertEqual(len(data["source"]["sha256"]), 64)
            with open(os.path.join(run.dir, "expected.json")) as f:
                self.assertEqual(json.load(f)["source"], data["source"])
            with open(p, "w") as f:
                json.dump({"bounds_version": 1}, f)
            with self.assertRaises(ValueError):
                rm.use_bounds(run, p)
        finally:
            rm.OUT_ROOT = saved
            shutil.rmtree(d, ignore_errors=True)


if __name__ == "__main__":
    unittest.main()

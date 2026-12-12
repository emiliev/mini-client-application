"""T-0082-AC1: the scenario runner and the edit set.

Edits run on a temporary copy of the edited files, never on the checkout. The series tests replace
Bazel and the measured build with fakes, so no Bazel server starts and nothing is timed.
"""
import hashlib
import json
import os
import shutil
import subprocess
import tempfile
import unittest

import helpers  # noqa: F401
import edits
import run_matrix as rm


def copy_edit_files(dst):
    """The committed bytes (`git show HEAD:path`), not the working tree, which a running perf series
    may have edited."""
    for rel in edits.all_paths():
        os.makedirs(os.path.join(dst, os.path.dirname(rel)), exist_ok=True)
        data = subprocess.run(["git", "show", "HEAD:" + rel], cwd=edits.REPO, capture_output=True,
                              check=True).stdout
        with open(os.path.join(dst, rel), "wb") as f:
            f.write(data)


def file_sha(root, rel):
    with open(os.path.join(root, rel), "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


class EditTest(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0082-edits-")
        copy_edit_files(self.root)

    def tearDown(self):
        shutil.rmtree(self.root, ignore_errors=True)

    def test_T_0082_AC1_apply_then_revert_is_byte_identical(self):
        before = edits.tree_hash(self.root, edits.all_paths())
        ed = edits.Editor(self.root)
        for e in edits.EDITS.values():
            pre = file_sha(self.root, e.path)
            for k in (1, 2, 7):
                h = ed.apply(e, k)
                self.assertNotEqual(h, pre, "%s v%d changed nothing" % (e.id, k))
                self.assertEqual(h, file_sha(self.root, e.path))
            self.assertEqual(ed.revert(e), pre)
            self.assertEqual(file_sha(self.root, e.path), pre)
        self.assertEqual(edits.tree_hash(self.root, edits.all_paths()), before)

    def test_T_0082_AC1_variants_are_distinct_and_never_accumulate(self):
        ed = edits.Editor(self.root)
        for e in edits.EDITS.values():
            seen = set()
            for k in range(1, 12):
                seen.add(ed.apply(e, k))
            self.assertEqual(len(seen), 11, e.id)
            # Variant 3 after 11 others equals variant 3 applied first: computed from the pre-image.
            again = ed.apply(e, 3)
            ed.revert(e)
            self.assertEqual(ed.apply(e, 3), again)
            ed.revert(e)

    def test_T_0082_AC1_two_edits_on_one_file_share_the_original_pre_image(self):
        ed = edits.Editor(self.root)
        e3, e4 = edits.EDITS["E03"], edits.EDITS["E04"]
        self.assertEqual(e3.path, e4.path)
        pre = file_sha(self.root, e3.path)
        ed.apply(e3, 2)
        ed.apply(e4, 2)  # rendered from the original, so E03's text is gone
        with open(os.path.join(self.root, e4.path)) as f:
            text = f.read()
        self.assertIn("mcPerfTap2", text)
        self.assertNotIn("mc-perf E03", text)
        ed.revert_all()
        self.assertEqual(file_sha(self.root, e3.path), pre)

    def test_T_0082_AC1_crashed_run_reverts_from_the_state_file(self):
        state = os.path.join(self.root, "state.json")
        e = edits.EDITS["E09"]
        pre = file_sha(self.root, e.path)
        edits.Editor(self.root, state).apply(e, 4)
        self.assertNotEqual(file_sha(self.root, e.path), pre)
        # A new process (fresh Editor) finds the pre-image on disk.
        self.assertEqual(edits.Editor(self.root, state).revert_all(), [e.path])
        self.assertEqual(file_sha(self.root, e.path), pre)
        self.assertFalse(os.path.exists(state))

    def test_T_0082_AC1_png_edit_keeps_a_valid_png(self):
        e = edits.EDITS["E11"]
        with open(os.path.join(self.root, e.path), "rb") as f:
            pre = f.read()
        out = e.render(pre, 5)
        self.assertEqual(out[:8], pre[:8])
        self.assertTrue(out.endswith(pre[-12:]))  # IEND chunk unchanged and last
        self.assertIn(b"tEXtComment\x00mc-perf E11 v5", out)

    def test_T_0082_AC1_ambiguous_anchor_is_refused(self):
        t = edits.Insert("x\n", "y{k}\n")
        with self.assertRaises(ValueError):
            t.apply(b"x\nx\n", 1)
        with self.assertRaises(ValueError):
            edits.EDITS["E01"].render(b"", 1)

    def test_T_0082_AC1_every_edit_has_bounds_for_each_build(self):
        for e in edits.EDITS.values():
            for b in e.builds:
                terms = edits.expected_terms(e, b)
                self.assertTrue(terms and terms["lo"] and terms["hi"], (e.id, b))
                for g, _q in terms["lo"] + terms["hi"]:
                    self.assertIn(g, edits.GROUPS)

    def test_T_0082_AC1_resolve_intersects_with_the_action_graph(self):
        pairs = [("DartKernel", "//a:a"), ("DartAnalyze", "//a:a"), ("TestRunner", "//a:t")]
        got = edits.resolve_terms([("K", "q1"), ("TR", "q2")],
                                  lambda q: {"q1": ["//a:a", "//b:b"], "q2": ["//a:t"]}[q], pairs)
        self.assertEqual(got, {("DartKernel", "//a:a"), ("TestRunner", "//a:t")})


class MetricsTest(unittest.TestCase):
    def test_T_0082_AC1_null_build_with_actions_fails_the_series(self):
        self.assertTrue(rm.check_null({"executed_spawns": 0}))
        with self.assertRaises(rm.SeriesFailure) as cm:
            rm.check_null({"executed_spawns": 2, "pairs_executed": [["DartKernel", "//a:a"]]})
        self.assertIn("executed 2 spawns", str(cm.exception))

    def test_T_0082_AC1_minimality_precision_and_recall(self):
        exp = {"lo": [["K", "//a:a"], ["TR", "//a:t"]], "hi": [["K", "//a:a"], ["TR", "//a:t"],
                                                              ["Ag", "//a:di"]]}
        m = rm.minimality([["K", "//a:a"], ["Ag", "//a:di"], ["K", "//b:b"],
                           ["DartCompile", "@ext//:tool"]], exp)
        self.assertEqual((m["O"], m["precision"], m["recall"]), (3, round(2 / 3, 4), 0.5))
        self.assertEqual(m["over"], [["K", "//b:b"]])
        self.assertEqual(m["missing"], [["TR", "//a:t"]])

    def test_T_0082_AC1_noise_cv_and_gate_threshold(self):
        self.assertIsNone(rm.cv([1.0]))
        self.assertAlmostEqual(rm.cv([9.0, 10.0, 11.0]), 0.1)
        self.assertEqual(rm.gate_threshold(0.01), 0.05)
        self.assertAlmostEqual(rm.gate_threshold(0.1), 0.3)


class ForeignCpuTest(unittest.TestCase):
    def test_T_0082_AC1_foreign_process_above_one_core_marks_contamination(self):
        w = rm.ForeignCpuWatch(lambda: {10, 11}, interval=1.0, helpers=None)
        w._names = {50: "/usr/bin/yes", 10: "bazel", 60: "idle"}
        self.assertEqual(w.poll(0.0, {10: 0.0, 50: 0.0, 60: 0.0}), [])
        self.assertEqual(w.poll(1.0, {10: 9.0, 50: 2.0, 60: 0.1}), [])  # one hot interval: not yet
        ev = w.poll(2.0, {10: 18.0, 50: 4.0, 60: 0.2})
        self.assertEqual([e["pid"] for e in ev], [50])  # our own tree (pid 10) is never foreign

    def test_T_0082_AC1_build_helpers_are_not_contamination(self):
        paths = {70: "/Applications/Xcode.app/Contents/Developer/usr/bin/ibtoold"}
        w = rm.ForeignCpuWatch(lambda: set(), interval=1.0, exe_fn=paths.get)
        for t, c in ((0.0, 0.0), (1.0, 3.0), (2.0, 6.0), (3.0, 9.0)):
            self.assertEqual(w.poll(t, {70: c}), [])
        self.assertGreater(sum(w.helper_cpu.values()), 8.0)
        self.assertEqual(w.helper_max_cores["ibtoold"], 3.0)

    def test_T_0082_AC1_ide_tools_and_a_foreign_xcodebuild_are_contamination(self):
        """Issue 8: the exemption is an exact executable allowlist, not a substring of argv."""
        x = "/Applications/Xcode.app/Contents/Developer"
        paths = {81: x + "/Toolchains/XcodeDefault.xctoolchain/usr/bin/clangd",
                 82: x + "/Toolchains/XcodeDefault.xctoolchain/usr/bin/sourcekit-lsp",
                 83: x + "/usr/bin/xcodebuild",
                 84: "/tmp/evil/ibtoold",  # an allowlisted name outside the allowed directories
                 85: "/Library/Developer/PrivateFrameworks/CoreSimulator.framework/Versions/A/"
                     "XPCServices/com.apple.CoreSimulator.CoreSimulatorService.xpc/Contents/MacOS/"
                     "com.apple.CoreSimulator.CoreSimulatorService"}
        w = rm.ForeignCpuWatch(lambda: set(), interval=1.0, exe_fn=paths.get)
        w._names = {p: paths[p] for p in paths}
        events = []
        for t in (0.0, 1.0, 2.0):
            events += w.poll(t, {p: 2.0 * t for p in paths})
        self.assertEqual(sorted(e["pid"] for e in events), [81, 82, 83, 84])
        self.assertIn("com.apple.CoreSimulator.CoreSimulatorService", w.helper_cpu)
        self.assertFalse(rm.is_build_helper(""))
        self.assertFalse(rm.is_build_helper("/usr/bin/swift"))


class FakeLock:
    def __init__(self, intrude_on_calls=()):
        self.events = []
        self.calls = 0
        self.intrude = set(intrude_on_calls)
        self.own_output_bases = []

    def check(self):
        self.calls += 1
        if self.calls in self.intrude:
            ev = {"t": 0, "intruders": [{"pid": 1, "kind": "simulator", "cmd": "launchd_sim"}]}
            self.events.append(ev)
            return ev["intruders"]
        return []


class FakeBazel(rm.Bazel):
    """Runs a short `sleep` instead of Bazel."""

    def argv(self, command, args):
        return ["/bin/sleep", "1.6"]

    def server_pid(self):
        return None


class RunBuildTest(unittest.TestCase):
    def setUp(self):
        self.saved = (rm.power_state, rm.battery_pct)
        self.power = {"source": "ac", "low_power": False, "ok": True}
        rm.power_state = lambda: dict(self.power)
        # T-0097: the faked battery state must not meet the real battery's level (the runner
        # refuses below 30 %, which made this test fail whenever the Mac's battery was low).
        rm.battery_pct = lambda: 80

    def tearDown(self):
        rm.power_state, rm.battery_pct = self.saved

    def test_T_0082_AC1_battery_power_marks_the_build_contaminated(self):
        self.power = {"source": "battery", "low_power": False, "ok": False}
        d = tempfile.mkdtemp(prefix="mc-t0082-rb-")
        try:
            bz = FakeBazel("/tmp/mc-t0082-none", repo=edits.REPO)
            s = rm.run_build(bz, "B1", "D", os.path.join(d, "a"), FakeLock(), poll=0.3)
            self.assertTrue(s["contaminated"])
            self.assertEqual(s["contamination"][-1]["kind"], "power")
        finally:
            shutil.rmtree(d, ignore_errors=True)

    def test_T_0082_AC1_mid_run_intruder_marks_the_build_contaminated(self):
        d = tempfile.mkdtemp(prefix="mc-t0082-rb-")
        try:
            bz = FakeBazel("/tmp/mc-t0082-none", repo=edits.REPO)
            s = rm.run_build(bz, "B1", "D", os.path.join(d, "a"), FakeLock(intrude_on_calls={1}),
                             poll=0.3)
            self.assertTrue(s["contaminated"])
            self.assertEqual(s["contamination"][0]["intruders"][0]["kind"], "simulator")
            self.assertEqual(s["exit"], 0)
            s = rm.run_build(bz, "B1", "D", os.path.join(d, "b"), FakeLock(), poll=0.3)
            self.assertFalse(s["contaminated"])
            self.assertGreater(s["wall_s"], 1.5)
            self.assertTrue(os.path.exists(os.path.join(d, "b", "stats.json")))
        finally:
            shutil.rmtree(d, ignore_errors=True)


class SeriesTest(unittest.TestCase):
    """run_series with Bazel and the measured build replaced by fakes."""

    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0082-series-")
        self.repo = os.path.join(self.root, "repo")
        copy_edit_files(self.repo)
        self.before = edits.tree_hash(self.repo, edits.all_paths())
        self.saved = (rm.OUT_ROOT, rm.run_build, rm.Bazel, rm.OB_PREFIX)
        rm.OUT_ROOT = os.path.join(self.root, "out")
        rm.OB_PREFIX = os.path.join(self.root, "ob-")
        self.calls = []
        self.null_actions = 0
        self.contaminate = set()
        self.fail = set()

        class B:
            def __init__(s, ob, repo, batch=False, startup=(), env=None):
                s.output_base, s.repo, s.batch = ob, repo, batch

            def shutdown(s):
                pass

            def info(s, keys):
                return {k: "1MB" for k in keys}

            def server_pid(s):
                return None

        def fake_build(bz, build, arm, d, perf_lock=None, explain=False, disk_cache=None,
                       classes=None, keep_outputs=False, poll=1.0):
            hashes = {rel: file_sha(self.repo, rel) for rel in edits.all_paths()}
            part = os.path.relpath(d, rm.OUT_ROOT).split(os.sep)
            self.calls.append((part, hashes))
            n = len(self.calls)
            is_null = "N" in part or "NR" in part or "restore-null" in part
            cont = n in self.contaminate
            failed = n in self.fail
            return {"exit": 1 if failed else 0, "executed_spawns": self.null_actions if is_null else 1,
                    "pairs_executed": [] if is_null else [["DartKernel", "//x:x"]],
                    "contaminated": cont, "contamination": [{"x": 1}] if cont else [], "dir": d,
                    "exec_log_present": True}

        rm.run_build = fake_build
        rm.Bazel = B

    def tearDown(self):
        rm.OUT_ROOT, rm.run_build, rm.Bazel, rm.OB_PREFIX = self.saved
        shutil.rmtree(self.root, ignore_errors=True)

    def series(self, **kw):
        run = rm.Run("t", repo=self.repo)
        rm.run_series(run, "B4", "D", FakeLock(), edit_ids=["E01", "E13"], repeats=3, n_null=2,
                      n_nr=1, **kw)
        with open(run.results_path) as f:
            return [json.loads(ln) for ln in f]

    def edit_calls(self, eid):
        return [(p, h) for p, h in self.calls if eid in p]

    def test_T_0082_AC1_each_repeat_applies_a_distinct_variant(self):
        recs = self.series()
        for eid in ("E01", "E13"):
            path = edits.EDITS[eid].path
            calls = self.edit_calls(eid)
            self.assertEqual(len(calls), 4)  # one warm-up + three measured
            shas = [h[path] for _p, h in calls]
            self.assertEqual(len(set(shas)), 4, "a variant was repeated")
            measured = [r for r in recs if r.get("cell") == "B4-D-" + eid and "discarded" not in r]
            self.assertEqual([r["variant"] for r in measured], [2, 3, 4])
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()), self.before)

    def test_T_0082_AC1_warm_up_null_build_with_actions_aborts_and_reverts(self):
        self.null_actions = 4
        with self.assertRaises(rm.SeriesFailure):
            self.series()
        self.assertFalse(self.edit_calls("E01"))  # no edit was measured
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()), self.before)

    def test_T_0082_AC1_crashed_null_build_fails_the_series(self):
        """Issue 3: calls are clean (1), N r0 (2): a non-zero exit with 0 spawns must not pass."""
        self.fail = {2}
        with self.assertRaises(rm.SeriesFailure) as cm:
            self.series()
        self.assertIn("exited 1", str(cm.exception))
        self.assertFalse(self.edit_calls("E01"))
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()), self.before)

    def test_T_0082_AC1_contaminated_repeat_is_discarded_and_redone_with_a_new_variant(self):
        # Calls: clean, N, N, NR, E01 warm-up, then the first measured E01 build (call 6).
        self.contaminate = {6}
        recs = self.series()
        discarded = [r for r in recs if r.get("discarded") == "contaminated"]
        self.assertEqual([(r["cell"], r["variant"]) for r in discarded], [("B4-D-E01", 2)])
        measured = [r for r in recs if r.get("cell") == "B4-D-E01" and "discarded" not in r]
        self.assertEqual([r["variant"] for r in measured], [3, 4, 5])  # never averaged in
        self.assertFalse(any(r["stats"].get("contaminated") for r in measured))
        self.assertEqual(edits.tree_hash(self.repo, edits.all_paths()), self.before)


if __name__ == "__main__":
    unittest.main()

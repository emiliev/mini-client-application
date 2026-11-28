"""T-0082 fix round (/code-review on 40216074): one test per issue. Nothing here runs Bazel."""
import json
import os
import shutil
import tempfile
import unittest
import zipfile

import helpers  # noqa: F401
import edits
import oracles
import report
import run_matrix as rm


class Tmp(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0082-fix-")

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)


def bep_stats(wall_ms, **kw):
    st = {"exit": 0, "contaminated": False, "bep": {"timing_ms": {"wallTimeInMs": wall_ms}},
          "wall_s": wall_ms / 1000.0 + 1, "executed_spawns": 0}
    st.update(kw)
    return st


class RerunTest(Tmp):
    """Issue 1: a re-run under the same run id never pairs an old record with new raw files."""

    def test_T_0082_AC1_rerun_gets_a_fresh_directory(self):
        d = os.path.join(self.d, "B3-D", "warm", "N", "r0")
        self.assertEqual(rm.fresh_dir(d), d)
        with open(os.path.join(d, "stats.json"), "w") as f:
            f.write("{}")
        self.assertEqual(rm.fresh_dir(d), d + "-a2")
        with open(os.path.join(d + "-a2", "bep.json"), "w") as f:
            f.write("")
        self.assertEqual(rm.fresh_dir(d), d + "-a3")

    def test_T_0082_AC1_old_record_is_not_read_through_an_overwritten_directory(self):
        d = os.path.join(self.d, "B3-D", "warm", "N", "r0")
        os.makedirs(d)
        # The directory now belongs to a later build (other BEP wall time).
        with open(os.path.join(d, "stats.json"), "w") as f:
            json.dump(bep_stats(9999), f)
        old = {"cell": "B3-D-N", "repeat": 0, "stats": bep_stats(3750)}
        new = {"cell": "B3-D-N", "repeat": 1, "stats": bep_stats(3700, wall_precise_s=3.72,
                                                                launch_s=0.02)}
        report.add_precise_wall(self.d, [old, new])
        self.assertEqual(old["stats"]["wall_precise_s"], 3.75)  # BEP wall only, no foreign launch
        self.assertTrue(old["stats"]["launch_unverified"])
        self.assertEqual(new["stats"]["wall_precise_s"], 3.72)  # measure-time value kept

    def test_T_0082_AC1_counts_only_records_are_never_averaged_with_timed_ones(self):
        recs = [{"cell": "B3-D-E03", "variant": 2, "stats": bep_stats(60000), "timing_valid": True},
                {"cell": "B3-D-E03", "variant": 2, "stats": bep_stats(90000), "timing_valid": False},
                {"cell": "B3-D-E03", "variant": 3, "stats": bep_stats(61000),
                 "counts_only": "battery"}]
        cells, _d, _e = report.cells_of(recs)
        self.assertEqual(len(cells[("B3", "D", "E03", False)]), 1)
        self.assertEqual(len(cells[("B3", "D", "E03", True)]), 2)

    def test_T_0082_AC1_demanded_set_comes_from_the_record(self):
        recs = [{"cell": "B3-D-warmclean", "stats": bep_stats(1, pairs_executed=[["K", "//a:a"]])},
                {"cell": "B3-D-warmclean", "counts_only": "battery",
                 "stats": bep_stats(2, pairs_executed=[["K", "//b:b"]])}]
        self.assertEqual(report.demanded(recs, "B3", counts=False), {("K", "//a:a")})
        self.assertEqual(report.demanded(recs, "B3", counts=True), {("K", "//b:b")})
        self.assertIsNone(report.demanded(recs, "B1"))

    def test_T_0082_AC1_record_stores_its_directory_and_timing_validity(self):
        saved = rm.OUT_ROOT
        rm.OUT_ROOT = self.d
        try:
            run = rm.Run("r", repo=edits.REPO)
            run.counts_only = True
            st = {"dir": os.path.join(run.dir, "B1-D", "warm", "N", "r0-a2"), "exit": 0}
            run.record({"cell": "B1-D-N", "stats": run.lean(st)})
            with open(run.results_path) as f:
                rec = json.loads(f.readline())
            self.assertEqual(rec["stats"]["dir"], os.path.join("B1-D", "warm", "N", "r0-a2"))
            self.assertIs(rec["timing_valid"], False)
        finally:
            rm.OUT_ROOT = saved


class BundleTest(Tmp):
    def test_T_0082_AC1_keep_bundles_replaces_an_earlier_copy(self):
        """Issue 2: copying into an existing directory no longer raises FileExistsError."""
        app = os.path.join(self.d, "ob", "execroot", "_main", "bazel-out", "cfg", "bin", "app",
                           "mini_client")
        os.makedirs(os.path.join(app, "x.app"))
        with open(os.path.join(app, "x.app", "bin"), "w") as f:
            f.write("1")
        with open(os.path.join(app, "x.ipa"), "w") as f:
            f.write("ipa")
        dest = os.path.join(self.d, "bundles")
        os.makedirs(dest)
        first = rm.keep_bundles(os.path.join(self.d, "ob"), dest)
        with open(os.path.join(app, "x.app", "bin"), "w") as f:
            f.write("2")
        second = rm.keep_bundles(os.path.join(self.d, "ob"), dest)
        self.assertEqual(sorted(first), sorted(second))
        with open(os.path.join(dest, "cfg__x.app", "bin")) as f:
            self.assertEqual(f.read(), "2")


class FailedBuildTest(Tmp):
    def test_T_0082_AC1_a_failed_build_is_never_valid(self):
        """Issue 3: a crashed null build has 0 spawns but must fail, and the report drops it."""
        with self.assertRaises(rm.SeriesFailure):
            rm.require_ok({"exit": 37, "executed_spawns": 0, "dir": "x"}, "null build 0")
        with self.assertRaises(rm.SeriesFailure):
            rm.require_ok({"exit": 0, "exec_log_present": False, "dir": "x"}, "clean")
        self.assertTrue(rm.require_ok({"exit": 0, "exec_log_present": True}, "ok"))
        recs = [{"cell": "B1-D-N", "repeat": 0, "stats": bep_stats(3000, exit=37)},
                {"cell": "B1-D-N", "repeat": 1, "stats": bep_stats(3000)}]
        cells, discarded, _ = report.cells_of(recs)
        self.assertEqual(len(cells[("B1", "D", "N", False)]), 1)
        self.assertEqual(discarded[("B1", "D", "N (failed build)")], 1)

    def test_T_0082_AC1_empty_exec_log_in_a_keep_outputs_cell(self):
        """Issue 4: no KeyError on an empty exec log; the missing log is recorded."""
        d = os.path.join(self.d, "c")
        os.makedirs(d)
        open(os.path.join(d, "exec.json"), "w").close()

        class Smp:
            tree, rows, _t0 = [], [], 0.0

        peaks = {"by_class": {}, "tree_peak_footprint_t": 0, "tree_peak_footprint": 0,
                 "tree_peak_rss": 0, "samples": 0}
        out = rm.derive(d, peaks, Smp(), keep_outputs=True)
        self.assertEqual(out["executed_spawns"], 0)
        with open(os.path.join(d, "spawn_outputs.json")) as f:
            self.assertEqual(json.load(f), {})


class ExitCodeTest(Tmp):
    def test_T_0082_AC1_run_exits_non_zero_when_a_cell_fails(self):
        """Issue 5."""
        names = ("OUT_ROOT", "run_series", "cooldown", "power_state", "calibrate", "leftover_edits")
        saved = {n: getattr(rm, n) for n in names}
        saved_lock, saved_cap = rm.lockmod.PerfLock, rm.envmod.capture

        class Lock:
            def __init__(self, **kw):
                self.events, self.own_output_bases = [], []

            def __enter__(self):
                return self

            def __exit__(self, *a):
                return False

        def boom(*a, **k):
            raise rm.SeriesFailure("boom")

        try:
            rm.OUT_ROOT = self.d
            rm.run_series, rm.cooldown = boom, (lambda **k: 0)
            rm.power_state = lambda: {"ok": True}
            rm.calibrate, rm.leftover_edits = (lambda: {}), (lambda run: [])
            rm.lockmod.PerfLock, rm.envmod.capture = Lock, (lambda *a, **k: {})
            self.assertEqual(rm.run_cells("t", ["series:B1"]), 1)
        finally:
            for n, v in saved.items():
                setattr(rm, n, v)
            rm.lockmod.PerfLock, rm.envmod.capture = saved_lock, saved_cap


class LeftoverEditsTest(Tmp):
    def test_T_0082_AC1_leftover_edits_refuse_a_new_run(self):
        """Issue 6: another run's state file, or a modified corpus file without a pre-image."""
        saved = rm.OUT_ROOT
        rm.OUT_ROOT = self.d
        try:
            run = rm.Run("new", repo=edits.REPO)
            self.assertEqual(rm.leftover_edits(run, self.d, modified_fn=lambda p: []), [])
            other = os.path.join(self.d, "crashed")
            os.makedirs(other)
            with open(os.path.join(other, edits.STATE_NAME), "w") as f:
                f.write("{}")
            p = rm.leftover_edits(run, self.d, modified_fn=lambda paths: [])
            self.assertEqual(len(p), 1)
            self.assertIn("another run's edit state", p[0])
            os.remove(os.path.join(other, edits.STATE_NAME))
            rel = edits.EDITS["E03"].path
            p = rm.leftover_edits(run, self.d, modified_fn=lambda paths: [rel])
            self.assertEqual(len(p), 1)
            self.assertIn(rel, p[0])
            run.editor.pre[rel] = b"original"  # this run's own crash: the pre-image is known
            self.assertEqual(rm.leftover_edits(run, self.d, modified_fn=lambda paths: [rel]), [])
        finally:
            rm.OUT_ROOT = saved


class O4StrictTest(Tmp):
    def test_T_0082_AC4_o4_is_not_identical_when_file_sets_differ(self):
        """Issue 7."""
        same = {"cfg/bin/app/a.dill": "1"}
        self.assertTrue(oracles.o4(same, dict(same))["identical"])
        r = oracles.o4(same, dict(same, **{"cfg/bin/app/extra.dill": "2"}))
        self.assertFalse(r["identical"])
        self.assertEqual(r["only_in_2"], ["cfg/bin/app/extra.dill"])
        for n, extra in (("1", None), ("2", "Payload/x.app/new.bin")):
            os.makedirs(os.path.join(self.d, n))
            with zipfile.ZipFile(os.path.join(self.d, n, "cfg__app.ipa"), "w") as z:
                z.writestr("Payload/x.app/data.bin", b"same")
                if extra:
                    z.writestr(extra, b"x")
        b1 = [os.path.join(self.d, "1", "cfg__app.ipa")]
        b2 = [os.path.join(self.d, "2", "cfg__app.ipa")]
        self.assertFalse(oracles.o4(same, dict(same), b1, b2)["identical"])  # bundle entries differ
        self.assertFalse(oracles.o4(same, dict(same), b1, [])["identical"])  # bundle sets differ
        self.assertTrue(oracles.o4(same, dict(same), b1, b1)["identical"])

    def test_T_0082_AC4_o1_scrub_replaces_the_longer_root_first(self):
        """Nit: `/private/tmp/x` must not become `/private<a>`."""
        roots = [("<a>", "/tmp/mc-x"), ("<b>", "/private/tmp/mc-x")]
        self.assertEqual(oracles.scrub("/private/tmp/mc-x/k and /tmp/mc-x/k", roots), "<b>/k and <a>/k")


class ClassifyOrderTest(Tmp):
    def test_T_0082_AC1_classify_picks_variants_in_numeric_order(self):
        """Nit: v2 comes before v10."""
        cell = os.path.join(self.d, "B1-D", "warm", "E01")
        for v in ("v10", "v2", "warmup"):
            os.makedirs(os.path.join(cell, v))
        with open(os.path.join(cell, "v2", "exec.json"), "w") as f:
            f.write(json.dumps({"mnemonic": "K", "targetLabel": "//a:a", "inputs": [
                {"path": "a/x.dart", "digest": {"hash": "2"}}]}))
        with open(os.path.join(cell, "v10", "exec.json"), "w") as f:
            f.write("")
        os.makedirs(os.path.join(self.d, "B1-D", "warm", "clean"))
        with open(os.path.join(self.d, "B1-D", "warm", "clean", "exec.json"), "w") as f:
            f.write(json.dumps({"mnemonic": "K", "targetLabel": "//a:a", "inputs": [
                {"path": "a/x.dart", "digest": {"hash": "1"}}]}))
        out = report.classify_over(self.d, "B1", "E01", [["K", "//a:a"]], "a/x.dart")
        self.assertEqual(out["K //a:a"]["why"], "reads the edited file directly")


if __name__ == "__main__":
    unittest.main()

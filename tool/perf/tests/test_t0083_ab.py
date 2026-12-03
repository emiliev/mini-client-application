"""T-0083-AC5: the `ab` mode of the runner (ABBA, two checkouts, paired geometric mean, control rule).
Bazel and the clones are faked; nothing here runs Bazel or touches the checkout."""
import hashlib
import json
import math
import os
import shutil
import subprocess
import tempfile
import unittest

import helpers  # noqa: F401
import edits
import run_matrix as rm


def rec(cell, pair, side, wall, cpu=10.0, peak=100):
    return {"ab": {"cell": cell, "pair": pair, "side": side},
            "stats": {"exit": 0, "contaminated": False, "wall_precise_s": wall, "cpu_s": cpu,
                      "tree_peak_footprint": peak}}


class AbMathTest(unittest.TestCase):
    def test_T_0083_AC5_abba_order_alternates(self):
        self.assertEqual([rm.abba_order(i) for i in range(4)],
                         [("A", "B"), ("B", "A"), ("A", "B"), ("B", "A")])

    def test_T_0083_AC5_paired_geometric_mean(self):
        rs = [rec("B1-E03", 0, "A", 20.0), rec("B1-E03", 0, "B", 10.0),
              rec("B1-E03", 1, "B", 8.0), rec("B1-E03", 1, "A", 16.0),
              rec("B1-E11", 0, "A", 4.0), rec("B1-E11", 0, "B", 4.04),
              rec("B1-E11", 1, "B", 4.0), rec("B1-E11", 1, "A", 4.0)]
        s = rm.ab_summary(rs)
        w = s["cells"]["B1-E03"]["wall_precise_s"]
        self.assertEqual((w["geomean"], w["min"], w["max"], w["n"]), (0.5, 0.5, 0.5, 2))
        self.assertTrue(s["verdict"].startswith("conclusive"))
        self.assertAlmostEqual(rm.geomean([0.5, 2.0]), 1.0)
        self.assertAlmostEqual(rm.geomean([1.0, 4.0]), 2.0)

    def test_T_0083_AC5_control_moving_more_than_5_percent_is_inconclusive(self):
        rs = [rec("B1-E11", 0, "A", 4.0), rec("B1-E11", 0, "B", 4.4)]
        self.assertTrue(rm.ab_summary(rs)["verdict"].startswith("inconclusive (control"))
        self.assertTrue(rm.ab_summary([])["verdict"].startswith("inconclusive (no control"))

    def test_T_0083_AC5_contaminated_or_failed_repeats_never_pair(self):
        bad = rec("B1-E03", 0, "B", 1.0)
        bad["stats"]["contaminated"] = True
        failed = rec("B1-E03", 1, "B", 1.0)
        failed["stats"]["exit"] = 1
        rs = [rec("B1-E03", 0, "A", 20.0), bad, rec("B1-E03", 1, "A", 20.0), failed]
        self.assertNotIn("B1-E03", rm.ab_summary(rs)["cells"])


class AbRunTest(unittest.TestCase):
    """run_ab with clones, Bazel and builds faked."""

    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0083-ab-")
        self.saved = (rm.OUT_ROOT, rm.OB_PREFIX, rm.run_build, rm.Bazel, rm.cooldown)
        rm.OUT_ROOT = os.path.join(self.root, "out")
        rm.OB_PREFIX = os.path.join(self.root, "ob-")
        rm.cooldown = lambda *a, **k: 0
        self.calls = []

        class B:
            def __init__(s, ob, repo, batch=False, startup=(), env=None):
                s.output_base, s.repo = ob, repo

            def shutdown(s):
                pass

            def server_pid(s):
                return None

        def fake_build(bz, build, arm, d, perf_lock=None, explain=False, disk_cache=None,
                       classes=None, keep_outputs=False, poll=1.0, bare=False):
            side = "A" if "-abA" in bz.repo else "B"
            shas = {}
            for rel in edits.all_paths():
                with open(os.path.join(bz.repo, rel), "rb") as f:
                    shas[rel] = hashlib.sha256(f.read()).hexdigest()
            self.calls.append((side, build, os.path.relpath(d, rm.OUT_ROOT), shas))
            null = "warm-null" in d
            return {"exit": 0, "dir": d, "exec_log_present": True, "contaminated": False,
                    "executed_spawns": 0 if null else 3, "wall_precise_s": 5.0 if side == "A" else 4.0,
                    "cpu_s": 1.0, "tree_peak_footprint": 1}

        rm.run_build = fake_build
        rm.Bazel = B

    def tearDown(self):
        rm.OUT_ROOT, rm.OB_PREFIX, rm.run_build, rm.Bazel, rm.cooldown = self.saved
        shutil.rmtree(self.root, ignore_errors=True)

    def fake_clone(self, repo, ref, dest):
        for rel in edits.all_paths():
            os.makedirs(os.path.join(dest, os.path.dirname(rel)), exist_ok=True)
            data = subprocess.run(["git", "show", "HEAD:" + rel], cwd=edits.REPO,
                                  capture_output=True, check=True).stdout
            with open(os.path.join(dest, rel), "wb") as f:
                f.write(data)
        return ref

    def test_T_0083_AC5_ab_interleaves_abba_on_two_checkouts_with_fresh_variants(self):
        run = rm.Run("ab", repo=edits.REPO)
        s = rm.run_ab(run, object(), "base", builds=["B1"], edit_ids=["E03"], pairs=4, clean_pairs=2,
                      branch_ref="head", clone_fn=self.fake_clone)
        e03 = [(side, d, shas) for side, b, d, shas in self.calls if "/E03/v" in d]
        self.assertEqual([side for side, _d, _s in e03], ["A", "B", "B", "A", "A", "B", "B", "A"])
        path = edits.EDITS["E03"].path
        for side in "AB":
            vs = [shas[path] for sd, _d, shas in e03 if sd == side]
            self.assertEqual(len(set(vs)), 4, "a variant repeated on side " + side)
        clean = [side for side, b, d, _s in self.calls if "/C/p" in d]
        self.assertEqual(clean, ["A", "B", "B", "A"])
        # The control cell runs on B1 too, and the summary pairs it.
        self.assertIn("B1-E11", s["cells"])
        self.assertAlmostEqual(s["cells"]["B1-E03"]["wall_precise_s"]["geomean"], 0.8)
        self.assertTrue(s["verdict"].startswith("inconclusive (control"))  # the fake moves it 20 %
        with open(run.results_path) as f:
            recs = [json.loads(ln) for ln in f]
        self.assertTrue(any(r.get("cell") == "AB-summary" for r in recs))
        self.assertFalse(os.path.exists(rm.OB_PREFIX + "ab-abA"))  # clones removed


if __name__ == "__main__":
    unittest.main()

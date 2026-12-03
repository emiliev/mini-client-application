"""T-0083-AC4: `--shared-machine` lets counts-only runs proceed while other crew build, and never lets
a timing out. Bazel and the series are faked."""
import json
import os
import shutil
import tempfile
import unittest

import helpers  # noqa: F401
import run_matrix as rm


class SharedMachineTest(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0083-shared-")
        names = ("OUT_ROOT", "run_series", "cooldown", "power_state", "calibrate", "leftover_edits")
        self.saved = {n: getattr(rm, n) for n in names}
        self.saved_lock, self.saved_cap = rm.lockmod.PerfLock, rm.envmod.capture
        self.events = []
        test = self

        class Lock:
            def __init__(self, **kw):
                test.events.append("perf-lock")
                self.events, self.own_output_bases = [], []

            def __enter__(self):
                return self

            def __exit__(self, *a):
                return False

        def series(run, b, arm, lk, *a, **k):
            test.events.append("series:%s:%s" % (b, type(lk).__name__))
            run.record({"cell": "%s-D-E01" % b, "repeat": 0, "stats": {"exit": 0, "wall_s": 1.0}})

        rm.OUT_ROOT = self.d
        rm.run_series = series
        rm.cooldown = lambda **k: self.events.append("cooldown") or 0
        rm.power_state = lambda: {"ok": True}
        rm.calibrate = lambda: {}
        rm.leftover_edits = lambda run: []
        rm.lockmod.PerfLock = Lock
        rm.envmod.capture = lambda *a, **k: {}

    def tearDown(self):
        for n, v in self.saved.items():
            setattr(rm, n, v)
        rm.lockmod.PerfLock, rm.envmod.capture = self.saved_lock, self.saved_cap
        shutil.rmtree(self.d, ignore_errors=True)

    def records(self, run_id):
        with open(os.path.join(self.d, run_id, "results.jsonl")) as f:
            return [json.loads(ln) for ln in f if ln.strip()]

    def test_T_0083_AC4_shared_machine_requires_counts_only(self):
        with self.assertRaises(ValueError):
            rm.run_cells("t", ["series:B1"], shared_machine=True)

    def test_T_0083_AC4_shared_machine_skips_the_load_wait_and_the_exclusive_lock(self):
        self.assertEqual(rm.run_cells("s", ["series:B1"], counts_only=True, shared_machine=True), 0)
        self.assertEqual(self.events, ["series:B1:SmokeLock"])  # no cool-down, no PerfLock
        recs = [r for r in self.records("s") if r.get("cell") == "B1-D-E01"]
        self.assertEqual(len(recs), 1)
        self.assertIs(recs[0]["timing_valid"], False)
        self.assertIn("shared machine", recs[0]["shared_machine"])

    def test_T_0083_AC4_timed_runs_keep_the_gate(self):
        self.assertEqual(rm.run_cells("g", ["series:B1"]), 0)
        self.assertEqual(self.events, ["cooldown", "perf-lock", "series:B1:Lock"])
        recs = [r for r in self.records("g") if r.get("cell") == "B1-D-E01"]
        self.assertIs(recs[0]["timing_valid"], True)
        self.assertNotIn("shared_machine", recs[0])

    def test_T_0083_AC4_shared_machine_records_are_never_timed_in_the_report(self):
        import report
        recs = [{"cell": "B1-D-E01", "variant": 2, "timing_valid": False,
                 "shared_machine": "counts only", "stats": {"exit": 0, "wall_s": 9.0}}]
        cells, _d, _e = report.cells_of(recs)
        self.assertEqual(list(cells), [("B1", "D", "E01", True)])


if __name__ == "__main__":
    unittest.main()

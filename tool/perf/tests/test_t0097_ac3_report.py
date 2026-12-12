"""T-0097-AC3: the counts report (analyzer_report.py) on synthetic records."""
import csv
import gzip
import json
import os
import shutil
import tempfile
import unittest

import helpers  # noqa: F401
import analyzer_report as ar


class ReportTest(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0097-rep-")
        cell = os.path.join(self.d, "B4-D", "warm", "clean")
        os.makedirs(cell)
        with gzip.open(os.path.join(cell, "samples.csv.gz"), "wt", newline="") as f:
            w = csv.writer(f)
            w.writerow(["t", "pid", "ppid", "class", "footprint", "rss", "cpu_s"])
            for t, pids in ((0.0, [1, 2, 3]), (0.25, [1, 2, 3, 4, 5])):
                for p in pids:
                    w.writerow([t, p, 0, "analyzer" if p > 1 else "bazel-server", 10, 10, 0.1])
        recs = [
            {"cell": "B4-D-warmclean", "timing_valid": False, "stats": {
                "exit": 0, "executed_spawns": 10, "tree_peak_footprint": 2 << 30, "dir": "B4-D/warm/clean",
                "exec_by_mnemonic": {"DartAnalyze": {"executed": 6, "cache_hit": 0}},
                "pairs_executed": [["DartAnalyze", "//a:a"], ["DartKernel", "//a:a"]],
                "critical_path": {"total_ms": 5000, "components": [["action 'x'", 4000.0]]},
                "class_peak_footprint": {"analyzer": 1 << 30}}},
            {"cell": "B4-D-E01", "timing_valid": False, "stats": {
                "exit": 0, "executed_spawns": 3, "exec_by_mnemonic": {"DartAnalyze": {"executed": 2}},
                "pairs_executed": [["DartAnalyze", "//b:b"], ["DartAnalyze", "//a:a"]]}},
            {"cell": "B4-D-resident-after-clean", "resident": {
                "total_footprint": 3 << 30, "processes": 3,
                "by_class": {"analyzer": {"n": 2, "max": 1 << 30, "sum": 2 << 30}}}},
            {"cell": "SF-warm", "repeat": 0, "timing_valid": False, "stats": {
                "exit": 1, "executed_spawns": None, "tree_peak_footprint": 1 << 30,
                "issues": {"by_severity": {"error": 1, "warning": 2, "info": 3}}}},
        ]
        with open(os.path.join(self.d, "results.jsonl"), "w") as f:
            for r in recs:
                f.write(json.dumps(r) + "\n")

    def tearDown(self):
        shutil.rmtree(self.d)

    def test_T_0097_AC3_worker_pools_come_from_the_samples(self):
        got = ar.pool_sizes(os.path.join(self.d, "B4-D", "warm", "clean", "samples.csv.gz"))
        self.assertEqual(got, {"bazel-server": 1, "analyzer": 4})

    def test_T_0097_AC3_the_report_has_counts_targets_pools_and_residents(self):
        md = ar.render(self.d)
        self.assertIn("| B4-D-warmclean | 0 | 10 | 6 | - | - | - | - | 2.00 | - |", md)
        self.assertIn("| SF-warm | 1 | - | - | - | - | - | - | 1.00 | 1/2/3 |", md)
        self.assertIn("**B4-D-E01**: 2: `//a:a`, `//b:b`", md)
        self.assertIn("analyzer 4", md)
        self.assertIn("**B4-D-resident-after-clean**: 3.00 GiB in 3 processes: analyzer 2 x", md)
        self.assertIn("not reported", md)


class SourceModeTest(unittest.TestCase):
    def test_T_0097_AC3_source_mode_actions_are_counted_from_the_exec_log(self):
        d = tempfile.mkdtemp(prefix="mc-t0097-sm-")
        try:
            def sp(label, n_ext, wall):
                ins = [{"path": "external/pub_deps__flutter/lib/f%d.dart" % i} for i in range(n_ext)]
                ins += [{"path": "external/x/dart-sdk/lib/core/c.dart"}] * 200 + [{"path": "a/lib/a.dart"}]
                return {"mnemonic": "DartAnalyze", "targetLabel": label, "inputs": ins,
                        "metrics": {"executionWallTime": "%ss" % wall}}
            p = os.path.join(d, "exec.json.gz")
            with gzip.open(p, "wt") as f:
                for o in (sp("//a:t", 500, 9.0), sp("//a:a", 3, 1.0), {"mnemonic": "DartKernel", "inputs": []}):
                    f.write(json.dumps(o, indent=2))
            got = ar.source_mode(p)
            self.assertEqual(got[:4], (1, 2, 10.0, 0.9))
            self.assertEqual(got[4], [("//a:t", 500)])
        finally:
            shutil.rmtree(d)


if __name__ == "__main__":
    unittest.main()

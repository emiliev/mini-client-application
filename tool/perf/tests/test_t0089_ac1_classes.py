"""T-0089-AC1 (item 6): the class-table check. Synthetic cell directories; nothing runs."""
import csv
import gzip
import json
import os
import shutil
import tempfile
import unittest

import helpers  # noqa: F401
import classes_check
import sampler


def cell(root, name, rows, top):
    d = os.path.join(root, name)
    os.makedirs(d)
    with open(os.path.join(d, "stats.json"), "w") as f:
        json.dump({"build": "B1", "top_processes": top}, f)
    with gzip.open(os.path.join(d, "samples.csv.gz"), "wt", newline="") as f:
        w = csv.writer(f)
        w.writerow(["t", "pid", "ppid", "class", "footprint", "rss", "cpu_s"])
        w.writerows(rows)
    return d


class ClassesCheckTest(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0089-classes-")

    def tearDown(self):
        shutil.rmtree(self.root, ignore_errors=True)

    def test_T_0089_AC1_other_share_at_the_peak_is_measured_and_gated(self):
        # t=1 is the peak (1000); the unknown process (pid 3) holds 100 of it: 10 % in `other`.
        cell(self.root, "a", [(0, 1, 0, "bazel-server", 500, 0, 0), (1, 1, 0, "bazel-server", 600, 0, 0),
                              (1, 2, 1, "other", 300, 0, 0), (1, 3, 1, "other", 100, 0, 0)],
             [{"pid": 2, "argv": "/x/dartaotruntime /x/DartModuleCompilerKernel.snapshot"},
              {"pid": 3, "argv": "/x/brand_new_tool --flag"}])
        classes = [["bazel-server", ["A-server.jar"]], ["dart_other", ["dartaotruntime"]],
                   ["codegen", ["freezed"]]]
        r = classes_check.check(self.root, classes, limit=0.05)
        self.assertEqual(r["worst"]["share"], 0.1)
        self.assertEqual(r["worst"]["other"][0]["argv"], "/x/brand_new_tool --flag")
        self.assertEqual(len(r["over_limit"]), 1)
        self.assertEqual(r["unused_classes"], ["codegen"])  # a dead pattern is reported
        r = classes_check.check(self.root, classes, limit=0.2)
        self.assertEqual(r["over_limit"], [])

    def test_T_0089_AC1_the_committed_table_parses_and_classifies_the_old_rules_processes(self):
        classes = sampler.load_classes(os.path.join(classes_check.HERE, "classes_v2.json"))
        self.assertEqual(sampler.classify("java -jar A-server.jar", classes), "bazel-server")
        self.assertEqual(sampler.classify("/x/dartaotruntime kernel_worker.snapshot", classes),
                         "kernel_worker")


if __name__ == "__main__":
    unittest.main()

"""T-0097-AC1: the stock analyzer is measured beside B4 the same way: one measurement function, the
same sampler and class table, the same record shape. The analyzer and Bazel are faked (a Python
child that allocates memory and prints analyzer output); nothing here runs Bazel or the SDK."""
import json
import os
import shutil
import sys
import tempfile
import unittest

import helpers  # noqa: F401
import edits
import run_matrix as rm
import sampler

FAKE_ANALYZER = r"""
import sys, time
buf = bytearray(96 << 20)
for i in range(0, len(buf), 4096):
    buf[i] = 1
print("Analyzing src...")
print("  error • The function 'x' isn't defined • a/lib/a.dart:1:1 • undefined_function")
print("   info • Missing return type • a/lib/a.dart:2:1 • always_declare_return_types")
print("2 issues found.")
time.sleep(1.2)
sys.exit(1)
"""

COMMON = ("argv", "exit", "wall_s", "cpu_s", "cpu_client_s", "cpu_server_s", "contaminated",
          "contamination", "tree_commit", "tree_moved", "tree_peak_footprint", "tree_peak_rss",
          "class_peak_footprint", "class_sum_peak_footprint", "at_peak_by_class", "top_processes",
          "samples", "dir", "build", "arm", "wall_precise_s")


class Ok:
    def __enter__(self):
        self.saved = rm.power_state
        rm.power_state = lambda: {"source": "ac", "low_power": False, "ok": True}

    def __exit__(self, *a):
        rm.power_state = self.saved


class MeasureSameWayTest(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0097-ac1-")
        self.script = os.path.join(self.root, "fake_analyzer.py")
        with open(self.script, "w") as f:
            f.write(FAKE_ANALYZER)
        self.saved = dict(rm.STOCK)
        # "language-server" on the argv, as the real analysis server's has: classified stock_analyzer.
        rm.STOCK["SF"] = [sys.executable, "-I", self.script, "language-server"]
        self.classes = sampler.load_classes(os.path.join(rm.HERE, "classes_v2.json"))

    def tearDown(self):
        rm.STOCK.clear()
        rm.STOCK.update(self.saved)
        shutil.rmtree(self.root, ignore_errors=True)

    def bazel_record(self):
        script = self.script

        class FakeBazel:
            output_base, repo, env = rm.OB_PREFIX + "none", self.root, None

            def argv(s, command, args):
                return [sys.executable, "-I", script, "analyzer_summary.aot"]

            def server_pid(s):
                return None

        return rm.run_build(FakeBazel(), "B4", "D", os.path.join(self.root, "b4"), None, poll=0.2,
                            bare=True, classes=self.classes)

    def test_T_0097_AC1_stock_and_b4_records_have_the_same_shape_and_meaning(self):
        with Ok():
            st = rm.run_stock(self.root, "SF", os.path.join(self.root, "sf"), None, classes=self.classes,
                              poll=0.2)
            bz = self.bazel_record()
        for k in COMMON:
            self.assertIn(k, st, k)
            self.assertIn(k, bz, k)
            if st[k] is not None and bz[k] is not None:
                self.assertEqual(type(st[k]), type(bz[k]), k)
        run = rm.Run.__new__(rm.Run)
        run.dir = self.root
        self.assertEqual(set(run.lean(st)), set(run.lean(bz)))
        # Same sampler on both: the ~96 MiB the child holds is the tree's peak in each.
        for rec in (st, bz):
            self.assertGreater(rec["tree_peak_footprint"], 80 << 20)
            self.assertGreater(rec["wall_s"], 1.0)
            self.assertGreater(rec["cpu_s"], 0.0)
        self.assertGreater(st["class_peak_footprint"].get("stock_analyzer", 0), 80 << 20)
        self.assertGreater(bz["class_peak_footprint"].get("analyzer", 0), 80 << 20)

    def test_T_0097_AC1_the_stock_record_keeps_the_exit_code_and_counts_the_issues(self):
        with Ok():
            st = rm.run_stock(self.root, "SF", os.path.join(self.root, "sf"), None, classes=self.classes,
                              poll=0.2)
        self.assertEqual(st["exit"], 1)  # recorded, never required
        self.assertEqual(st["build"], "SF")
        self.assertEqual(st["issues"]["by_severity"], {"error": 1, "warning": 0, "info": 1})
        self.assertEqual(st["issues"]["by_code"]["undefined_function"], 1)
        with open(os.path.join(st["dir"], "stats.json")) as f:
            self.assertEqual(json.load(f)["issues"]["total"], 2)
        self.assertTrue(os.path.exists(os.path.join(st["dir"], "samples.csv.gz")))


class StockPiecesTest(unittest.TestCase):
    def test_T_0097_AC1_issue_lines_of_both_stock_commands_are_counted(self):
        text = ("  error • m • a.dart:1:1 • undefined_function\n"
                "warning - b.dart:2:3 - m - unused_import\n   info - c.dart:1:1 - x - y_z\nnoise\n")
        got = rm.stock_issues(text)
        self.assertEqual(got["by_severity"], {"error": 1, "warning": 1, "info": 1})
        self.assertEqual(got["total"], 3)

    def test_T_0097_AC1_dart_analyze_gets_the_runs_own_cache(self):
        self.assertEqual(rm.stock_argv("SD", "/tmp/c")[-1], "--cache=/tmp/c")
        self.assertNotIn("--cache=/tmp/c", rm.stock_argv("SF", "/tmp/c"))
        with self.assertRaises(rm.SeriesFailure):
            rm.stock_argv("SX")

    def test_T_0097_AC1_the_class_table_names_the_stock_processes(self):
        cl = sampler.load_classes(os.path.join(rm.HERE, "classes_v2.json"))
        sdk = "/Users/u/fvm/versions/3.47.7/bin/cache/dart-sdk/bin/"
        self.assertEqual(sampler.classify(sdk + "dart language-server --dart-sdk x", cl), "stock_analyzer")
        self.assertEqual(sampler.classify(sdk + "dartaotruntime " + sdk +
                                          "snapshots/analysis_server_aot.dart.snapshot --client-id=dart-analyze",
                                          cl), "stock_analyzer")
        self.assertEqual(sampler.classify(sdk + "dart analyze --cache=/tmp/c", cl), "stock_driver")
        self.assertEqual(sampler.classify("fvm flutter analyze --no-pub", cl), "stock_driver")
        self.assertEqual(sampler.classify(sdk + "dartvm --packages=p /f/bin/cache/flutter_tools.snapshot "
                                          "analyze --no-pub", cl), "stock_driver")
        # Bazel's own processes keep their classes.
        self.assertEqual(sampler.classify("x/dartaotruntime bazel-out/a/analyzer_summary.aot --persistent_worker",
                                          cl), "analyzer")
        self.assertEqual(sampler.classify("x/host-tools/flutter_tester --x", cl), "flutter_tester")

    def test_T_0097_AC1_resident_snapshot_names_workers_by_tool(self):
        procs = [("bazel-server", 900, "java -jar A-server.jar"),
                 ("analyzer", 300, "dartaotruntime bazel-out/x/analyzer_summary.aot --persistent_worker"),
                 ("analyzer", 500, "dartaotruntime bazel-out/x/analyzer_summary.aot --persistent_worker"),
                 ("kernel_link", 100, "dartaotruntime bazel-out/x/kernel_link.aot --persistent_worker")]
        r = rm.summarize_resident(procs)
        self.assertEqual(r["total_footprint"], 1800)
        self.assertEqual(r["by_class"]["analyzer"], {"n": 2, "sum": 800, "max": 500})
        self.assertEqual(r["workers"][0], {"class": "analyzer", "footprint": 500, "tool": "analyzer_summary.aot"})
        self.assertEqual(len(r["workers"]), 3)

    def test_T_0097_AC1_bazel_links_are_listed_and_dropped(self):
        d = tempfile.mkdtemp(prefix="mc-t0097-links-")
        try:
            os.symlink(d, os.path.join(d, "bazel-out"))
            os.symlink("/nonexistent/x", os.path.join(d, "bazel-bin"))
            os.mkdir(os.path.join(d, "bazel-notalink"))
            got = rm.bazel_links(d)
            self.assertEqual([(x["name"], x["live"]) for x in got], [("bazel-bin", False), ("bazel-out", True)])
            rm.drop_bazel_links(d)
            self.assertEqual(rm.bazel_links(d), [])
            self.assertTrue(os.path.isdir(os.path.join(d, "bazel-notalink")))
        finally:
            shutil.rmtree(d)


class StockCellsTest(unittest.TestCase):
    """run_stock_cell / run_stock_series with the measurement faked: labels, caches, links, edits."""

    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0097-cells-")
        self.saved = (rm.OUT_ROOT, rm.OB_PREFIX, rm.run_stock, rm.setup_stock, rm.cooldown, rm.make_links)
        rm.OUT_ROOT = os.path.join(self.root, "out")
        rm.OB_PREFIX = "/tmp/mc-perf-T-0082-t0097test-%d-" % os.getpid()
        self.tree = os.path.join(self.root, "tree")
        for rel in edits.all_paths():
            os.makedirs(os.path.join(self.tree, os.path.dirname(rel)), exist_ok=True)
            shutil.copy(os.path.join(rm.REPO, rel), os.path.join(self.tree, rel))
        with open(os.path.join(self.tree, "analysis_options.yaml"), "w") as f:  # as before T-0097's exclude
            f.write("include: package:mc_analysis/analysis_options.yaml\n\nanalyzer:\n  exclude:\n"
                    '    - "**/test/fixtures/**"\n')
        os.symlink(self.root, os.path.join(self.tree, "bazel-out"))
        self.calls, self.setups, self.options = [], [], []

        def fake_stock(repo, kind, d, perf_lock=None, cache_dir=None, classes=None, poll=1.0, env=None):
            d = rm.fresh_dir(d)
            body = {}
            for eid in rm.STOCK_EDITS:
                with open(os.path.join(repo, edits.EDITS[eid].path), "rb") as f:
                    body[eid] = edits.sha(f.read())
            with open(os.path.join(repo, "analysis_options.yaml")) as f:
                self.options.append('"bazel-*/**"' in f.read())
            self.calls.append((kind, os.path.relpath(d, rm.OUT_ROOT), cache_dir,
                               cache_dir is not None and os.path.exists(cache_dir), body,
                               [x["name"] for x in rm.bazel_links(repo)]))
            if cache_dir:
                os.makedirs(cache_dir, exist_ok=True)  # what the analyzer does with it
            return {"exit": 1, "dir": d, "build": kind, "arm": "-", "contaminated": False,
                    "wall_s": 1.0, "tree_peak_footprint": 5, "issues": {"total": 2}}

        rm.run_stock = fake_stock
        rm.setup_stock = lambda repo, log_dir: self.setups.append(repo) or [{"dir": ".", "exit": 0}]
        rm.cooldown = lambda *a, **k: 0

    def tearDown(self):
        (rm.OUT_ROOT, rm.OB_PREFIX, rm.run_stock, rm.setup_stock, rm.cooldown, rm.make_links) = self.saved
        shutil.rmtree(self.root, ignore_errors=True)

    def digest(self, eid):
        with open(os.path.join(self.tree, edits.EDITS[eid].path), "rb") as f:
            return edits.sha(f.read())

    def run_(self):
        run = rm.Run("t0097", repo=self.tree)
        run.tree = {"ref": "HEAD", "commit": "c", "root": self.tree}
        run.editor = edits.Editor(self.tree, os.path.join(run.dir, edits.STATE_NAME), regen=False)
        run.counts_only = run.shared_machine = True
        return run

    def records(self, run):
        with open(run.results_path) as f:
            return [json.loads(ln) for ln in f if ln.strip()]

    def test_T_0097_AC1_clean_gives_each_repeat_a_fresh_cache_and_removes_it(self):
        run = self.run_()
        rm.run_stock_cell(run, "SD", "clean", None, 3)
        self.assertEqual(len(self.calls), 3)
        caches = [c[2] for c in self.calls]
        self.assertEqual(len(set(caches)), 3)
        self.assertTrue(all(c[3] is False for c in self.calls))  # empty: nothing cached
        self.assertFalse(any(os.path.exists(c) for c in caches))
        self.assertTrue(all(c[5] == [] for c in self.calls))  # links dropped before measuring
        cells = [r["cell"] for r in self.records(run)]
        self.assertEqual(cells, ["stock-setup", "SD-clean", "SD-clean", "SD-clean"])
        with self.assertRaises(rm.SeriesFailure):
            rm.run_stock_cell(run, "SF", "clean", None, 1)
        self.assertEqual(len(self.setups), 1)  # pub get once per run

    def test_T_0097_AC1_warm_reuses_one_cache_after_an_unmeasured_warm_up(self):
        run = self.run_()
        rm.run_stock_cell(run, "SD", "warm", None, 2)
        self.assertEqual(len({c[2] for c in self.calls}), 1)
        self.assertEqual([c[3] for c in self.calls], [False, True, True])
        self.assertEqual([r["cell"] for r in self.records(run)][1:], ["SD-warm-warmup", "SD-warm", "SD-warm"])
        self.assertTrue(all(r["stats"]["issues"]["total"] == 2 for r in self.records(run)[1:]))

    def test_T_0097_AC1_links_cells_measure_with_live_links_and_remove_them(self):
        run = self.run_()
        made = []

        class Lbz:
            output_base = rm.OB_PREFIX + "links"

            def shutdown(s):
                made.append("shutdown")

        def fake_links(run_, lock):
            os.symlink(self.root, os.path.join(self.tree, "bazel-bin"))
            made.append("built")
            return Lbz()
        rm.make_links = fake_links
        with open(os.path.join(self.tree, "analysis_options.yaml"), "rb") as f:
            options0 = f.read()
        rm.run_stock_cell(run, "SF", "warm", None, 1, links="links+excluded")
        self.assertEqual([c[5] for c in self.calls], [["bazel-bin", "bazel-out"]] * 4)
        self.assertEqual(made, ["built", "shutdown"])  # one lint build for both variants
        self.assertEqual(rm.bazel_links(self.tree), [])
        self.assertEqual([r["cell"] for r in self.records(run)][1:],
                         ["SF-warm-links-warmup", "SF-warm-links",
                          "SF-warm-links-excluded-warmup", "SF-warm-links-excluded"])
        self.assertEqual(self.options, [False, False, True, True])  # the exclude only in the second
        with open(os.path.join(self.tree, "analysis_options.yaml"), "rb") as f:
            self.assertEqual(f.read(), options0)  # reverted byte for byte
        with self.assertRaises(rm.SeriesFailure):
            rm.run_stock_cell(run, "SF", "warm", None, 1, links="nope")

    def test_T_0097_AC1_arm_w_lifts_the_analyzer_worker_caps(self):
        flags = rm.ARMS["W"][1]
        self.assertIn("--worker_max_instances=DartAnalyze=14", flags)
        self.assertIn("--worker_max_instances=DartAnalyzerSummary=14", flags)
        self.assertEqual(rm.ARMS["A"][1], ["--output_groups=dart_analyze,dart_format"])
        b = {"lo": [["DartAnalyze", "//a:a"], ["DartKernel", "//a:a"]],
             "hi": [["DartKernelLink", "//a:t"], ["DartImportCheck", "//a:a"], ["TestRunner", "//a:t"]]}
        self.assertEqual(edits.analyze_only(b), {"lo": [["DartAnalyze", "//a:a"]],
                                                 "hi": [["DartImportCheck", "//a:a"]]})

    def test_T_0097_AC1_the_stock_series_measures_every_edit_and_reverts(self):
        run = self.run_()
        before = {e: self.digest(e)
                  for e in rm.STOCK_EDITS}
        rm.run_stock_series(run, "SD", None, repeats=2, n_null=2)
        cells = [r["cell"] for r in self.records(run)]
        self.assertEqual(cells[:4], ["stock-setup", "SD-series-warmup", "SD-N", "SD-N"])
        for e in rm.STOCK_EDITS:
            self.assertEqual(cells.count("SD-%s" % e), 2, e)
        # Each measured variant is new content for its file, never a repeat of an earlier one.
        seen = {}
        for _k, d, _c, _w, body, _l in self.calls:
            if "/v" in d:
                eid = d.split("/")[-2]
                self.assertNotIn(body[eid], seen.setdefault(eid, set()))
                seen[eid].add(body[eid])
        after = {e: self.digest(e)
                 for e in rm.STOCK_EDITS}
        self.assertEqual(before, after)
        self.assertEqual(len({c[2] for c in self.calls}), 1)  # one warm cache for the series
        self.assertFalse(os.path.exists(self.calls[0][2]))


class EditsTest(unittest.TestCase):
    def test_T_0097_AC1_the_test_edit_and_the_lint_edit_render(self):
        for eid, needle in (("E30", "  assert('mc-perf E30 v3'.isNotEmpty);\n"),
                            ("E31", "    assert(('mc-perf E31 v3').isNotEmpty);\n")):
            e = edits.EDITS[eid]
            with open(os.path.join(rm.REPO, e.path), "rb") as f:
                pre = f.read()
            self.assertIn(needle, e.render(pre, 3).decode())
        self.assertEqual(edits.expected_exit(edits.EDITS["E31"], "B4"), 1)
        self.assertEqual(edits.expected_exit(edits.EDITS["E30"], "B4"), 0)
        self.assertEqual(rm.SERIES_EDITS["B4"][-1], "E31")  # it fails the build: last in the series
        self.assertIn("B4", edits.EDITS["E30"].builds)

    def test_T_0097_AC1_require_ok_takes_the_expected_exit_code(self):
        rec = {"exit": 1, "exec_log_present": True}
        with self.assertRaises(rm.SeriesFailure):
            rm.require_ok(rec, "x")
        self.assertTrue(rm.require_ok(rec, "x", expect_exit=1))
        with self.assertRaises(rm.SeriesFailure):
            rm.require_ok({"exit": 0}, "x", expect_exit=1)


if __name__ == "__main__":
    unittest.main()

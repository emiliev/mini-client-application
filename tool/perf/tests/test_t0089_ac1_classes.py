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


class NewRulesTest(unittest.TestCase):
    """Step 0: the new pins' processes and mnemonics, the old pins' still classified as before."""

    def test_T_0089_AC1_table_names_the_new_rules_workers_and_keeps_the_old(self):
        classes = sampler.load_classes(os.path.join(classes_check.HERE, "classes_v2.json"))
        sdk = "external/x/dart-sdk/bin/dartaotruntime "
        cases = {
            sdk + "bazel-out/e/bin/external/f/module_compiler.aot --persistent_worker": "module_compiler",
            sdk + "dart-sdk/bin/snapshots/gen_kernel_aot.dart.snapshot --aot --tfa": "tool_build",
            "/tmp/rules_dart_jit-e/vm/bin/dart --snapshot-kind=app-jit": "tool_build",
            sdk + "bazel-out/e/bin/external/d/format_runner.dill --persistent_worker": "format_worker",
            sdk + "bazel-out/e/bin/external/d/kernel_link/kernel_link.aot --persistent_worker": "kernel_link",
            sdk + "bazel-out/e/bin/external/f/assets_tool.aot assets @x.params": "assets_tool",
            "dart-sdk/bin/dartvm /var/T/flutter_assets_toolX/const_finder.dart.snapshot": "assets_tool",
            "/x/embedded_tools/jdk/lib/jspawnhelper 25.0.2+10-LTS 92:93:95": "bazel-server",
            sdk + "dart-sdk/bin/snapshots/kernel_worker_aot.dart.snapshot --persistent_worker": "kernel_worker",
            "/o/bin/app/mini_client/catalogue_test.runfiles/_main/app/mini_client/catalogue_test": "test_launcher",
            sdk + "something_else.snapshot": "dart_other",
        }
        for argv, want in cases.items():
            self.assertEqual(sampler.classify(argv, classes), want, argv)

    def test_T_0089_AC1_reclassify_all_refines_and_never_moves_a_process_to_other(self):
        root = tempfile.mkdtemp(prefix="mc-t0089-rc-")
        try:
            cell(root, "a", [(0, 1, 0, "bazel-server", 600, 0, 0), (0, 2, 1, "dart_other", 400, 0, 0)],
                 [{"pid": 1, "argv": "java bazel(src) --cut-before-the-jar"},
                  {"pid": 2, "argv": "dartaotruntime module_compiler.aot --persistent_worker"}])
            classes = [["bazel-server", ["A-server.jar"]], ["module_compiler", ["module_compiler"]],
                       ["dart_other", ["dartaotruntime"]]]
            split = classes_check.peak_split(os.path.join(root, "a"), classes, reclassify_all=True)["split"]
            self.assertEqual(split, {"bazel-server": 600, "module_compiler": 400})
        finally:
            shutil.rmtree(root, ignore_errors=True)

    def test_T_0089_AC1_a_term_naming_an_absent_target_is_empty_not_a_crash(self):
        import run_matrix as rm
        self.assertTrue(rm.no_such_target(
            "ERROR: no such target '//feature/trivia/trivia_quiz:test/feature/x.feature': target "
            "'test/feature/x.feature' not declared in package"))
        self.assertFalse(rm.no_such_target("ERROR: Skipping '//...': error loading package"))
        self.assertFalse(rm.no_such_target(None))

    def test_T_0089_AC1_bounds_v4_corrections_for_the_new_pins(self):
        import edits
        self.assertEqual(edits.BOUNDS_VERSION, 4)
        self.assertIn("FlutterAssets", edits.GROUPS["DEVPKG"])
        e02 = edits.EDITS["E02"].expected["test"]
        self.assertNotIn(("K", edits.d1(edits.F)), e02["lo"])  # unused-inputs cut-off: hi
        self.assertIn(("K", edits.d1(edits.F)), e02["hi"])
        e11 = edits.EDITS["E11"].expected["test"]
        self.assertNotIn(("TR", edits.tests_of("//utility/mc_fixtures_media:assets/characters/023.png")),
                         e11["lo"])
        e13 = edits.EDITS["E13"].expected["test"]["hi"]
        self.assertIn(("TR", edits.tests_of(edits.fsrc("test/feature/trivia_quiz_timer.feature"))), e13)

    def test_T_0089_AC1_asset_group_covers_both_rule_generations_and_pins_are_read(self):
        import edits
        import run_matrix as rm
        self.assertEqual(set(edits.GROUPS["AB"]), {"FlutterAssetBundle", "FlutterAssets"})
        d = tempfile.mkdtemp(prefix="mc-t0089-pins-")
        try:
            with open(os.path.join(d, "MODULE.bazel"), "w") as f:
                f.write('bazel_dep(name = "ai_rules_dart", version = "0.28.3", repo_name = "rules_dart")\n'
                        'bazel_dep(name = "ai_rules_flutter", version = "0.30.2")\n')
            self.assertEqual(rm.rules_pins(d), {"rules_dart": "0.28.3", "rules_flutter": "0.30.2"})
            with open(os.path.join(d, "MODULE.bazel"), "w") as f:
                f.write('urls = [".../rules_dart-v0.38.0/x.tar.gz", ".../rules_flutter-v0.42.0/y"]\n')
            self.assertEqual(rm.rules_pins(d), {"rules_dart": "0.38.0", "rules_flutter": "0.42.0"})
        finally:
            shutil.rmtree(d, ignore_errors=True)


class Step0ReviewTest(unittest.TestCase):
    """The step 0 review (TL `/code-review` low of origin/main...6091787f)."""

    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0089-s0r-")

    def tearDown(self):
        shutil.rmtree(self.root, ignore_errors=True)

    def test_T_0089_AC1_only_a_declared_absent_label_resolves_to_empty(self):
        import subprocess
        import run_matrix as rm
        feature = "//feature/trivia/trivia_quiz:test/feature/trivia_quiz_timer.feature"

        def run_query(expr):
            if "timer.feature" in expr:
                err = "ERROR: no such target '%s': target 'test/feature/x' not declared" % feature
                return subprocess.CompletedProcess([], 7, "", err)
            if "typo" in expr:
                err = "ERROR: no such target '//feature/trivia/trivia_quiz:bdd_tset': not declared"
                return subprocess.CompletedProcess([], 7, "", err)
            return subprocess.CompletedProcess([], 0, "//a:a\n//b:b\n", "")
        q, absent = rm.make_query(run_query, expect_absent=[feature])
        self.assertEqual(q("tests(rdeps(//..., %s))" % feature), [])
        self.assertEqual(absent, ["tests(rdeps(//..., %s))" % feature])
        self.assertEqual(q("rdeps(//..., //a:a)"), ["//a:a", "//b:b"])
        with self.assertRaises(rm.UnexpectedAbsent) as cm:
            q("set(//feature/trivia/trivia_quiz:bdd_tset typo)")
        self.assertIn("bdd_tset", str(cm.exception))
        self.assertIn("typo", str(cm.exception))  # the term is named
        q2, _a = rm.make_query(run_query)  # nothing declared absent: the .feature fails too
        with self.assertRaises(rm.UnexpectedAbsent):
            q2("tests(rdeps(//..., %s))" % feature)
        self.assertEqual(rm.missing_targets("x no such target '//a:b' y no such target '//c:d'"),
                         ["//a:b", "//c:d"])

    def test_T_0089_AC1_reclassify_all_never_moves_a_classified_process_into_dart_other(self):
        self.assertEqual(classes_check.refine("module_compiler", "dart_other"), "module_compiler")
        self.assertEqual(classes_check.refine("kernel_worker", "other"), "kernel_worker")
        self.assertEqual(classes_check.refine("dart_other", "other"), "dart_other")
        self.assertEqual(classes_check.refine("dart_other", "module_compiler"), "module_compiler")
        self.assertEqual(classes_check.refine("other", "dart_other"), "dart_other")
        cell(self.root, "a", [(0, 1, 0, "kernel_worker", 500, 0, 0)],
             [{"pid": 1, "argv": "dartaotruntime /a/very/long/path/cut-before-kernel_worker"}])
        classes = [["kernel_worker", ["kernel_worker_aot"]], ["dart_other", ["dartaotruntime"]]]
        split = classes_check.peak_split(os.path.join(self.root, "a"), classes, True)["split"]
        self.assertEqual(split, {"kernel_worker": 500})

    def test_T_0089_AC1_a_reused_pid_never_takes_another_incarnations_argv(self):
        # pid 7: a module compiler from t=0 to 1, then (reused) an unknown tool from t=2 to 3.
        rows = [(0.0, 7, 1, "dart_other", 100, 0, 0), (2.5, 7, 1, "other", 900, 0, 0),
                (2.5, 8, 1, "bazel-server", 50, 0, 0)]
        top = [{"pid": 7, "start": 11, "argv": "dartaotruntime module_compiler.aot", "t_first": 0.0,
                "t_last": 1.0},
               {"pid": 7, "start": 22, "argv": "/x/brand_new_tool", "t_first": 2.0, "t_last": 3.0},
               {"pid": 8, "start": 33, "argv": "java A-server.jar", "t_first": 0.0, "t_last": 3.0}]
        cell(self.root, "b", rows, top)
        classes = [["bazel-server", ["A-server.jar"]], ["module_compiler", ["module_compiler"]],
                   ["dart_other", ["dartaotruntime"]]]
        r = classes_check.peak_split(os.path.join(self.root, "b"), classes, True)
        self.assertEqual(r["split"], {"other": 900, "bazel-server": 50})  # the peak is t=2.5
        self.assertEqual(r["other"][0]["argv"], "/x/brand_new_tool")
        # A run recorded without sample windows: a pid listed twice is never re-classified.
        top_old = [{"pid": 7, "argv": "dartaotruntime module_compiler.aot"},
                   {"pid": 7, "argv": "/x/brand_new_tool"}]
        cell(self.root, "c", rows, top_old)
        r = classes_check.peak_split(os.path.join(self.root, "c"), classes, True)
        self.assertEqual(r["split"]["other"], 900)

    def test_T_0089_AC1_sampler_reports_incarnations_and_caps_other_apart(self):
        s = sampler.Sampler([], self.root, keep_argv=True)
        for i in range(250):
            s.procs[(1000 + i, i)] = ["dart_other", 10_000 + i, "dartvm x", 0.0, 1.0]
        for i in range(5):
            s.procs[(5000 + i, i)] = ["other", 1, "unknown", 2.0, 3.0]  # small: sorted last
        pk = s.peaks()
        listed = pk["other_processes"]
        self.assertEqual(sum(1 for p in listed if p["class"] == "other"), 5)
        self.assertEqual(sum(1 for p in listed if p["class"] == "dart_other"), 200)
        self.assertEqual({"pid", "start", "t_first", "t_last", "argv"} <= set(listed[0]), True)


if __name__ == "__main__":
    unittest.main()

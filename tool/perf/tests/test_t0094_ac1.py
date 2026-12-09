"""T-0094-AC1: the test-speed analysis tools (kernel anatomy, blast radius, edit baselines). Synthetic
execution logs, query output and Dart sources: nothing runs Bazel."""
import gzip
import json
import os
import shutil
import subprocess
import tempfile
import unittest

import helpers  # noqa: F401
import blast_radius as br
import edit_baselines as eb
import edits
import test_anatomy as ta

FT = "bazel-out/darwin_arm64-fastbuild/bin/"
ST = "bazel-out/darwin_arm64-fastbuild-ST-abc/bin/"
SDK = "external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/"


def spawn(m, label, outs, inputs=(), digest="d"):
    return {"mnemonic": m, "targetLabel": label, "listedOutputs": list(outs), "runner": "worker",
            "inputs": [{"path": p, "digest": {"hash": "h", "sizeBytes": str(n)}} for p, n in inputs],
            "actualOutputs": [{"path": o, "digest": {"hash": digest}} for o in outs]}


class AnatomyTest(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0094-an-")

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)

    def log(self, spawns, name="exec.json.gz"):
        p = os.path.join(self.d, name)
        with gzip.open(p, "wt") as f:
            for sp in spawns:
                f.write(json.dumps(sp, indent=2))
        return p

    def test_T_0094_AC1_libraries_compiled_twice_with_the_reason(self):
        p = self.log([
            spawn("DartKernel", "//u/a:a", [FT + "u/a/a.flutter.kmod/0.dill"]),
            spawn("DartKernel", "//u/a:a", [ST + "u/a/a.kmod/0.dill"]),
            spawn("DartKernel", "//u/b:b", [FT + "u/b/b.flutter.kmod/0.dill"]),
            spawn("DartKernel", "@pub//:x", [FT + "external/x/x.flutter.kmod/0.dill"]),
            spawn("DartKernel", "@pub//:x", [ST + "external/x/x.kmod/0.dill"]),
        ])
        rep = ta.anatomy(ta.scan(p))
        d = rep["duplicates"]
        self.assertEqual((d["first_party"], d["external"]), (1, 1))
        self.assertEqual(d["first_party_list"]["//u/a:a"]["reason"], "configuration and variant")
        self.assertEqual(rep["libraries"], {"first_party": 2, "external": 1})

    def test_T_0094_AC1_per_test_link_inputs_split_sdk_from_modules(self):
        link_in = [(SDK + "snapshots/dartdevc.dart.snapshot", 60 << 20), (SDK + "dartvm", 40 << 20),
                   (FT + "u/a/a.flutter.kmod/0.dill", 1 << 20), (FT + "u/t/t.params", 10)]
        p = self.log([
            spawn("DartKernel", "//u/t:t", [FT + "u/t/t.flutter_entry.kmod/0.dill"], digest="e1"),
            spawn("DartKernelLink", "//u/t:t", [FT + "u/t/t.dill"], link_in),
            spawn("TestRunner", "//u/t:t", [FT + "u/t/t/test.log"], [(FT + "u/t/t.dill", 5)]),
            spawn("FlutterAssets", "//u/t:t", [FT + "u/t/t_flutter_assets/AssetManifest.bin"], digest="A"),
            spawn("FlutterAssets", "//u/t:s_test", [FT + "u/t/s_test_flutter_assets/AssetManifest.bin"],
                  digest="A"),
            spawn("FlutterExtractLibraryTags", "//u/t:t", [FT + "u/t/t.tags"], digest="T"),
        ])
        rep = ta.anatomy(ta.scan(p))
        row = rep["test_rows"]["//u/t:t"]
        self.assertEqual((row["link_modules"], row["link_sdk_files"]), (1, 2))
        self.assertEqual(row["link_sdk_bytes"], 100 << 20)
        self.assertEqual(row["link_module_bytes"], 1 << 20)
        self.assertTrue(row["assets"] and row["library_tags"])
        # Two FlutterAssets actions with the same bundle (named per test): one could serve both.
        self.assertEqual(rep["per_test_identical"]["FlutterAssets"], {"actions": 2, "distinct_outputs": 1})
        self.assertIn("flutter-test", ta.markdown(rep))

    def test_T_0094_AC1_variant_reads_the_output_name_not_package_or_repo_names(self):
        cases = {
            FT + "utility/mc_flutter_bits/x.kmod/0.dill": "dart",
            ST + "external/ai_rules_flutter++flutter+flutter_darwin-arm64/pkg/p.kmod/0.dill": "dart",
            FT + "u/a/a.flutter.kmod/0.dill": "flutter",
            FT + "u/t/t_test.flutter_entry.kmod/0.dill": "flutter",
            ST + "external/x/x.flutter_base.dill": "flutter",
        }
        for path, want in cases.items():
            self.assertEqual(ta.kernel_kind(spawn("DartKernel", "//u/a:a", [path]))[1], want, path)

    def test_T_0094_AC1_app_build_overlap_x17(self):
        t = self.log([spawn("DartKernel", "//u/a:a", [FT + "u/a/a.flutter.kmod/0.dill"], digest="1")])
        a = self.log([spawn("DartKernel", "//u/a:a",
                            ["bazel-out/darwin_arm64-dbg/bin/u/a/a.app_debug.flutter.kmod/0.dill"],
                            digest="2")], "app.json.gz")
        ov = ta.app_overlap(ta.scan(t), ta.scan(a))
        self.assertEqual((ov["compiled_by_both"], ov["identical_outputs"]), (1, 0))
        self.assertEqual(ta.input_class(SDK + "dartvm"), "sdk")
        self.assertEqual(ta.input_class(FT + "x/y.koutline"), "module")


GRAPH = '''digraph mygraph {
  "//u/a:a" -> "//u/a:lib/a.dart"
  "//u/b:b" -> "//u/a:a"
  "//u/b:b" -> "//u/b:lib/b.dart"
  "//u/a:a_test" -> "//u/a:a"
  "//u/b:b_test" -> "//u/b:b"
  "//f/x:x" -> "//u/b:b"
  "//f/x:x_test" -> "//f/x:x"
  "//f/x:x_test" -> "//f/x:test/x_test.dart"
  "//f/x:arch_test" -> "//u/a:lib/a.dart"
  "//f/x:x" -> "@pub//:dep"
}
'''
KINDS = "dart_library rule //u/a:a\nflutter_library rule //u/b:b\nflutter_library rule //f/x:x\n" \
        "dart_test rule //u/a:a_test\nflutter_test rule //u/b:b_test\nflutter_test rule //f/x:x_test\n" \
        "dart_test rule //f/x:arch_test\n"
TESTS = "//u/a:a_test\n//u/b:b_test\n//f/x:x_test\n//f/x:arch_test\n"


class BlastRadiusTest(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.mkdtemp(prefix="mc-t0094-br-")
        for n, t in (("graph.txt", GRAPH), ("kinds.txt", KINDS), ("tests.txt", TESTS)):
            with open(os.path.join(self.d, n), "w") as f:
                f.write(t)

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)

    def test_T_0094_AC1_package_blast_radius_direct_transitive_and_carriers(self):
        rep = br.report(self.d)
        rows = {r["package"]: r for r in rep["rows"]}
        a = rows["u/a"]
        self.assertEqual(a["tests"], 4)  # its own test, b's, x's (through b) and arch_test (a file)
        self.assertEqual(a["own_tests"], 1)
        self.assertEqual(a["direct"], 2)  # a_test (its own) and arch_test (lists a file of u/a)
        self.assertEqual(a["transitive"], 2)  # b_test and x_test, only through //u/b:b
        self.assertEqual(dict((p, n) for p, n in a["top_carriers"])["u/b"], 2)
        self.assertEqual(rows["f/x"]["tests"], 2)  # its own two tests
        self.assertNotIn("@pub//:dep", br.Graph(*br.parse_graph(GRAPH), []).nodes)
        self.assertIn("| u/a | 4 | 2 | 2 | 1 |", br.markdown(rep))

    def test_T_0094_AC1_file_level_and_cross_package_file_dependencies(self):
        g = br.Graph(*br.parse_graph(GRAPH), TESTS.split())
        self.assertEqual(g.tests_of(["//u/a:lib/a.dart"]),
                         {"//u/a:a_test", "//u/b:b_test", "//f/x:x_test", "//f/x:arch_test"})
        self.assertEqual(dict(br.data_edges(g, br.parse_kinds(KINDS))), {"u/a": 1})
        self.assertEqual(br.pkg_of("//f/x:test/x_test.dart"), "f/x")


class BaselinesTest(unittest.TestCase):
    def test_T_0094_AC1_import_closure_gives_the_ideal(self):
        files = {
            "f/x/test/x_test.dart": "import 'package:x/x.dart';\n",
            "f/x/lib/x.dart": "export 'src/impl.dart';\nimport 'package:b/b.dart';\n",
            "f/x/lib/src/impl.dart": "part 'impl.g.dart';\n",
            "f/x/lib/src/impl.g.dart": "part of 'impl.dart';\n",
            "u/b/lib/b.dart": "import 'dart:async';\nimport 'package:flutter/widgets.dart';\n",
        }
        imp = eb.Imports(repo="/nowhere", pkgs={"x": "f/x", "b": "u/b"}, read=files.get)
        c = imp.closure("f/x/test/x_test.dart")
        self.assertEqual(c, set(files))  # export, part, package: resolved; dart: and external dropped
        self.assertEqual(eb.resolve("../a.dart", "u/b/lib/src/x.dart", {}), "u/b/lib/a.dart")
        self.assertIsNone(eb.resolve("package:unknown/y.dart", "a.dart", {}))

    def test_T_0094_AC1_test_mains_from_query_output_build(self):
        text = ('# /repo/u/a/BUILD.bazel:3:10\nflutter_test(\n  name = "a_test",\n'
                '  main = "//u/a:test/a_test.dart",\n)\n# /repo/f/x/BUILD.bazel:9:1\n'
                'dart_test(\n  name = "arch_test",\n  main = "//f/x:test/arch/arch_test.dart",\n)\n')
        self.assertEqual(eb.test_mains(text), {"//u/a:a_test": "u/a/test/a_test.dart",
                                               "//f/x:arch_test": "f/x/test/arch/arch_test.dart"})

    def test_T_0094_AC1_baselines_for_dart_regenerated_data_and_build_edits(self):
        g = br.Graph(*br.parse_graph(GRAPH), TESTS.split())
        closures = {"//u/a:a_test": {"u/a/lib/a.dart"}, "//u/b:b_test": {"u/b/lib/b.dart"},
                    "//f/x:x_test": {"u/b/lib/b.dart"}, "//f/x:arch_test": set()}
        saved = eb.label_of
        eb.label_of = lambda rel, root=None: {"u/a/lib/a.dart": "//u/a:lib/a.dart", "u/b/lib/b.dart": "//u/b:lib/b.dart",
                                   "u/a/data.json": "//u/a:data.json"}.get(rel, "//?:" + rel)
        try:
            e = edits.Edit("EX", "x", "u/a/lib/a.dart", [], ["B3"], {})
            b = eb.baselines(e, g, {}, None, closures)
            self.assertEqual((b["floor"], b["ideal"]), (4, 1))  # arch_test lists it; only a_test imports
            e2 = edits.Edit("EY", "y", "u/a/x.arb", [], ["B3"], {})
            b2 = eb.baselines(e2, g, {}, None, closures, changed=["u/b/lib/b.dart"])
            self.assertEqual((b2["floor"], b2["ideal"]), (2, 2))  # judged on the regenerated file
            e3 = edits.Edit("EZ", "z", "u/a/data.json", [], ["B3"], {})
            self.assertIsNone(eb.baselines(e3, g, {}, None, closures)["ideal"])
            e4 = edits.Edit("EB", "b", "f/x/BUILD.bazel", [], ["B3"], {})
            self.assertEqual(eb.baselines(e4, g, {}, None, closures)["floor"], 0)
        finally:
            eb.label_of = saved

    def test_T_0094_AC1_a_tree_before_a_move_gets_its_own_floor_and_terms(self):
        # The same edit measured on a tree before the move (lib/src/) and after it (lib/).
        graph = ('digraph g {\n'
                 '  "//u/s:a_test" -> "//u/s:old"\n  "//u/s:old" -> "//u/s:lib/src/x.dart"\n'
                 '  "//u/s:b_test" -> "//u/s:new"\n  "//u/s:new" -> "//u/s:lib/x.dart"\n}\n')
        g = br.Graph(*br.parse_graph(graph), ["//u/s:a_test", "//u/s:b_test"])
        e = edits.Edit("EX", "x", "u/s/lib/x.dart", [], ["B3"],
                       {"test": {"lo": [("TR", "rdeps(//..., //u/s:lib/x.dart)")], "hi": []}},
                       moved_from=["u/s/lib/src/x.dart"])
        trees = {}
        try:
            for name, rel in (("old", "u/s/lib/src/x.dart"), ("new", "u/s/lib/x.dart")):
                root = tempfile.mkdtemp(prefix="mc-t0094-%s-" % name)
                trees[name] = root
                os.makedirs(os.path.join(root, os.path.dirname(rel)))
                open(os.path.join(root, rel), "w").close()
                open(os.path.join(root, "u/s/BUILD.bazel"), "w").close()
            closures = {"//u/s:a_test": {"u/s/lib/src/x.dart"}, "//u/s:b_test": {"u/s/lib/x.dart"}}
            old = eb.baselines(e, g, {}, None, closures, root=trees["old"])
            new = eb.baselines(e, g, {}, None, closures, root=trees["new"])
            self.assertEqual((old["floor"], old["ideal"]), (1, 1))
            self.assertEqual((new["floor"], new["ideal"]), (1, 1))
            self.assertEqual(edits.expected_terms(e, "B3", trees["old"])["lo"],
                             [("TR", "rdeps(//..., //u/s:lib/src/x.dart)")])
            self.assertEqual(edits.expected_terms(e, "B3", trees["new"])["lo"],
                             [("TR", "rdeps(//..., //u/s:lib/x.dart)")])
        finally:
            for r in trees.values():
                shutil.rmtree(r, ignore_errors=True)

    def test_T_0094_AC1_measured_counts_come_from_the_run_records(self):
        d = tempfile.mkdtemp(prefix="mc-t0094-m-")
        try:
            recs = [{"cell": "B3-D-E20", "stats": {"executed_spawns": 9, "pairs_executed": [
                ["DartKernel", "//u/a:a"], ["TestRunner", "//u/a:a_test"]], "exec_by_mnemonic": {
                "TestRunner": {"executed": 3}, "DartKernel": {"executed": 2},
                "DartKernelLink": {"executed": 3}}}},
                    {"cell": "B3-D-E20", "discarded": "contaminated"},
                    {"cell": "B3-D-E20-warmup", "regen": {"changed": ["x"]}}]
            with open(os.path.join(d, "results.jsonl"), "w") as f:
                f.write("\n".join(json.dumps(r) for r in recs) + "\n")
            m = eb.measured([d])
            self.assertEqual((m["E20"]["tests"], m["E20"]["kernel"], m["E20"]["spawns"]), (3, 5, 9))
            # One side of an A/B run.
            ab = [{"cell": "AB-B3-E24", "ab": {"side": s, "pair": 0, "cell": "B3-E24"},
                   "stats": {"executed_spawns": n, "exec_by_mnemonic": {}}}
                  for s, n in (("A", 219), ("B", 6))]
            with open(os.path.join(d, "results.jsonl"), "a") as f:
                f.write("\n".join(json.dumps(r) for r in ab) + "\n")
            self.assertEqual(eb.measured([d], side="A")["E24"]["spawns"], 219)
            self.assertEqual(eb.measured([d], side="B")["E24"]["spawns"], 6)
            self.assertNotIn("E24", eb.measured([d]))
        finally:
            shutil.rmtree(d, ignore_errors=True)

    def test_T_0094_AC1_new_edits_are_reversible_and_in_the_b3_series(self):
        import run_matrix as rm
        for eid in ("E20", "E21", "E22", "E23", "E24", "E25", "E26"):
            self.assertIn(eid, rm.SERIES_EDITS["B3"])
            self.assertEqual(edits.EDITS[eid].builds, ["B3"])
        root = tempfile.mkdtemp(prefix="mc-t0094-ed-")
        try:
            for rel in edits.all_paths():
                os.makedirs(os.path.join(root, os.path.dirname(rel)), exist_ok=True)
                data = subprocess.run(["git", "show", "HEAD:" + rel], cwd=edits.REPO,
                                      capture_output=True, check=True).stdout
                with open(os.path.join(root, rel), "wb") as f:
                    f.write(data)
            self.assertEqual(edits.verify_reversible(root), [])
        finally:
            shutil.rmtree(root, ignore_errors=True)


class DataProbeTest(unittest.TestCase):
    A = "//utility/mc_fixtures_media:asset_files"

    def test_T_0094_AC1_strip_label_in_every_list_shape(self):
        import data_probe as dp
        A = self.A
        src = ('flutter_test(\n    data = ["%s"],\n)\n'
               'flutter_test(\n    data = [\n        "//utility/mc_ds_theme:fonts",\n        "%s",\n    ],\n)\n'
               'flutter_test(\n    data = ["%s", ":x"],\n)\n'
               'flutter_test(\n    data = [":y", "%s"],\n)\n') % (A, A, A, A)
        out = dp.strip_label(src, A)
        self.assertNotIn(A, out)
        self.assertIn('data = [],', out)
        self.assertIn('"//utility/mc_ds_theme:fonts",\n    ],', out)
        self.assertIn('data = [":x"]', out)
        self.assertIn('data = [":y"]', out)
        macro = '        data = ["//utility/mc_ds_theme:fonts"] + data,\n'
        self.assertEqual(dp.strip_label(macro, "//utility/mc_ds_theme:fonts"), '        data = [] + data,\n')

    def test_T_0094_AC1_strip_in_named_targets_only(self):
        import data_probe as dp
        A = self.A
        src = ('flutter_test(\n    name = "a_test",\n    data = ["%s"],\n)\n\n'
               'flutter_test(\n    name = "golden_test",\n    data = ["%s"],\n)\n') % (A, A)
        out = dp.strip_in_targets(src, {"a_test"}, A)
        self.assertEqual(out.count(A), 1)
        self.assertIn('name = "golden_test",\n    data = ["%s"]' % A, out)
        self.assertIn('name = "a_test",\n    data = [],', out)

    def test_T_0094_AC1_strip_tree_keeps_the_owning_package(self):
        import data_probe as dp
        root = tempfile.mkdtemp(prefix="mc-t0094-st-")
        try:
            for rel, text in (("utility/mc_fixtures_media/BUILD.bazel", 'x(data = ["%s"])\n' % self.A),
                              ("feature/f/BUILD.bazel", 'x(data = ["%s"])\n' % self.A),
                              ("tool/bazel/defs.bzl", "nothing here\n")):
                os.makedirs(os.path.join(root, os.path.dirname(rel)), exist_ok=True)
                with open(os.path.join(root, rel), "w") as f:
                    f.write(text)
            self.assertEqual(dp.strip_tree(root, "assets"), ["feature/f/BUILD.bazel"])
            with open(os.path.join(root, "utility/mc_fixtures_media/BUILD.bazel")) as f:
                self.assertIn(self.A, f.read())
        finally:
            shutil.rmtree(root, ignore_errors=True)

    def test_T_0094_AC1_v044_mnemonics_and_suffixes(self):
        import test_anatomy as ta

        def sp(m, *outs):
            return {"mnemonic": m, "listedOutputs": list(outs)}
        fb = "bazel-out/darwin_arm64-fastbuild/bin/"
        ex = "bazel-out/darwin_arm64-opt-exec/bin/"
        self.assertIn("DartOutlineStable", ta.KERNEL)
        self.assertEqual(ta.kernel_kind(sp("DartOutlineStable", fb + "u/a/a.flutter.koutline")),
                         ("outline", "flutter"))
        # A rules tool's closure: modules plus an .entry.kmod, in exec: a tool, not a test entry.
        self.assertEqual(ta.kernel_kind(sp("DartKernel", ex + "external/r/t.entry.kmod/entry.dill"))[0],
                         "tool")
        self.assertEqual(ta.kernel_kind(sp("DartKernel", fb + "u/a/t.flutter_entry.kmod/entry.dill"))[0],
                         "entry")
        self.assertEqual(ta.kernel_kind(sp("DartKernelBig", fb + "u/a/a.flutter.kmod/0.dill"))[0], "lib")
        self.assertEqual(ta.kernel_kind(sp("DartKernelLink", fb + "tool/x/bin.linked.dill"))[0], "tool")
        self.assertEqual(ta.kernel_kind(sp("DartKernelLink", fb + "u/a/t.dill"))[0], "link")
        self.assertEqual(ta.input_class(fb + "u/a/a.flutter.koutline.raw"), "module")

    def test_T_0094_AC1_a_moved_file_is_edited_where_the_tree_has_it(self):
        import edits
        e = edits.Edit("EX", "x", "lib/new/a.dart", [edits.Append("// v{k}\n")], ["B3"], {},
                       moved_from=["lib/src/new/a.dart"])
        top = tempfile.mkdtemp(prefix="mc-t0094-mv-")
        try:
            old = os.path.join(top, "lib/src/new/a.dart")
            os.makedirs(os.path.dirname(old))
            with open(old, "w") as f:
                f.write("x\n")
            self.assertEqual(e.path_in(top), "lib/src/new/a.dart")
            ed = edits.Editor(top, regen=False)
            ed.apply(e, 1)
            with open(old) as f:
                self.assertEqual(f.read(), "x\n// v1\n")
            ed.revert(e)
            with open(old) as f:
                self.assertEqual(f.read(), "x\n")
            new = os.path.join(top, "lib/new/a.dart")
            os.makedirs(os.path.dirname(new))
            os.rename(old, new)
            self.assertEqual(e.path_in(top), "lib/new/a.dart")
        finally:
            shutil.rmtree(top, ignore_errors=True)

    def test_T_0094_AC1_runfiles_labels_under_an_output_base_with_bin(self):
        import data_probe as dp
        top = tempfile.mkdtemp(prefix="mc-t0094-rfbin-")
        try:
            ob = os.path.join(top, "bin", "ob")
            b = os.path.join(ob, "execroot", "_main", "bazel-out", "cfg", "bin", "u", "d")
            os.makedirs(b)
            with open(os.path.join(b, "w_test.runfiles_manifest"), "w") as f:
                f.write("_main/empty \n")
            self.assertEqual(dp.runfiles_stats(ob), {"//u/d:w_test": (0, 0)})
        finally:
            shutil.rmtree(top, ignore_errors=True)

    def test_T_0094_AC1_probe_query_failure_raises(self):
        import data_probe as dp
        top = tempfile.mkdtemp(prefix="mc-t0094-q-")
        try:
            fake = os.path.join(top, "bazelw")
            with open(fake, "w") as f:
                f.write("#!/bin/sh\necho 'ERROR: no' >&2\nexit 7\n")
            os.chmod(fake, 0o755)
            with self.assertRaises(dp.QueryFailed):
                dp._query(fake, os.path.join(top, "ob"), top, "build")
        finally:
            shutil.rmtree(top, ignore_errors=True)

    def test_T_0094_AC1_test_classes_and_runfiles_sizes(self):
        import data_probe as dp
        self.assertEqual(dp.test_class("//app/mini_client:app_test", "flutter_test", ""), "app")
        self.assertEqual(dp.test_class("//feature/f:bdd_test", "flutter_test", ""), "bdd")
        self.assertEqual(dp.test_class("//u/a:a_test", "dart_test", ""), "unit")
        self.assertEqual(dp.test_class("//u/d:g_test", "flutter_test", "await expectLater(f, matchesGoldenFile('x'));"),
                         "golden")
        self.assertEqual(dp.test_class("//u/d:w_test", "flutter_test", "testWidgets"), "widget")
        ob = tempfile.mkdtemp(prefix="mc-t0094-rf-")
        try:
            b = os.path.join(ob, "execroot", "_main", "bazel-out", "cfg", "bin", "u", "d")
            os.makedirs(b)
            payload = os.path.join(ob, "payload.bin")
            with open(payload, "wb") as f:
                f.write(b"x" * 1000)
            with open(os.path.join(b, "w_test.runfiles_manifest"), "w") as f:
                f.write("_main/a %s\n_main/b %s\n_main/empty \n" % (payload, payload))
            self.assertEqual(dp.runfiles_stats(ob), {"//u/d:w_test": (2, 2000)})
            t = dp.class_table({"//u/d:w_test": {"class": "widget", "files": 2, "bytes": 2000}})
            self.assertEqual(t["widget"]["bytes_total"], 2000)
        finally:
            shutil.rmtree(ob, ignore_errors=True)


class JunitCasesTest(unittest.TestCase):
    def test_T_0094_AC1_cases_from_every_testlogs_dir_and_their_comparison(self):
        import junit_cases as jc
        ob = tempfile.mkdtemp(prefix="mc-t0094-jc-")
        try:
            def xml(cfg, target_dir, body):
                d = os.path.join(ob, "execroot", "_main", "bazel-out", cfg, "testlogs", target_dir)
                os.makedirs(d)
                with open(os.path.join(d, "test.xml"), "w") as f:
                    f.write("<testsuites><testsuite>%s</testsuite></testsuites>" % body)
            xml("darwin_arm64-fastbuild", "u/a/a_test",
                '<testcase classname="A" name="one"/><testcase classname="A" name="two"><failure/></testcase>')
            xml("darwin_arm64-fastbuild-ST-x", "u/b/b_test/shard_1_of_2", '<testcase name="three"/>')
            rows = jc.collect(ob)
            self.assertEqual(rows, [("//u/a:a_test", "A one", "pass"), ("//u/a:a_test", "A two", "fail"),
                                    ("//u/b:b_test", "three", "pass")])
            res = jc.compare(set(rows), set(rows[:1] + rows[2:]))
            self.assertFalse(res["identical"])
            self.assertEqual(res["only_before"], [("//u/a:a_test", "A two", "fail")])
            ok = jc.compare({rows[0]}, {rows[0]})
            self.assertTrue(ok["ok"])
        finally:
            shutil.rmtree(ob, ignore_errors=True)


class AffectedTest(unittest.TestCase):
    """tool/ci/affected_tests.sh's logic (tool/perf/affected.py); git and Bazel faked."""

    BUILDS = {"utility/mc_paging/BUILD.bazel", "feature/x/BUILD.bazel", "BUILD.bazel"}

    def exists(self, p):
        return p in self.BUILDS

    def test_T_0094_AC1_changed_files_map_to_labels_and_packages(self):
        import affected
        labels, pkgs, notes = affected.classify(
            ["utility/mc_paging/lib/src/page.dart", "feature/x/BUILD.bazel", "documents/STATUS.md"],
            self.exists)
        self.assertEqual(labels, {"//utility/mc_paging:lib/src/page.dart"})
        self.assertEqual(pkgs, {"//feature/x:all"})
        self.assertTrue(any("ignored" in n for n in notes))

    def test_T_0094_AC1_graph_changes_mean_every_test(self):
        import affected
        for f in ("MODULE.bazel", ".bazelrc", "pubspec.lock", "tool/bazel/defs.bzl",
                  "feature/x/macro.bzl", "third_party/rules_patches/x/0001.patch"):
            with self.assertRaises(affected.Everything, msg=f):
                affected.classify([f], self.exists)
        with self.assertRaises(affected.Everything):  # outside every package
            affected.classify(["somewhere/else.txt"], lambda p: False)

    def test_T_0094_AC1_a_label_no_target_declares_falls_back_to_its_package(self):
        import affected
        queries = []

        def run_query(expr):
            queries.append(expr)
            if "lib/new.dart" in expr:
                return subprocess.CompletedProcess([], 7, "", "ERROR: no such target "
                                                   "'//utility/mc_paging:lib/new.dart'")
            return subprocess.CompletedProcess([], 0, "//utility/mc_paging:paging_test\n//f/x:x_test\n", "")
        got = affected.query_tests({"//utility/mc_paging:lib/new.dart", "//utility/mc_paging:lib/a.dart"},
                                   set(), run_query)
        self.assertEqual(got, ["//f/x:x_test", "//utility/mc_paging:paging_test"])
        self.assertIn("//utility/mc_paging:all", queries[-1])
        self.assertNotIn("lib/new.dart", queries[-1])
        self.assertEqual(affected.query_tests(set(), set(), run_query), [])

    def test_T_0094_AC1_a_moved_file_counts_in_both_packages(self):
        import affected
        d = tempfile.mkdtemp(prefix="mc-t0094-mv-")
        env = dict(os.environ, GIT_AUTHOR_NAME="t", GIT_AUTHOR_EMAIL="t@example.invalid",
                   GIT_COMMITTER_NAME="t", GIT_COMMITTER_EMAIL="t@example.invalid")

        def git(*a):
            return subprocess.run(["git"] + list(a), cwd=d, capture_output=True, text=True,
                                  check=True, env=env).stdout.strip()
        try:
            git("init", "-q", "-b", "main")
            os.makedirs(os.path.join(d, "a", "lib"))
            os.makedirs(os.path.join(d, "b", "lib"))
            with open(os.path.join(d, "a", "lib", "x.dart"), "w") as f:
                f.write("// a file long enough for git to call the move a rename\n" * 20)
            git("add", "-A")
            git("commit", "-q", "-m", "one")
            base = git("rev-parse", "HEAD")
            git("mv", "a/lib/x.dart", "b/lib/x.dart")
            git("commit", "-q", "-m", "move")
            self.assertEqual(affected.changed_files(base, repo=d), ["a/lib/x.dart", "b/lib/x.dart"])
        finally:
            shutil.rmtree(d, ignore_errors=True)

    def test_T_0094_AC1_measured_reruns_never_exceed_the_affected_set(self):
        """Soundness on recorded data: every test a measured edit re-ran is in its floor, which is
        what affected_tests prints for that file (checked in edit_baselines' `outside_floor`)."""
        g = br.Graph(*br.parse_graph(GRAPH), TESTS.split())
        floor = g.tests_of(["//u/a:lib/a.dart"])
        reran = {"//u/a:a_test", "//f/x:x_test"}
        self.assertEqual(reran - floor, set())


if __name__ == "__main__":
    unittest.main()

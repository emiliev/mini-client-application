import json
import os
import shutil
import tempfile
import unittest

import helpers  # noqa: F401  (sets sys.path)
import staging_ab
import symlink_families

_AQUERY = """action 'Creating symlink a'
  Mnemonic: Symlink
  Target: //feature/x:t_test
  Configuration: darwin_arm64-fastbuild
  Inputs: [external/pub++intl/lib/intl.dart]
  Outputs: [bazel-out/darwin_arm64-fastbuild/bin/feature/x/t_test.dart_analyze.extpkgs/intl/lib/intl.dart]

action 'Creating symlink b'
  Mnemonic: Symlink
  Target: //feature/x:t_test
  Inputs: [feature/x/lib/x.dart]
  Outputs: [bazel-out/darwin_arm64-fastbuild/bin/feature/x/t_test.dart_analyze.proj/src/feature/x/lib/x.dart]

action 'Creating symlink c'
  Mnemonic: Symlink
  Target: //app/w:_routes_go_router_part
  Outputs: [bazel-out/cfg/bin/app/w/_routes_go_router_part.pkg_roots.0123abcd/flutter/lib/widgets.dart]

action 'Compiling'
  Mnemonic: DartKernel
  Target: //feature/x:x
  Outputs: [bazel-out/cfg/bin/feature/x/x.kmod]
"""


class SymlinkFamiliesTest(unittest.TestCase):
    def test_T_0084_AC1_classify_names_each_staging_family(self):
        c = symlink_families.classify
        self.assertEqual("analyze.extpkgs", c("bin/p/t.dart_analyze.extpkgs/intl/lib/a.dart"))
        self.assertEqual("analyze.extpkgs", c("bin/p/t.dart_analyze.summary.extpkgs/intl/lib/a.dart"))
        self.assertEqual("analyze.shared_pkg", c("bin/external/r/intl.dart_analyze_pkg/intl/lib/a.dart"))
        self.assertEqual("analyze.proj.src", c("bin/p/t.dart_analyze.proj/src/p/lib/a.dart"))
        self.assertEqual("codegen.pkg_roots", c("bin/p/g.pkg_roots.0123abcd/flutter/lib/a.dart"))
        self.assertEqual("summary_root", c("bin/p/l.summary_root/p/lib/a.dart"))
        self.assertEqual("kmod.stage", c("bin/p/l.flutter.kmod.54934a2b.stage/p/lib/a.dart"))
        self.assertEqual("other", c("bin/p/t.golden_comparator.dart"))

    def test_T_0084_AC4_summarise_counts_mnemonics_families_and_owners(self):
        res = symlink_families.summarise(_AQUERY.splitlines(True))
        self.assertEqual(4, res["actions"])
        self.assertEqual({"Symlink": 3, "DartKernel": 1}, res["by_mnemonic"])
        self.assertEqual(
            {"analyze.extpkgs": 1, "analyze.proj.src": 1, "codegen.pkg_roots": 1},
            res["symlink_by_family"],
        )
        self.assertEqual([["//feature/x:t_test", 1]],
                         [list(x) for x in res["top_targets_per_family"]["analyze.extpkgs"]])


class StagingAbTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp(prefix="mc-perf-T-0084-")

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def _ob(self, name, files):
        bin_dir = os.path.join(self.tmp, name, "execroot", "_main", "bazel-out", "cfg", "bin")
        for rel, data in files.items():
            p = os.path.join(bin_dir, rel)
            os.makedirs(os.path.dirname(p), exist_ok=True)
            with open(p, "w") as f:
                f.write(data)
        return os.path.join(self.tmp, name)

    def test_T_0084_AC3_manifest_skips_staging_and_exec_metadata_only(self):
        ob = self._ob("a", {
            "feature/x/t.dart_analyze.analyzed": "stamp",
            "feature/x/t.dart_analyze.fix_manifest.json": "{}",
            "feature/x/x.kmod": "k",
            "feature/x/t.dart_analyze.proj/.dart_tool/package_config.json": "staged",
            "feature/x/t.dart_analyze.summary.proj/.dart_tool/shared_pkgs_manifest.txt": "",
            "feature/x/t.dart_analyze.scratch/.dart_tool/package_config.json": "copy",
            "feature/x/x.kmod-0.params": "argv",
            "feature/x/x.kmod.unused_inputs": "list",
            "feature/x/t.runfiles_manifest": "abs",
        })
        m = staging_ab.manifest(ob)
        self.assertEqual(
            ["cfg/bin/feature/x/t.dart_analyze.analyzed",
             "cfg/bin/feature/x/t.dart_analyze.fix_manifest.json",
             "cfg/bin/feature/x/x.kmod"],
            sorted(m),
        )

    def test_T_0084_AC3_o4_fails_on_one_changed_output_byte(self):
        a = staging_ab.manifest(self._ob("a", {"utility/u/u.kmod": "k1", "app/a/a.dill": "d"}))
        b = staging_ab.manifest(self._ob("b", {"utility/u/u.kmod": "k2", "app/a/a.dill": "d"}))
        m1, m2 = os.path.join(self.tmp, "m1.json"), os.path.join(self.tmp, "m2.json")
        for path, m in ((m1, a), (m2, b)):
            with open(path, "w") as f:
                json.dump(m, f)
        self.assertEqual(1, staging_ab.main(["o4", m1, m2]))
        with open(m2, "w") as f:
            json.dump(a, f)
        self.assertEqual(0, staging_ab.main(["o4", m1, m2]))

    def test_T_0084_AC3_manifest_refuses_a_missing_or_empty_tree(self):
        with self.assertRaises(staging_ab.EmptyTreeError):
            staging_ab.manifest(os.path.join(self.tmp, "no-such-output-base"))
        ob = self._ob("empty", {"tool/x/x.kmod": "outside app, feature and utility"})
        with self.assertRaises(staging_ab.EmptyTreeError):
            staging_ab.manifest(ob)
        self.assertEqual(1, staging_ab.main(["manifest", ob]))

    def test_T_0084_AC3_o4_fails_when_nothing_was_compared(self):
        m = os.path.join(self.tmp, "empty.json")
        with open(m, "w") as f:
            json.dump({}, f)
        self.assertEqual(1, staging_ab.main(["o4", m, m]))
        res = staging_ab.compare({}, {})
        self.assertFalse(res["identical"])
        self.assertEqual("nothing compared", res["error"])

    def test_T_0084_AC3_diagnostics_keep_the_package_name_and_numbers(self):
        def norm(line):
            return staging_ab.diagnostics([line])[0]

        a = norm("error - bazel-out/c/bin/p/t.dart_analyze.extpkgs/intl/lib/a.dart:1:2 - x - y")
        b = norm("error - bazel-out/c/bin/external/r/intl.dart_analyze_pkg/intl/lib/a.dart:1:2 - x - y")
        other = norm("error - bazel-out/c/bin/external/r/dio.dart_analyze_pkg/dio/lib/a.dart:1:2 - x - y")
        self.assertEqual("error - <pkg:intl>/lib/a.dart:1:2 - x - y", a)
        self.assertEqual(a, b)
        self.assertNotEqual(a, other)
        # A number that is part of a diagnostic is compared, not erased.
        self.assertNotEqual(norm("info - a.dart:1:1 - Expected 2s - r"), norm("info - a.dart:1:1 - Expected 3s - r"))
        # Only the formatter's timing line loses its time.
        self.assertEqual(
            norm("Formatted 1 file (1 changed) in 0.19 seconds."),
            norm("Formatted 1 file (1 changed) in 0.33 seconds."),
        )
        # A sandbox path is an exec-root path.
        self.assertEqual(
            norm("x /p/sandbox/darwin-sandbox/12/execroot/_main/a.dart"),
            norm("x /p/execroot/_main/a.dart"),
        )

    def test_T_0084_AC3_diagnostics_equal_across_layouts_but_not_across_findings(self):
        base = [
            "INFO: Analyzed 2 targets (0 packages loaded).\n",
            "ERROR: /ws/a/zz/p/BUILD.bazel:3:13: Analyzing Dart sources of //zz/p:p failed: (Exit 1): "
            "x (from aspects [//dart/private:dart_analyze_aspect.bzl%dart_analyze] on dart_library)\n",
            "  error - zz/p/lib/p.dart:1:8 - Target of URI doesn't exist: 'package:dio/dio.dart'. - uri_does_not_exist\n",
            "Formatted 1 file (1 changed) in 0.19 seconds.\n",
        ]
        after = [
            "ERROR: /other/b/zz/p/BUILD.bazel:3:13: Analyzing Dart sources of //zz/p:p failed: (Exit 1): "
            "x (from aspects [//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, "
            "//dart/private:dart_analyze_aspect.bzl%dart_analyze] on dart_library)\n",
            "  error - zz/p/lib/p.dart:1:8 - Target of URI doesn't exist: 'package:dio/dio.dart'. - uri_does_not_exist\n",
            "Formatted 1 file (1 changed) in 0.33 seconds.\n",
        ]
        self.assertEqual(staging_ab.diagnostics(base, ["/ws/a"]), staging_ab.diagnostics(after, ["/other/b"]))
        widened = [line for line in after if "uri_does_not_exist" not in line]
        self.assertNotEqual(staging_ab.diagnostics(base, ["/ws/a"]), staging_ab.diagnostics(widened, ["/other/b"]))


if __name__ == "__main__":
    unittest.main()

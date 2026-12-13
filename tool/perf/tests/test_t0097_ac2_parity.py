"""T-0097-AC2: the parity check's parsers, seed placement and table. Nothing here runs Bazel or the
analyzer; `analyzer_parity.py run` (tool/checks/T-0097-AC2_analyzer_parity.sh) does."""
import os
import shutil
import tempfile
import unittest

import helpers  # noqa: F401
import analyzer_parity as ap

FLUTTER_OUT = """Analyzing src...

  error • The function 'x' isn't defined. Try importing • feature/a/lib/a.dart:12:3 • undefined_function
warning • The value of the local variable 'u' isn't used • feature/a/lib/a.dart:20:9 • unused_local_variable
   info • Missing return type • tool/gen/lib/x.dart:1:1 • always_declare_return_types

3 issues found. (ran in 51.4s)
"""

BAZEL_OUT = """ERROR: /src/feature/a/BUILD.bazel:3:16: Analyzing Dart sources of //feature/a:a failed: (Exit 1)

  error - feature/a/lib/a.dart:12:3 - The function 'x' isn't defined. Try - importing - undefined_function
   info - feature/a/lib/a.dart:30:1 - Missing return type - always_declare_return_types

2 issues found.
ERROR: /src/feature/a/BUILD.bazel:9:10: Analyzing Dart sources of //feature/a:t failed: (Exit 1)
  error - feature/a/lib/a.dart:12:3 - The function 'x' isn't defined. Try - importing - undefined_function
"""


class ParseTest(unittest.TestCase):
    def test_T_0097_AC2_flutter_analyze_text_is_parsed(self):
        d = ap.parse_flutter(FLUTTER_OUT)
        self.assertEqual(d, [ap.Diag("error", "feature/a/lib/a.dart", 12, 3, "undefined_function"),
                             ap.Diag("warning", "feature/a/lib/a.dart", 20, 9, "unused_local_variable"),
                             ap.Diag("info", "tool/gen/lib/x.dart", 1, 1, "always_declare_return_types")])

    def test_T_0097_AC2_bazel_output_is_parsed_and_deduplicated_across_targets(self):
        d = ap.parse_bazel(BAZEL_OUT)
        self.assertEqual(d, [ap.Diag("error", "feature/a/lib/a.dart", 12, 3, "undefined_function"),
                             ap.Diag("info", "feature/a/lib/a.dart", 30, 1, "always_declare_return_types")])

    def test_T_0097_AC2_dart_analyze_of_a_directory_is_put_back_under_the_root(self):
        txt = "Analyzing mc_formatters...\n\n   info - lib/src/money.dart:61:23 - Unnecessary use. Try. - unnecessary_parenthesis\n"
        self.assertEqual(ap._parse_dart_text(txt, "utility/mc_formatters"),
                         [ap.Diag("info", "utility/mc_formatters/lib/src/money.dart", 61, 23, "unnecessary_parenthesis")])

    def test_T_0097_AC2_dart_machine_output_is_parsed_relative_to_the_root(self):
        root = tempfile.mkdtemp(prefix="mc-t0097-")
        try:
            txt = "INFO|LINT|UNNECESSARY_PARENTHESIS|%s/u/lib/m.dart|5|22|3|Unnecessary\n" % root
            self.assertEqual(ap.parse_dart_machine(txt, root),
                             [ap.Diag("info", "u/lib/m.dart", 5, 22, "unnecessary_parenthesis")])
        finally:
            shutil.rmtree(root)


class SeedTest(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0097-seeds-")
        os.makedirs(os.path.join(self.root, "p/lib"))
        with open(os.path.join(self.root, "p/lib/a.dart"), "w") as f:
            f.write("import 'package:b/b.dart';\n\nvoid main() {}\n")
        with open(os.path.join(self.root, "p/analysis_options.yaml"), "w") as f:
            f.write("include: package:x/y.yaml\n")

    def tearDown(self):
        shutil.rmtree(self.root)

    def test_T_0097_AC2_seeds_are_placed_and_located_line_by_line(self):
        seeds = [ap.Seed("A", "append", "library", "p/lib/a.dart", "append", "\n// mc-seed A\nf() => 1;\n", []),
                 ap.Seed("T", "top", "library", "p/lib/a.dart", "top", "import 'dart:io'; // mc-seed T\n", []),
                 ap.Seed("I", "after", "library", "p/lib/a.dart", "after", "import 'package:c/c.dart'; // mc-seed I\n",
                         [], anchor="import 'package:b/b.dart';\n"),
                 ap.Seed("N", "new", "no target", "p/tool/n.dart", "new", "// mc-seed N\ng() => 1;\n", []),
                 ap.Seed("O", "options", "options", "p/analysis_options.yaml", "options",
                         "\nlinter:\n  rules:\n    - avoid_print # mc-seed O\n", [])]
        locs = ap.place(self.root, seeds)
        with open(os.path.join(self.root, "p/lib/a.dart")) as f:
            lines = f.read().splitlines()
        self.assertEqual(lines[0], "import 'dart:io'; // mc-seed T")
        self.assertEqual(lines[2], "import 'package:c/c.dart'; // mc-seed I")
        self.assertEqual(locs["T"], ("p/lib/a.dart", 1, 1))
        self.assertEqual(locs["I"], ("p/lib/a.dart", 3, 3))
        self.assertEqual(lines[locs["A"][1] - 1], "// mc-seed A")
        self.assertEqual(lines[locs["A"][2] - 1], "f() => 1;")
        self.assertEqual(locs["N"], ("p/tool/n.dart", 1, 2))
        self.assertEqual(locs["O"], ("p/analysis_options.yaml", 3, 5))

    def test_T_0097_AC2_an_anchor_that_is_not_unique_is_refused(self):
        s = ap.Seed("I", "after", "library", "p/lib/a.dart", "after", "x // mc-seed I\n", [], anchor="nope")
        with self.assertRaises(ValueError):
            ap.place(self.root, [s])

    def test_T_0097_AC2_every_seed_of_the_corpus_has_one_marker_and_a_known_placement(self):
        ids = [s.id for s in ap.SEEDS]
        self.assertEqual(len(ids), len(set(ids)))
        for s in ap.SEEDS + [ap.INFO_SEED]:
            self.assertEqual(s.text.count("mc-seed %s" % s.id), 1, s.id)
            self.assertIn(s.how, ("append", "top", "after", "new", "options"), s.id)


class TableTest(unittest.TestCase):
    def test_T_0097_AC2_each_seed_row_says_who_reported_it(self):
        seeds = [ap.Seed("S1", "e", "library", "a.dart", "append", "", ["x"]),
                 ap.Seed("S2", "g", "generated", "g.dart", "append", "", []),
                 ap.Seed("S3", "n", "no target", "n.dart", "new", "", ["y"])]
        locs = {"S1": ("a.dart", 10, 12), "S2": ("g.dart", 5, 6), "S3": ("n.dart", 1, 2)}
        stock = [ap.Diag("error", "a.dart", 11, 1, "x"), ap.Diag("info", "n.dart", 2, 1, "y")]
        bazel = [ap.Diag("error", "a.dart", 11, 1, "x"), ap.Diag("info", "g.dart", 6, 1, "z")]
        rows = {r["id"]: r for r in ap.seed_rows(seeds, locs, stock, bazel)}
        self.assertEqual(rows["S1"]["verdict"], "same")
        self.assertEqual(rows["S2"]["verdict"], "Bazel only")
        self.assertEqual(rows["S3"]["verdict"], "stock only")
        self.assertEqual(rows["S3"]["stock"], ["y"])

    def test_T_0097_AC2_one_sided_diagnostics_get_a_cause(self):
        files = {"feature/a/lib/a.dart"}
        stock = [ap.Diag("info", "documents/evidence/x.dart", 1, 1, "c"),
                 ap.Diag("error", "tool/mcgen/test/t.dart", 1, 1, "c"),
                 ap.Diag("warning", "app/mini_client/pubspec.yaml", 6, 7, "asset_does_not_exist"),
                 ap.Diag("info", "third_party/flow_builder/lib/f.dart", 2, 1, "deprecated_member_use"),
                 ap.Diag("info", "utility/u/tool/s.dart", 2, 1, "c"),
                 ap.Diag("info", "feature/a/lib/a.dart", 2, 1, "c")]
        causes = [ap.cause(d, files) for d in stock]
        self.assertIn("not in any package", causes[0])
        self.assertIn("standalone tool package", causes[1])
        self.assertIn("pubspec.yaml", causes[2])
        self.assertIn("no-dart-analyze", causes[3])
        self.assertIn("in no Bazel target", causes[4])
        self.assertEqual(causes[5], "UNEXPLAINED")
        so, bo = ap.one_sided(stock, [stock[-1]])
        self.assertEqual(len(so), 5)
        self.assertEqual(bo, [])

    def test_T_0097_AC2_the_table_renders_every_seed(self):
        rep = {"ref": "HEAD", "commit": "0123456789abc", "seeds": [
            {"id": "S1", "what": "w", "where": "library", "location": "a.dart:3", "expected": ["x"],
             "stock": ["x"], "bazel": [], "verdict": "stock only"}],
            "baseline": {"stock_counts": {}, "stock_exit": 1, "bazel_counts": {}, "bazel_exit": 0,
                         "stock_only": [("c", "tool/gen", "x", 3)], "bazel_only": []},
            "seeded": {"stock_counts": {}, "stock_exit": 1, "bazel_counts": {}, "bazel_exit": 1,
                       "stock_only": [], "bazel_only": []},
            "exits": {"file": "f.dart", "rows": [{"cmd": "fvm dart analyze u", "exit": 0, "reported": "x"}]},
            "result": "PASS"}
        md = ap.render(rep)
        self.assertIn("| S1 | w | library | `a.dart:3` | x | x | none | stock only |", md)
        self.assertIn("| c | `tool/gen` | x | 3 |", md)
        self.assertIn("| `fvm dart analyze u` | 0 | x |", md)
        self.assertTrue(md.rstrip().endswith("RESULT: PASS"))


class DifferencesTest(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp(prefix="mc-t0097-diff-")

    def tearDown(self):
        shutil.rmtree(self.root)

    def write(self, rel, text):
        os.makedirs(os.path.dirname(os.path.join(self.root, rel)) or self.root, exist_ok=True)
        with open(os.path.join(self.root, rel), "w") as f:
            f.write(text)

    def test_T_0097_AC2_root_excludes_are_added_once(self):
        self.write("analysis_options.yaml", ap.MC_INCLUDE + "\n\nanalyzer:\n  exclude:\n"
                   '    - "**/test/fixtures/**"\n\nformatter:\n  trailing_commas: preserve\n')
        self.assertEqual(ap.add_root_excludes(self.root, ("bazel-*/**", "documents/**")),
                         ["bazel-*/**", "documents/**"])
        self.assertEqual(ap.add_root_excludes(self.root, ("bazel-*/**",)), [])
        with open(os.path.join(self.root, "analysis_options.yaml")) as f:
            text = f.read()
        self.assertEqual(text.count('"bazel-*/**"'), 1)
        self.assertIn('  exclude:\n    - "bazel-*/**"\n    - "documents/**"\n', text)

    def test_T_0097_AC2_package_options_say_what_they_add(self):
        self.write("analysis_options.yaml", "x: 1\n")
        self.write("u/a/analysis_options.yaml", "# c\n" + ap.MC_INCLUDE + "\n")
        self.write("u/b/analysis_options.yaml", ap.MC_INCLUDE + "\nanalyzer:\n  exclude:\n    - x/**\n")
        self.write("t/c/analysis_options.yaml", "analyzer:\n  language:\n")
        got = {o["path"]: o for o in ap.package_options(self.root, [
            "analysis_options.yaml", "u/a/analysis_options.yaml", "u/b/analysis_options.yaml",
            "t/c/analysis_options.yaml", "u/a/lib/a.dart"])}
        self.assertEqual(sorted(got), ["t/c/analysis_options.yaml", "u/a/analysis_options.yaml",
                                       "u/b/analysis_options.yaml"])
        self.assertEqual(got["u/a/analysis_options.yaml"]["extra"], [])
        self.assertEqual(got["u/b/analysis_options.yaml"]["extra"], ["analyzer:", "  exclude:", "    - x/**"])
        self.assertFalse(got["t/c/analysis_options.yaml"]["includes_mc_analysis"])

    def test_T_0097_AC2_dart_files_in_no_target_are_listed(self):
        got = ap.unlisted_dart(["u/a/lib/a.dart", "u/a/tool/t.dart", "documents/e/x.dart", "u/a/BUILD.bazel"],
                               {"u/a/lib/a.dart"})
        self.assertEqual(got, {"u/a/tool": ["u/a/tool/t.dart"], "documents/e/x.dart": ["documents/e/x.dart"]})


class VerdictTest(unittest.TestCase):
    def rep(self, base_exit, seeded_exit, bazel_codes):
        side = {"stock_only": [], "bazel_only": []}
        return {"baseline": dict(side, bazel_exit=base_exit), "seeded": dict(side, bazel_exit=seeded_exit),
                "seeds": [{"bazel": bazel_codes}]}

    def test_T_0097_AC2_a_bazel_build_that_analysed_nothing_fails_the_check(self):
        self.assertTrue(ap.verdict(self.rep(0, 1, ["x"])).startswith("PASS"))
        self.assertTrue(ap.verdict(self.rep(37, 37, [])).startswith("FAIL"))
        self.assertIn("seeded exit 37", ap.verdict(self.rep(0, 37, [])))
        self.assertTrue(ap.verdict(self.rep(0, 1, [])).startswith("FAIL"))


if __name__ == "__main__":
    unittest.main()

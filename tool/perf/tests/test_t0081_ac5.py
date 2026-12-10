"""T-0081-AC5: the affected-test selector's handling of deleted and renamed files (git and Bazel faked).
The end-to-end controls on a clone are tool/checks/T-0081-AC5_affected_selection.sh."""
import subprocess
import unittest

import helpers  # noqa: F401
import affected

BUILDS = {"feature/x/BUILD.bazel", "utility/mc_paging/BUILD.bazel", "BUILD.bazel"}


def exists(p):
    return p in BUILDS


class DeletedFilesTest(unittest.TestCase):
    def test_T_0081_AC5_a_deleted_file_maps_to_its_package_not_to_its_own_label(self):
        # BUILD still lists the file: a query from the dangling label reaches almost nothing (seen: 1 test of 23).
        labels, pkgs, notes = affected.classify(
            ["feature/x/lib/gone.dart", "feature/x/lib/kept.dart"], exists,
            present=lambda rel: rel != "feature/x/lib/gone.dart")
        self.assertEqual(labels, {"//feature/x:lib/kept.dart"})
        self.assertEqual(pkgs, {"//feature/x:all"})
        self.assertTrue(any("gone.dart" in n for n in notes))

    def test_T_0081_AC5_the_old_side_of_a_rename_selects_its_package(self):
        labels, pkgs, _ = affected.classify(
            ["feature/x/lib/old.dart", "feature/x/lib/new.dart"], exists,
            present=lambda rel: rel.endswith("new.dart"))
        self.assertEqual(pkgs, {"//feature/x:all"})
        self.assertEqual(labels, {"//feature/x:lib/new.dart"})

    def test_T_0081_AC5_without_a_presence_check_a_file_keeps_its_label(self):
        labels, pkgs, _ = affected.classify(["feature/x/lib/a.dart"], exists)
        self.assertEqual((labels, pkgs), ({"//feature/x:lib/a.dart"}, set()))

    def test_T_0081_AC5_docs_only_change_selects_nothing(self):
        labels, pkgs, _ = affected.classify(["documents/STATUS.md", "documents/x/new.md"], exists,
                                            present=lambda rel: True)
        self.assertEqual((labels, pkgs), (set(), set()))
        self.assertEqual(affected.query_tests(labels, pkgs, lambda e: self.fail("no query for nothing")), [])


class CiMechanismTest(unittest.TestCase):
    """A branch that changes how tests are selected or run must run everything (review item 3)."""
    PATHS = ["tool/bazelw", "tool/rules_fork.sh", "tool/perf/affected.py", "tool/ci/ci.sh",
             "tool/ci/affected_tests.sh", ".github/workflows/ci.yml", ".github/actions/x/action.yml",
             "tool/checks/T-0091-AC3_library_pubspec_data.sh", "tool/checks/lib/library_pubspec_data.py"]

    def test_T_0081_AC5_each_ci_mechanism_path_selects_everything(self):
        for f in self.PATHS:
            with self.subTest(path=f):
                with self.assertRaises(affected.Everything):
                    affected.classify([f], exists, present=lambda rel: True)

    def test_T_0081_AC5_the_listed_paths_are_the_ones_the_selector_knows(self):
        known = set(affected.CI_MECHANISM_FILES)
        for f in self.PATHS:
            self.assertTrue(f in known or f.startswith(affected.CI_MECHANISM_PREFIXES), f)

    def test_T_0081_AC5_an_ordinary_tool_file_is_not_a_mechanism_path(self):
        labels, pkgs, _ = affected.classify(["feature/x/lib/a.dart"], exists, present=lambda rel: True)
        self.assertEqual(labels, {"//feature/x:lib/a.dart"})


class KindsTest(unittest.TestCase):
    def run_kind(self, kind):
        seen = []

        def run_query(expr):
            seen.append(expr)
            return subprocess.CompletedProcess([], 0, "//f/x:t\n", "")
        out = affected.query_tests({"//feature/x:lib/a.dart"}, set(), run_query, kind)
        return out, seen[-1]

    def test_T_0081_AC5_tests_kind_leaves_out_manual_targets(self):
        out, expr = self.run_kind("tests")
        self.assertEqual(out, ["//f/x:t"])
        self.assertIn("tests(rdeps(//..., set(//feature/x:lib/a.dart)))", expr)
        self.assertIn("except attr(tags, '\\bmanual\\b', //...)", expr)

    def test_T_0081_AC5_all_kind_asks_for_rule_targets_of_the_closure_without_manual(self):
        _, expr = self.run_kind("all")
        self.assertIn("kind('.* rule', rdeps(//..., set(//feature/x:lib/a.dart)))", expr)
        self.assertIn("manual", expr)

    def test_T_0081_AC5_app_kind_uses_the_app_target_as_the_universe(self):
        _, expr = self.run_kind("app")
        self.assertEqual(expr, "rdeps(%s, set(//feature/x:lib/a.dart))" % affected.APP_TARGET)

    def test_T_0081_AC5_a_new_file_in_an_existing_package_selects_the_package_for_every_kind(self):
        labels, pkgs, _ = affected.classify(["feature/x/BUILD.bazel"], exists, present=lambda rel: True)
        for kind in affected.KINDS:
            seen = []
            affected.query_tests(set(labels), set(pkgs), lambda e: seen.append(e) or
                                 subprocess.CompletedProcess([], 0, "//feature/x:a\n", ""), kind)
            self.assertIn("//feature/x:all", seen[-1], kind)

    def test_T_0081_AC5_a_file_moved_between_packages_selects_both_packages(self):
        labels, pkgs, _ = affected.classify(
            ["feature/x/lib/a.dart", "utility/mc_paging/lib/a.dart"], exists,
            present=lambda rel: rel.startswith("utility"))
        self.assertEqual(pkgs, {"//feature/x:all"})
        self.assertEqual(labels, {"//utility/mc_paging:lib/a.dart"})


if __name__ == "__main__":
    unittest.main()

"""T-0081-AC5: the affected-test selector's handling of deleted and renamed files (git and Bazel faked).
The end-to-end controls on a clone are tool/checks/T-0081-AC5_affected_selection.sh."""
import unittest

import helpers  # noqa: F401
import affected

BUILDS = {"feature/x/BUILD.bazel", "BUILD.bazel"}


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


if __name__ == "__main__":
    unittest.main()

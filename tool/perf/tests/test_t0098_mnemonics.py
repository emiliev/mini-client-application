"""T-0098 (review item 3): the harness knows the mnemonics of rules_dart / rules_flutter 1.1.0 and still
classifies the old rules' DartOutlineStable (the A arm of the timed A/B).

RULES_110 is every Dart* / Flutter* mnemonic of `aquery --output=summary` over the test graph
(`deps(tests(//...))`), the lint graph (`--config=lint deps(//...)`) and the simulator app
(`--config=sim deps(//app/mini_client:mini_client_ios)`) on the bumped tree
(documents/evidence/T-0098/review/item3_mnemonics_*.txt), plus the *Big pools 1.1.0 declares for packages
of 2,048+ sources (none here)."""
import unittest

import helpers  # noqa: F401
import buildstats
import edits
import test_anatomy as ta

RULES_110 = {
    "DartAnalyze", "DartAnalyzerSdkSummary", "DartAnalyzerSummary", "DartCompile", "DartFormat",
    "DartFormatOptions", "DartImportCheck", "DartKernel", "DartKernelLink", "DartLinkCheck",
    "DartModuleCompilerKernel", "DartModuleCompilerSnapshot", "DartPatchSnapshot", "DartTestRunnerSnapshot",
    "FlutterAppVersion", "FlutterAppleBundleVersion", "FlutterAppleInfoPlistVersion", "FlutterApplePlistValues",
    "FlutterAssets", "FlutterAssetsToolKernel", "FlutterAssetsToolSnapshot", "FlutterExtractLibraryTags",
    "FlutterIOSDebugAssets", "FlutterIOSStubDylib", "FlutterPlistMerge",
    "DartAnalyzeBig", "DartAnalyzerSummaryBig", "DartKernelBig",
}
# Classified elsewhere or deliberately in no family: the stub dylib is a fixed engine file.
UNCLASSIFIED_OK = {"FlutterIOSStubDylib"}
OLD_ONLY = {"DartOutlineStable", "DartFix"}  # rules_dart 0.44 (DartFix: no longer declared here, T-0098)


class Rules110Test(unittest.TestCase):
    def test_T_0098_every_110_mnemonic_has_a_buildstats_family(self):
        missing = sorted(m for m in RULES_110 | OLD_ONLY
                         if m not in UNCLASSIFIED_OK and buildstats.family_of(m) is None)
        self.assertEqual(missing, [])

    def test_T_0098_test_anatomy_counts_the_tool_builds_and_the_old_outline_copy(self):
        for m in ("DartPatchSnapshot", "FlutterAssetsToolKernel", "FlutterAssetsToolSnapshot",
                  "DartModuleCompilerKernel", "DartModuleCompilerSnapshot", "DartTestRunnerSnapshot",
                  "DartOutlineStable", "DartKernelBig"):
            self.assertIn(m, ta.KERNEL)

    def test_T_0098_groups_cover_the_big_pools(self):
        self.assertIn("DartKernelBig", edits.GROUPS["K"])
        self.assertIn("DartAnalyzerSummaryBig", edits.GROUPS["K"])
        self.assertIn("DartAnalyzeBig", edits.GROUPS["Az"])
        for m in ("DartKernelBig", "DartOutlineStable"):
            self.assertIn(m, edits.NOT_UNDER_ANALYZE)

    def test_T_0098_outline_copy_is_hi_only(self):
        pairs = [("DartKernel", "//a:a"), ("DartOutlineStable", "//a:a"), ("DartKernel", "//b:b")]
        q = {"q": ["//a:a"]}.__getitem__
        lo = edits.resolve_terms([("K", "q")], q, pairs)
        hi = edits.resolve_terms([("K", "q")], q, pairs, hi=True)
        self.assertEqual(lo, {("DartKernel", "//a:a")})
        self.assertEqual(hi, {("DartKernel", "//a:a"), ("DartOutlineStable", "//a:a")})
        for g in edits.HI_ONLY:
            self.assertIn(g, edits.GROUPS)


if __name__ == "__main__":
    unittest.main()

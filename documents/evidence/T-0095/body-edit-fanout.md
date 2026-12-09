# T-0095: why a body edit in `mc_prelude` re-runs 323 tests, and whether the rules can cut it

**Edit E03** (an `assert` in `utility/mc_prelude/lib/src/result.dart`, a body-only change) on `e48625ee` (`rules_dart-v0.44.0` / `rules_flutter-v0.49.0`). Counts only, no disk cache: [`counts/base-E03.json`](counts/base-E03.json).

| Mnemonic | Spawns | Why |
|---|---|---|
| `DartKernel` | 2 | `mc_prelude` itself, once per test kind (Flutter module and VM module, U-0011). No dependent recompiles: the outline is unchanged |
| `DartOutlineStable` | 0 | the outline copy is an action-cache hit, as designed (plan 06 §2.2 T1) |
| `DartImportCheck`, `DartAnalyzerSummary` | 2, 2 | `mc_prelude`'s own (the summary because the aspect was still attached under `build`; T-0094 OPT 1b removes it) |
| `DartKernelLink` | 331 | every test whose closure holds `mc_prelude` re-links |
| `TestRunner` | 323 | 8 of the 331 links wrote the same `.dill` (the link keeps only modules the entry reaches), so those 8 tests stayed cached |

## What a rule change could cut
- **The 323 test runs: nothing in the rules.**
  - Each of the 323 tests' linked kernel contains `mc_prelude`'s code: the link keeps every module the entry point reaches, and these tests reach it. A body edit changes that code, so the test's input changes, and the test must run again. Bazel cannot know that a test does not execute the changed body.
  - Keying a test result on what the test can observe (coverage-guided selection) is not something Bazel offers.
  - **Dynamic loading does not help.** If each test loaded its module dills from runfiles at run time instead of one linked dill, the changed module would still be an input of every test that loads it, with the same 323 re-runs.
  - **A base dill does not help.** If `mc_prelude` lived in a base dill shared by all tests, the base would change and every test that links it would re-run.
- **The 331 links: they are already what the rules can do.** The outline cut-off stops the compiles at one library, and the link's output equality already cut 8 runs. A link is a cheap worker request (links are 0.3 % of summed spawn time in a clean test build), so even dropping all 331 links would save little.
- **The second `DartKernel` is U-0011:** one compile per test kind. It is small.

## What does cut it: the import graph
T-0094's blast-radius data for `mc_prelude`:
- the floor (tests whose closure holds the file) is 331;
- the ideal (tests whose entry imports it, transitively) is 323;
- E03 measured 323.

So Bazel already runs exactly the tests that can observe the edit, as the import graph defines them. Fewer re-runs need fewer tests whose entry imports `mc_prelude`, transitively. That is the workspace's fan-in: `mc_test_utils`, the step library and the barrels (T-0094 step 1 §2, OPT 3).

**Conclusion for T-0094:** do not chase this in the rules. The 323 is the import graph's answer; reduce the fan-in.

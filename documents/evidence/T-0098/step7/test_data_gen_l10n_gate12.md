# T-0098 step 7: `test_data = False`, `gen_l10n = False`, gate 12

## `test_data = False` on the BDD suites (done)
- Our packages are projects to rules_flutter (153 entries in `@flutter_projects//:projects.json`), so a
  `flutter_test` there gets every non-Dart file under its package's `test/` as `data` unless `test_data = False`
  (rules_flutter 0.51.0, upstream #214, our U-0010 / #196).
- No BDD source reads a file by path: no `File(`, `Directory(`, `rootBundle`, `matchesGoldenFile`, `'test/`,
  `goldens/` or `.feature'` under any `test/feature/`.
- One line in the `mc_bdd_tests` macro (`tool/bazel/defs.bzl`; `mcgen buildgen` emits `mc_bdd_tests` calls, so no
  BUILD file and no generator template changes). A caller can still pass `test_data = True`.
- `labels(data, ...)` before and after:

  | | before | after |
  |---|---|---|
  | `//feature/store/store_home:bdd_test` | 16 (fonts, 4 `.feature`, 11 golden `.png`) | 1 (fonts) |
  | `//feature/teams/teams_list:bdd_test` | 3 (fonts, 2 `.feature`) | 1 (fonts) |
  | `test/` files in the data of the 86 BDD suites | 181 | 0 |

- `test --config=ci //...`: "Executed 86 out of 504 tests: 504 tests pass" (`test-all-test_data-false.log`): the
  86 BDD suites ran again without the fixtures and pass. An edit to a golden PNG or a `.feature` file no longer
  re-runs a suite (a `.feature` edit changes the generated `_test.dart`, which is a source, anyway).

## `gen_l10n = False` (not applied: nothing to switch off)
`query 'kind("flutter_gen_l10n", //...)'` is empty: no package has an `l10n.yaml` (ADR-0019; CI gate 13 fails on
one), so rules_flutter declares no gen-l10n target, and the attribute would change nothing.

## Gate 12 (`tool/checks/T-0091-AC3_library_pubspec_data.sh`): still needed? (proposal only; not removed)
rules_flutter 0.51.0's `flutter_library` macro appends the Bazel package's own `pubspec.yaml` to `data` when the
package has one and `data` does not list it (`flutter/defs.bzl`, "the app's asset bundle reads a first-party
package's pubspec"). Gate 12 queries the attributes after the macro (`query --output=build`), so for a library in
a package that has a `pubspec.yaml` it can no longer fail. It still catches a `flutter_library` declared in a
Bazel sub-package without a `pubspec.yaml` (upstream adds nothing there, and the asset tool would skip it).
Proposal for the TL: keep it as a cheap query (seconds) or drop it; and buildgen's explicit
`data = ["pubspec.yaml"]` lines are now redundant (left as they are: removing them is a generator change with no
effect on the build).

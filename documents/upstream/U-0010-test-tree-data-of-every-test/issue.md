<!-- U-0010 · repo: Mivr/ai_rules_dart (rules_dart, rules_flutter) · kind: feature / perf · severity: S3 -->
# Every fixture under `test/` is `data` of every test of the package, with no way to narrow it

## Summary
In a project's own package, the `flutter_test` and `dart_test` macros add every non-Dart file under `test/` to the `data` of every test of the package (`project_test_files`, `rules_dart/dart/private/project_defaults.bzl` 148–174). The docstring says so: "A fixture edit reruns every test of the package." A test that names its own fixtures in `data` still gets all the others; there is no attribute or flag to turn the default off.

In a 144-package repository with BDD suites generated from `.feature` files under `test/feature/`, one `.feature` edit re-runs 7 tests where 1 can read the file. One app `.feature` reaches all 15 tests of the app package.

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: one Flutter package `p` with three tests. `a_test` reads `test/fixtures/a.json`; `b_test` and `c_test` read no file. The script edits `a.json` and lists the tests whose run executed:

```
== as the rules lay it out (every test/ fixture is data of every test of the package)
  tests run: 3  //p:a_test //p:b_test //p:c_test
== workaround: the fixture in a Bazel package of its own, named by the test that reads it
  tests run: 1  //p:a_test
```

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| edit a fixture one test reads | tests re-run | 1 | every test of the package (3 here) |
| a `.feature` edit in a package with 7 tests (downstream) | tests re-run | 1 | 7 |

## Analysis
- **Why it is like this.** `flutter test` and `dart test` let a test read any file of its project by a relative path. The default makes those reads work under Bazel without listing anything, and it is right as a default.
- **Why it widens re-runs.**
  - Every file it adds is an input of every test's run action.
  - `add_project_files` only skips files the target already names; a target cannot drop the rest.
  - A related widening, not this report: a library's `pubspec.yaml` is in its `data` (the asset tool needs it), so it is in the runfiles of every test that reaches the library. Downstream, one package's pubspec reaches 308 tests.
- **The only workaround today** is a Bazel package boundary. A `BUILD.bazel` under `test/fixtures/` takes those files out of the package glob, and the test that reads them names them in `data` (the second half of the repro). That breaks any glob in the package's BUILD that reaches into the subdirectory. Downstream, the generated BDD suites keep their `.feature` files and generated tests in `test/feature/`, so the workaround means a BUILD file and a macro change per package.

## Proposed change
Changelog: `test_data = False` leaves the package's `test/` fixtures out of a test's `data`

An opt-out per target, or a per-package or per-repository setting. Two possible shapes:
- an attribute the macro reads and drops (`test_data = False`): the test's `data` is then what the target names, plus `pubspec.yaml` as today;
- a fixture glob per test (`test_data = ["test/fixtures/a/**"]`), with the default staying "everything under `test/`".

No patch is attached: the macro code is small, but the choice of shape is the maintainers'.

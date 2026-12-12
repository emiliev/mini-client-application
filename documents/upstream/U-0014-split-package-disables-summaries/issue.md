# A package split across targets turns off summary analysis for everything that uses it

## What happens
A package whose libraries are split into one `dart_library` per library (the same
`package_name` on each, so that a dependent depends only on the libraries it imports) is analyzed
against summaries as far as its own targets go. But a target that reaches two or more of its
targets is analyzed by `dart_analyze` over the staged sources of its **whole closure**: every pub
package and every workspace library, with only the SDK summary. With the same two libraries in one
target, the dependent is analyzed against 51 summaries and stages its own file only.

`repro/run.sh` (Bazel 9.3.0, `rules_dart-v0.44.0`, Dart 3.13.5; `bazel aquery`, nothing built):

```
target                    pub .dart  workspace .dart   .sum
//app:uses_split_test          1429                3      1
//app:uses_whole_test             0                1     51
//kit:kit_a                       0                1      1
//kit:kit_b                       0                2      1
```

`kit` is one package in two targets, `kit_a` (`lib/a.dart`) and `kit_b` (`lib/b.dart`, which
imports `a.dart`); `whole` holds both files. `uses_split_test` depends on `kit_b`,
`uses_whole_test` on `whole`.

## Why it matters
Splitting a shared test-utility package along its seams is what makes test builds incremental: a
test depends only on what it imports, and an edit to one helper re-runs only its importers. In a
Flutter workspace of 144 packages (717 analyzed targets) we split two such packages (a test
harness of 12 libraries, a BDD step library of 45). Since then, **268 of the 717 `DartAnalyze`
actions run in source mode** (every Flutter test, every step), staging up to 5,335 `.dart` files
each (the Flutter framework, sky_engine and 3,037 workspace files for an app test), and they take
**97 % of the `DartAnalyze` time of a clean lint build** (4,278 of 4,414 s of action time); the
449 summary-mode actions take the rest. They are also the critical path: one app test's analysis
is 40 to 70 s. And because a source-mode action reads its closure's sources, a body edit in any
library it reaches re-runs it: a body edit in one feature's bloc re-analyzes 18 tests that a
summary would have cut off.

## Where it may come from
`_summaries_ready` (`dart/private/dart_analyze_aspect.bzl`) returns False when
`_collect_covered` cannot account for every package of the closure, and a package split across
targets is never covered as a whole by one summary provider. The split targets' own summaries
(`kit_a` and `kit_b` each have one: their actions stage their own files) would together cover the
package; a dependent could be given all of them.

## Expected
`//app:uses_split_test` analyzed against summaries, as `//app:uses_whole_test` is.

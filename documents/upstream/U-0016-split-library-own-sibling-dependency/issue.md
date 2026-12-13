# `analyzer_split_summaries`: a split library that depends on a sibling is analyzed from source

Follow-up to #237, #283, #292 and their fixes #242, #291 and #295 (`//dart:analyzer_split_summaries`).

## What happens
With the flag on, every library target of a package split across targets now builds a summary, and its dependents
are analyzed against summaries, diamonds included. Thank you for the quick fixes. What is left is the
`DartAnalyze` action of a split library target **itself** when it depends on a sibling, another target of its own
package. It still runs in source mode and stages the sources of its whole closure, pub packages included.

`repro/run.sh` (Bazel 9.3.0, `rules_dart` at upstream `main` `e92518c8`, flag on, Dart 3.13.5; `bazel aquery`,
nothing built):

```
target                    pub .dart  workspace .dart   .sum
//app:uses_b_test                 0                1     52
//kit:kit_a                       0                1     50
//kit:kit_b                    1429                2      1
```

`kit` is one package in two targets. `kit_a` (`lib/a.dart`, imports `package:test`) is analyzed against
summaries. `kit_b` (`lib/b.dart`, imports `a.dart`, depends on `kit_a`) stages 1,429 pub `.dart` files with
only the SDK summary. Its dependent `uses_b_test` is analyzed against summaries.

## Why it matters
In the workspace that reported #237, the two split test-support packages have 65 library targets. With #242, #291
and #295 backported and the flag on, 13 of 721 `DartAnalyze` actions of a clean lint build still run in source
mode: the split libraries with a sibling dependency, each staging about 1,600 Flutter and pub files. Before the
fixes, 268 actions ran in source mode. These 13 actions are now 45 % of the analysis action time of a clean build.
After a body edit in a widely used library, they are 11 of the 12 analyses that re-run and 99.9 % of their action
time. The edit falls in the test-support package's closure, so each of these targets re-analyzes its
whole closure from source.

## Where it may come from
`_summaries_ready` in `dart/private/dart_analyze_aspect.bzl` returns False when a dependency's summary covers the
target's own package (`_own_keys_conflict`: "A package split across targets is analyzed from source when the target
stages `lib/` files of a covered package"). With `analyzer_split_summaries`, the dependency's summary of the package
holds only that sibling's libraries (`a.dart`), and the target stages only its own (`b.dart`). As in the summary
action since #242, the two sets are disjoint. The target could then be analyzed against the sibling's summary
plus its own sources.

## Expected
`//kit:kit_b` analyzed against summaries (no pub `.dart` inputs), as `//kit:kit_a` and `//app:uses_b_test` are.

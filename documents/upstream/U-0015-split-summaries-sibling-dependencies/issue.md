# `analyzer_split_summaries`: a target with two dependencies in one split package still has no summary

Follow-up to #237, after #242 (`//dart:analyzer_split_summaries`).

## What happens
With the flag on, a target that adds a library to a package split across targets gets a summary when it depends
on **one** target of that package (the case #242's tests cover). A target that depends on **two** targets of the
package still gets none, and everything that depends on it is analyzed from the staged sources of its whole closure.

`repro/run.sh` (Bazel 9.3.0, `rules_dart` at upstream `main` `24f61a7d`, the merge of #242, flag on, Dart 3.13.5;
`bazel aquery`, nothing built):

```
target                    pub .dart  workspace .dart   .sum
//app:uses_b_test                 0                1     52
//app:uses_c_test              1429                4      1
//kit:kit_a                       0                1      1
//kit:kit_b                       0                2      1
//kit:kit_c                       0                3      1
```

`kit` is one package in three targets: `kit_a` (`lib/a.dart`), `kit_b` (`lib/b.dart`, depends on `kit_a`) and
`kit_c` (`lib/c.dart`, imports both, depends on `kit_a` and `kit_b`). `uses_b_test` depends on `kit_b` and is
analyzed against summaries; `uses_c_test` depends on `kit_c` and stages 1,429 pub `.dart` files with only the SDK
summary.

## Why it matters
A split package's libraries depend on each other: in the workspace that reported #237, the test session helper
imports four other libraries of its package. Of the 65 library targets of its two split packages, 14 still have
no summary with the flag on (every one that depends on two or more siblings), and nearly every Flutter test depends
on one of them, so the analysis stays in source mode where #242 was meant to end it.

## Where it may come from
`_summary_sibling_conflicts` (`dart/private/dart_analyzer_summary.bzl`) marks a package `conflict:` when two
dependencies carry different file maps for it. `kit_a`'s map of `kit` is `{a.dart}` and `kit_b`'s is
`{a.dart, b.dart}`: different, although one contains the other and neither defines a library the other defines
differently. With `analyzer_split_summaries`, maps that agree on every file they share (here: a subset) could be
merged instead of marked.

## Expected
`//kit:kit_c` summarized and `//app:uses_c_test` analyzed against summaries, as `//app:uses_b_test` is.

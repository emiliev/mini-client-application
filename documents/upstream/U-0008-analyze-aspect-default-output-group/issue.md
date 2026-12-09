# `dart_analyze` builds the closure's analyzer summaries whenever it is attached, even when no analysis is requested

## Summary
The `dart_analyze` aspect returns the analyzer summaries of the target's closure in its **`default` output group**. Bazel builds an aspect's `default` group for every top-level target the aspect is applied to. So with `--aspects=@rules_dart//dart:analyze.bzl%dart_analyze` on a command line or in a `.bazelrc`, every `bazel build` or `bazel test` builds a `DartAnalyzerSummary` per library of the closure, plus the SDK summaries. It does so even when neither `dart_analyze` nor `dart_format` is requested, and nothing reads them.

In a 144-package Flutter repository whose `.bazelrc` attached the aspect to every `build` (with the output groups only under a lint config), a clean `bazel test //...` ran 281 `DartAnalyzerSummary` and 4 `DartAnalyzerSdkSummary` spawns that no compile, link, import check or test read. That was 285 of 3,878 spawns, and about 6 % of the summed spawn time (relative only).

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), Bazel 9.3.0, Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh` writes a pure-Dart workspace pinned to the release archive, with no pub packages: a chain of 8 `dart_library` targets and a `dart_binary`. It counts the spawns of three builds, each on a fresh output base with no disk cache:

```
== spawns per build (fresh output base each, no disk cache)
  A_aspect_no_groups           DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=0 (all spawns 51)
  B_no_aspect                  DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
  C_aspect_dart_analyze        DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=9 (all spawns 60)
```

- **A** attaches the aspect and requests no output group: 11 spawns more than B, none of them read.
- **C** is the lint case: the analysis reads the summaries there.

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| `build --aspects=…dart_analyze //...`, no output group | `DartAnalyzerSummary` spawns | 0 (as without the aspect) | one per library, plus the SDK summary |
| `build … --output_groups=+dart_analyze` | `DartAnalyzerSummary` spawns | one per library | one per library (unchanged) |

## Analysis
- **Where** (`rules_dart-v0.44.0`):
  - `dart/private/dart_analyze_aspect.bzl` line 813: `default_outputs = closure_summary_outputs(target, ctx)`;
  - line 822, for a target with no files of its own: `return [OutputGroupInfo(default = default_outputs)]`;
  - line 898: `OutputGroupInfo(default = default_outputs, dart_fix_fixes = …, …)`.
  - `closure_summary_outputs` (`dart/private/analyze_targets.bzl` 18–36) is the target's and its closure attributes' `transitive_summaries` and `embedder_sdk_summaries`.
- **When it came in.** The `default` group was added in `bef9f255` ("fix(dart): declare worker programs and SDK runtime as action tools", 2026-10-17). Neither its message nor the docs say why. Every action that needs a summary takes it as an input: `DartAnalyze` in summary mode, the dependents' `DartAnalyzerSummary`. So requesting `dart_analyze` builds them anyway, and the `default` group adds them only where no one reads them.
- **Why users hit it.** `docs/fast-edit-loops.md` recommends putting the aspect under a `lint` config, and with that layout it does not show. But attaching the aspect once, unconditionally, is a natural layout. It avoids Bazel's "duplicate aspect" error when a lint config and a test config both add it. With that layout, every build pays for the summaries.
- **The aspect itself is also evaluated** for every target at analysis whenever it is attached. That is inherent to attaching an aspect and is not part of this report.

## Proposed change
Changelog: `dart_analyze` no longer builds analyzer summaries unless an analysis output group is requested

Rename the aspect's `default` output group to a named one, `dart_analyzer_summaries`, in the two places above, so that only a caller that asks for it builds it. The analysis keeps reading the summaries as action inputs, so `--output_groups=+dart_analyze` builds exactly what it builds today. A pull request with the change and a test accompanies this issue; dropping the group entirely would do as well.

**Workaround for users** until then: attach the aspect only under a lint config (`build:lint --aspects=…dart_analyze`, `build:lint --output_groups=+dart_analyze,+dart_format`), as `docs/fast-edit-loops.md` shows.

## Validation
- **The repro with the patch** (`PATCH=…`; the release archive has no `dart/tests/`, so the script leaves the patch's test file out):

  ```
  == spawns per build (fresh output base each, no disk cache)
    A_aspect_no_groups           DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
    B_no_aspect                  DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
    C_aspect_dart_analyze        DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=9 (all spawns 60)
  ```
- **Fork tests:** the new `//dart/tests:analyze_summary_group_test` fails on the release and passes with the change; `//dart/tests:all` passes (473).
- **Downstream,** the workaround alone took the 285 summary spawns out of `bazel test //...`.

### `consumer.bazelrc`: `test --@rules_dart//dart:analyzer_fix_outputs=false` discards the analysis cache on every `build` ↔ `test` switch

**Version:** `rules_dart-v1.1.0`, Bazel 9.3.0, macOS arm64.

`dart/consumer.bazelrc` (1.1.0) recommends

```
test --@rules_dart//dart:analyzer_fix_outputs=false
```

A Starlark flag set only under `test` is a build option on which `build` and `test` disagree. So a consumer who
copies the preset loses Bazel's whole in-memory analysis cache every time they switch between `bazel build` and
`bazel test`, even with no aspect attached and nothing to rebuild:

```
WARNING: Build option --@@ai_rules_dart+//dart:analyzer_fix_outputs has changed, discarding analysis cache (this can be expensive, see https://bazel.build/advanced/performance/iteration-speed).
```

The outputs are still shared (the configuration is the same, no action re-runs), so the cost is one full
re-analysis of the requested targets per switch. That is the common developer loop (`build`, then `test`, then
`build --config=<lint>`), and in a 500-test workspace the analysis phase is seconds per switch where it was
nothing. Before 1.1.0 the preset had no `test`-only Starlark flag, so `build` and `test` shared one analysis cache.

**Reproduction:** `repro/run.sh` (a workspace with one `dart_library`, the release's `dart/consumer.bazelrc`
copied verbatim, then `build`, `test`, `build`; then the same with the line under `common`). Output on 2026-12-19:
see `README.md`.

**Suggestion:** set it under `common` (or `build`, which `test` inherits) in the preset. The flag only gates the
eager `dart_fix` declarations, which the `dart_fix` rule turns on for its own targets by transition, so a
workspace that does not ask for the `dart_fix_*` output groups loses nothing in `build` either, and the
analysis-heap saving the comment describes applies to `build --aspects=…dart_analyze` too (a lint build declares
one `DartFix` action per analysed target: 722 in our workspace). If `build` must keep the eager declarations
by default, the preset could say so and name the cost of the `test`-only form.

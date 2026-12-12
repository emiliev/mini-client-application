# `dart_analyze` ignores `analyzer: exclude:` that comes from an included options file

## What happens
A workspace's `analysis_options.yaml` includes a shared ruleset by `package:` URI (the usual
`include: package:lints/recommended.yaml` shape), and the shared file excludes generated code:

```yaml
# lints/lib/analysis_options.yaml
analyzer:
  exclude:
    - "**/*.g.dart"
linter:
  rules:
    - always_declare_return_types
```

`dart analyze` honours the exclude: a lint in `lib/a.g.dart` (a part of `lib/a.dart`) is not
reported. The `dart_analyze` aspect reports it and fails the build:

```
== bazel build //a (the dart_analyze aspect)
exit 1
   info - a/lib/a.g.dart:3:1 - The function 'generated' should have a return type but doesn't. ... - always_declare_return_types
   info - a/lib/b_part.dart:3:1 - The function 'handWritten' should have a return type but doesn't. ... - always_declare_return_types
== dart analyze a (the SDK, same options)
exit 1
   info - lib/b_part.dart:3:1 - The function 'handWritten' should have a return type but doesn't. ... - always_declare_return_types
```

With the same `exclude:` written directly in the workspace's own `analysis_options.yaml` (no
include), the aspect honours it and reports only `b_part.dart`.

## Why it matters
Committed generated code (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, gen-l10n output) is
commonly excluded through the shared ruleset. Under the aspect it is checked anyway, so a generator
update that emits one lint-level construct fails the lint build while `dart analyze` and the IDE
stay quiet. It also makes the two checks disagree, which matters to a repository that wants the
aspect to replace `dart analyze` as its one analysis gate.

## Reproduction
`repro/run.sh` (Bazel 9.3.0, `rules_dart-v0.44.0`, Dart 3.13.5): one library with two parts, the
excluded `a.g.dart` and the control `b_part.dart`, each with one `always_declare_return_types`
lint; the shared options in a package `lints` listed in the `dart_analysis_options`' `deps`. It
runs the aspect over `//a`, then `dart analyze a`, and prints both.

## Where it may come from
`stage_config_project` (`dart/private/analyze_targets.bzl`) writes a wrapper
`analysis_options.yaml` at the staged project root, with its own `exclude:` of everything staged
that is not the target's own; the user's options sit below it under `src/`. The analyzer takes a
context root's excludes from that root's options file; an `exclude:` in a nested options file
appears to be honoured when it is written there, but not when it arrives through that file's
`include:` of a package. A fix could merge the governing options files' effective excludes
(include chain resolved) into the wrapper's list, rewritten under `src/`, or filter the findings by
them as `_analyzedPaths` does for the staged tree.

## Expected
The aspect reports what `dart analyze` reports for the same options: nothing in `a.g.dart`.

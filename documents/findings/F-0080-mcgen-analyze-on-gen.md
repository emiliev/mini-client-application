# F-0080: `mcgen gen` analyses what it generates (P-129)

Task [T-0080](../tasks/T-0080-mcgen-analyze-on-gen.md). Code: `tool/mcgen/lib/src/analyze/` (`analyze.dart`, `stubs.dart`, `roles.dart`), the step in `cli.dart`.

## What it does
After `gen` has written a module, it runs `dart analyze` (the pinned SDK) on it with `mc_analysis`. It is **on by default** for non-exemplar modules, off with `--no-analyze`, and never runs under `--check` (`gen --check --analyze` is refused: `--check` writes nothing, so the files on disk are the last gen's, not the render; exemplars are hand code and stay `--check`-only; ejected modules are skipped). All modules of one `gen` run share one analyzer run. An error is printed as `<module>: <file>:<line>:<col>: error <code>: <message> [spec: <role>]`, then a line pointing at the module's `mcgen.yaml` ("a spec that lints clean generated code that does not compile ... `mcgen spec lint` is missing a rule"; the wording follows the severity: the Bazel lint gate runs `dart analyze --fatal-infos` (ai_rules_dart `dart_analyze_aspect.bzl`), so infos and warnings fail it too, and the note says so instead of "does not compile"), and `gen` exits 1. Only managed files and files written in this run are reported; generated suffixes are not.

## Why an overlay, not the package
A freshly generated module cannot be analysed where it is. Its freezed/json/retrofit parts and its gen-l10n class do not exist (they are Bazel outputs, never committed), and its pubspec is a workspace member. Filtering the "missing part" errors out would hide the real ones. So the analysis builds, per module, an overlay under `.dart_tool/mcgen_analyze/<module>/`:

- the module's sources, a pubspec without `resolution: workspace` and with the generators as dev dependencies, the root `analysis_options.yaml` (`mc_analysis`), a merged `package_config.json` (root's packages with absolute paths, plus `tool/build_runner_overlay`'s packages), a synthesised `package_graph.json` and `pubspec.lock`;
- the **stock** generators (freezed, json_serializable, retrofit_generator), run with `dart --packages=... build_runner build` (not `dart run`, which resolves over the network);
- stand-ins with the signatures of what no stock generator writes here: injectable's `init` extension, `mcgen wire`'s `flow_scope.dart`, and the gen-l10n class (from `l10n.yaml` and the ARBs: getters, methods with typed parameters in order of first use);
- overlays of the first-party packages the module depends on whose own generated code is missing from the tree (`mc_paging`, `mc_api_client`, `mc_l10n_core`), built once and kept in `_deps/`.

A generator that fails on the module (freezed rejects a non-nullable field with no default) is reported as `generator_failed` with the file named in the generator's own output and the role; the cascade of analyzer errors of that module is suppressed.

Nothing is written outside `.dart_tool/`. Running it needs the repo's `pub get` (the resolved workspace); without it `gen` prints a note and skips the step. Lockfiles are unchanged.

## Cost (this machine, Apple silicon, warm Dart/pub caches)
| Case | Time |
|---|---|
| Module unchanged since the last analysis (stamp of its sources and the package config matches: generators skipped) | 3-4 s |
| One module changed (generators run again; the compiled build script is shared across modules) | 14-17 s |
| A new module (e.g. each test's throwaway module) | 16-35 s (generators 14-32 s, analyzer 2-7 s) |
| The very first run on a clean `.dart_tool/mcgen_analyze` (compiles the build script, builds `_deps/`) | 35-43 s |
| Probe scripts (T-0069 ld 24 s, T-0072 sc 114 s, T-0073 sr 47 s, T-0075 fw 134 s, T-0076 db 104 s, T-0077 st 18 s), with analysis on, whole scripts including Bazel | all exit 0 |

Most of a new module's cost is build_runner (freezed). It is not "a few seconds"; it is seconds when nothing changed and 15-35 s on a new module. `--no-analyze` is there for callers that run Bazel lint themselves (the probe scripts accept the cost as it is). Batching helps: build_runner runs per module in parallel, and the analyzer once.

## Gotchas found on the way
- `dart run build_runner` tries a network `pub get`: run `dart --packages=<merged config> build_runner.dart build`. build_runner also needs a `pubspec.lock` and `.dart_tool/package_graph.json`; both are synthesised.
- A `package_config.json` `rootUri` is relative to the file; merging configs from two places needs absolute `Uri.file` paths.
- The analyzer reports resolved paths: if `.dart_tool/mcgen_analyze` is a symlink (the tests' temp roots), resolve it before mapping issues to modules, or every issue is dropped silently.
- Two analyses on one root share `_deps/` and the build script: take a lock (`.dart_tool/mcgen_analyze/.lock`, an exclusively created file holding its owner's pid, so it holds across processes and isolates; POSIX `flock` does not hold between isolates of one process). A lock whose pid is dead is taken over; a live owner is waited for with a note; an error other than "exists" is rethrown.
- The gen-l10n stand-in follows `gen_l10n_types.dart` (`Message`): parameters in `@key.placeholders` declaration order, then the placeholders the message uses undeclared, sorted by name (`num` for a plural, `String` for a select, `Object` otherwise).
- A dependency overlay whose generators fail is reported against that dependency (`dependency_generator_failed`, an environment problem), and the modules keep their own diagnostics. The generator stamp includes a digest of the sources of the first-party packages the module depends on, so a changed DTO elsewhere regenerates `.g.dart`.
- A module name whose later `_segment` parses as a locale (`zz_an_sc` = `sc_DE`...) trips the core `l10n-name` lint (F-0066); the tests use names like `zzansdet`.
- Tests that scan the repo (`buildgen --check`, `wire --check`) must not see a throwaway module: the analyze tests build a temp root that borrows the repo's resolved workspace (absolute `rootUri`s, `utility/` linked) and the shared overlay cache.

## Regression corpus
- **Lint now catches it** (`tool/mcgen/test/corpus_test.dart`, 7 cases, each asserting exit 1, the lint message, and that no analysis ran): T-0072 (missing entity, a DTO that is not one, a navigator without `requestSignIn`), T-0075 (a required flow state field no expression sets), T-0077 (a flow state field with no default, `requestSignIn` returning `void`, a choice listed twice). The rest of the review-round cases already have their own lint tests in `section_detail_review_test.dart`, `settings_test.dart`, `form_wizard_test.dart`, `search_test.dart`, `dashboard_test.dart`.
- **Lint switched off** (a test double, `UnlintedArchetype`, whose `lint` returns nothing; only the analyzer can catch them): section_detail (`requestSignIn` missing: `undefined_method` in the favourite bloc, role `options...`), settings (a flow state field with no default: `missing_required_argument` in the flow; a string the page reads that the ARB lacks: `undefined_getter` on the l10n class), form_wizard (a required flow state field no expression sets: freezed `generator_failed` on the flow state file). Each also has its lint-on counterpart.
- Unit tests of `roleOf` and of the gen-l10n stand-in.

Not turned into tests: review findings that were behaviour (not "does not compile") of T-0073, T-0076 and T-0078, or that lint did not see but whose case the generators now handle by construction. T-0078 (IX) specs analyse clean (`zz_ix_timed`, `zz_ix_untimed`, 3.8 s and 42.7 s).

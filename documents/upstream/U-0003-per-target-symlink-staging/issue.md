<!-- U-0003 · repo: Mivr/ai_rules_dart · kind: perf · severity: S3 -->
# `dart_analyze` links every external package file once per analysed target: 80 % of a large graph

## Summary
In a 69-package Flutter app, `build --aspects=…dart_analyze --output_groups=+dart_analyze,+dart_format //...` creates **727,495 actions, 709,739 of them `Symlink`**.
- **The largest family is `dart_analyze`'s external-package staging:** each analysed target links every file of every external package in its closure into `<target>.dart_analyze.extpkgs/<pkg>/…`, one action per file. That is 560,691 links for 86 packages with only 4,721 distinct files. One Flutter test carries 2,280.
- **These actions are created even when they never run.** In summary mode (the default) the only consumer of the full-closure project is `DartFix`.
- **They inflate the analysis graph and the server heap:**
  - 546 MB used after GC, against 372 MB without them;
  - analysis after a server restart (8.1 s in our measurements).
- **The count grows as analysed targets × closure files.**

## Versions
ai_rules_dart v0.28.3 (`e7163aab8f9171f54693cd1b99feb7d3cee9602d`), ai_rules_flutter v0.30.2
(`876e263d65ca3eb33e4b05f9b0dc55affc5b3887`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13,
macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh` writes a workspace pinned to the tags above with N Flutter libraries over `flutter` and `intl`. For each N it prints the analysis-time action graph:

| N | actions | `Symlink` | extpkgs links |
|---|---|---|---|
| 1 | 1,502 | 1,483 | 1,480 |
| 2 | 3,004 | 2,966 | 2,960 |
| 4 | 6,008 | 5,932 | 5,920 |
| 8 | 12,016 | 11,864 | 11,840 |

With the patch below (`PATCH=…`), the extpkgs links are 0 at every N, and N = 8 creates 192 actions.

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| N analysed Flutter libraries over the same pub closure | extpkgs links | one staging of each package, whatever N is (the `project_staging.bzl` docstring: "nothing is copied per analyzed target") | 1,480 × N |
| lint `//...`, 69 packages | created actions | about 170k | 727,495 |

## Analysis
- **Where the links are declared.** `dart/private/project_staging.bzl` `_stage_external_links` declares one `ctx.actions.symlink` per file of an external package. The call chain is:
  - `_stage_external`;
  - `stage_dart_project(copy_external = False)`;
  - `analyze_targets.bzl` `stage_config_project`;
  - `dart_analyze_aspect.bzl` `_analyze_stage_all`.

  `_analyze_stage_all` stages the full closure for every analysed target, including targets tagged `no-dart-analyze`, because `DartFix` reads it.
- **Why they are per target.**
  - An aspect may declare outputs only in its own target's package, and the project is named for the target.
  - Since `f7a0b7c1` ("stage all from-source and uncovered dependency package roots"), no `package_config.json` rootUri may point at `external/<repo>`, so that an unsandboxed action cannot read undeclared files there.
  - Each target therefore links its own copy of every file.
  - `external_package_placement`, which decided when a package could be referenced in place, is now called only by its unit tests. The module docstring's "direct" mode describes code that no longer exists.
- **No package counts as "split".** Plain pub packages (`intl`, `dio`, `async`) are linked like every other package, because nothing is referenced in place any more.
- **What it costs.**
  - In summary mode only the `DartFix` action reads the full project, and neither `--output_groups=+dart_analyze,+dart_format` nor `bazel test` requests fixes. So these links are pure analysis cost: graph size, heap, and analysis after a restart.
  - The warm null build is barely affected, because Bazel re-checks only executed actions.
- **The executed hot spot is a sibling family:** `dart_codegen`'s `pkg_roots` (`common.bzl` `synth_package_config`, one link per file per codegen action). It is 86,850 of the 110,919 actions a clean lint build executes in the same app.

## Proposed change
Changelog: the analyzer stages each external package once per build instead of once per analysed target

- **A new aspect, `dart_analyze_package_staging`** (`dart/private/analyze_pkg_staging.bzl`):
  - required by `dart_analyze`;
  - propagates along `deps`, `library` and `_sky_engine`, as `dart_analyzer_summary` does;
  - on each external library, copies the files of each package it owns into one tree artifact, `<library>.dart_analyze_pkg/<pkg>`, with `assemble_source_dir` and the same repo-relative layout as `copy_external = True`;
  - returns the records (package, tree, root, sorted exec paths) as a depset.
- **`stage_dart_project(…, shared_external = {...})`** reaches a package through a shared copy **only when the copy holds exactly the files the target would have linked**: the same exec paths, none missing, none extra (`shared_external_record`). Any other package is linked per file as before. A target therefore sees exactly the same files either way.
- **The staged-directive guard still scans the copies.** The copies' paths are written, project-relative, to `.dart_tool/shared_pkgs_manifest.txt` for a project that stages external files. `projectStagedRoots` (`dart/guard/lib/directive_guard.dart`) adds them to the scanned roots, as `<name>.extpkgs` is today.
- **Unchanged:** `dart_format` for `bazel run` (copy mode, read from runfiles) and `dart_web_application` (`link_ext_under_proj`).
- **Tests:**
  - `//dart/tests:analyze_pkg_staging_test`: exact-match rule;
  - `//dart/tests/shared_pkg_staging_fixture:all`: the copy is the owner's and holds exactly its files; no copy exists for a package outside the closure; an exact copy replaces the links and a copy missing one file is ignored; analysis, format and `dart fix` run over the shared copies;
  - four `directive_guard_test` cases.
- **Docs:** the `project_staging.bzl` docstring now says what the code does.

**Follow-up, not in this PR:** let `synth_package_config` reuse the same copies for `pkg_roots`.
- `dart_codegen`, `dart_aggregate_codegen` and `dart_sqlcodegen` attach the staging aspect to `deps`.
- A package whose staged `lib/` files equal a record's paths gets the record's root instead of per-file links.
- The digest directory is not needed for a tree artifact.

## Validation
In the 69-package app (Bazel 9.3.0, macOS, shared disk cache, separate fresh output bases):

| | Before | After |
|---|---|---|
| lint `//...` created actions (BEP) | 728,120 | 167,947 |
| lint `//...` `Symlink` actions (aquery `set(//...)`) | 700,436 | 139,745 |
| `test //...` test targets' `Symlink` actions | 493,587 | 37,037 |
| executed actions, lint / sim app / device App.framework | 110,919 / 87,837 / 84,838 | the same |
| `used-heap-size-after-gc` after restart + null build, lint / test | 546 / 495 MB | 372 / 354 MB |

- **Same output bytes and diagnostics:**
  - first-party outputs of the sim app, the device App.framework, `test //...` and lint `//...` are byte-identical (18,160 files, `.ipa` and `App.framework` included);
  - on a seeded-error tree, the diagnostics and `dart fix` outputs are identical, in summary mode and in source mode;
  - a package outside a target's closure still fails with `uri_does_not_exist`, although its shared copy exists in the same build.
- **Fork suite:** `//dart/...` fails the same 6 targets before and after (pre-existing, environment and corpus), and passes the 11 new ones.
- **Not yet run:** a timed ABBA A/B of analysis after restart and of the warm null build.

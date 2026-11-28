<!-- U-0003 · repo: Mivr/ai_rules_dart · kind: perf · severity: S3 -->
# Per-target, per-file staging symlinks are 97.6 % of all actions; a null build spends 3 to 4 s on them

## Summary
In a 69-package Flutter app, `Symlink` actions are **97.6 % of every created action**: 90,221 of
92,333 in a simulator debug build and **709,739 of 727,495** in `build --config=lint //...`. Most come
from two kinds of per-target staging:
- the `dart_analyze` aspect's project for each analysed target, which links each external package
  file one by one into `<target>.dart_analyze.extpkgs/<pkg>/…`. One test target gets 2,244 links:
  `flutter` 731, `flutter_localizations` 357, `sky_engine` 290, `intl` 290, `vector_math` 73, and so on;
- `dart_codegen`'s `pkg_roots` tree when the closure reaches Flutter: about 2,400 links per action.

A null build on a warm server has nothing to run, yet spends **3.2 to 3.8 s** in its execution phase
walking these actions; analysis takes 0.02 s. After a restart the null build is 7 to 13.5 s, and the
server retains 188 to 469 MB of heap after GC. The count grows as targets × closure files.

## Versions
ai_rules_dart v0.28.3 (`e7163aab8f9171f54693cd1b99feb7d3cee9602d`), ai_rules_flutter v0.30.2
(`876e263d65ca3eb33e4b05f9b0dc55affc5b3887`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13,
Xcode 26.2, macOS 26.x, Apple M4 Pro (14 cores, 48 GB)

## Reproduction
`bazel aquery --output=summary --output_groups=+dart_analyze 'set(//...)'` on any workspace with a
few Flutter test targets shows the `Symlink` share; `aquery 'mnemonic("Symlink", //pkg:some_test)'`
lists the `…dart_analyze.extpkgs/<pkg>/…` outputs. A standalone repro is still to be written.

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| lint `//...`, 69 packages, 247 test targets | created actions | about 18k (everything except the links) | 727,495 (709,739 `Symlink`) |
| one Flutter test target, analysis | staged links | 0 for packages that sit in one directory (the docstring's "direct" mode) | 2,244 |
| null build, warm server | wall | ≤ 1 s | 3.3 to 4.0 s, 0 spawns |

## Evidence
`evidence.md`.

## Analysis
- `dart/private/project_staging.bzl:571-587` (`_stage_external_links`) declares one `ctx.actions.symlink`
  per file of an external package. It is reached from `_stage_external` (`:589-619`) when a package
  is not copied as a tree and is not referenced in place.
- The module docstring (`:18-38`) says the `dart_analyze` aspect uses direct mode, where "nothing is
  copied per analyzed target". So the observed links mean `external_package_placement` (`:416-446`)
  treats these packages as split across directories. This needs confirming. Plain pub packages such as
  `intl`, `dio` and `async` are among them, which suggests rules_flutter's pub spokes (or its `flutter`
  package assembled from the SDK) place files in two directories.

## Proposed change
Changelog: the analyzer no longer stages a per-file copy of external packages for each analysed target

Reference packages that sit in one directory in place, as the docstring describes, and stage split
packages once per package (a shared tree artifact), not once per analysed target.

## Validation
Not yet run: the action count and null-build time before and after (ABBA), with `dart_analyze` results
identical on every target.

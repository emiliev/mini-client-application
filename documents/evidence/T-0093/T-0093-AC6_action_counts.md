# T-0093-AC6: action counts before and after (rules_dart 0.38.0 / rules_flutter 0.42.0 -> 0.44.0 / 0.49.0)

Counts only, no timings. Re-collected in the fix round on the merged tree. T-0094's OPT 1 (`28236c62`) stopped `.bazelrc` from requesting the `dart_analyze` and `dart_format` output groups under `test`. The first round's figures were an `aquery`, and `aquery` lists every registered action, aspect actions included, **whatever output groups are requested**: 11,804 before both with and without `--output_groups=+dart_analyze,+dart_format` (checked in the fix round on `f2eaacdb`). It counts the graph, not the work. The work is now counted as the executed spawns of a clean `test //...` (section 1).

## 1. `test //...`: executed spawns of a clean run (fix round; the input for T-0094)

- **Before:** a clone of `origin/main` `f2eaacdb` (old pins, T-0094 OPT 1).
- **After:** a clone of this branch at `b81d4725` (the merge of `f2eaacdb` plus fix commits 3 to 5).
- **Both:** `test --config=cold //...` on a fresh output base (no disk cache; the repository cache stays), with `--execution_log_json_file`, counted per mnemonic (`scripts/fix1/spawns.py`). 0 cache hits in both. 500 of 500 pass in both.

Raw: `fix1/before/spawns-test-clean.txt`, `fix1/after/spawns-test-clean.txt` (with the output-name suffixes per mnemonic); per label and configuration: `fix1/spawns-by-label.txt`.

| Mnemonic | Before | After | Change |
|---|---|---|---|
| **total** | **3,662** | **4,049** | +387 |
| DartKernel | 792 | 844 | +52 |
| DartImportCheck | 680 | 680 |  |
| DartKernelLink | 504 | 508 | +4 |
| TestRunner | 500 | 500 |  |
| FlutterAssets | 343 | 343 |  |
| FlutterExtractLibraryTags | 343 | 343 |  |
| DartOutlineStable | 0 | 328 | +328 |
| DartAnalyzerSummary | 305 | 305 |  |
| Genrule | 177 | 177 |  |
| DartCompile | 9 | 10 | +1 |
| DartAnalyzerSdkSummary | 4 | 4 |  |
| DartLinkCheck | 0 | 2 | +2 |
| DartModuleCompilerKernel | 1 | 1 |  |
| DartModuleCompilerSnapshot | 1 | 1 |  |
| DartTestRunnerSnapshot | 1 | 1 |  |
| FlutterAssetsToolKernel | 1 | 1 |  |
| FlutterAssetsToolSnapshot | 1 | 1 |  |

**Where the +387 come from** (`fix1/spawns-by-label.txt`):
- **+328 `DartOutlineStable`** (209 Flutter-test configuration, 92 pure-Dart `-ST`, 27 exec): one outline copy per library module compiled (`1862e576`, `498d29dc`; plan 06 §2.2 T1).
- **+52 `DartKernel`, +4 `DartKernelLink`, +2 `DartLinkCheck`, +1 `DartCompile`:** every `dart_binary` in `exe` or `aot-snapshot` mode now links from module kernels (`b3f9bdb3`, breaking; plan 06 row 28). `test //...` builds every target of `//...`, so:
  - our `//tool/mc_arch_check:bin` and `//tool/l10n_check:bin` compile 22 more module kernels in the target configuration (18 of their pub closure: analyzer, `_fe_analyzer_shared`, yaml, ...; their own library and entry module, 2 each), then link (+2 `DartKernelLink`) and run the mirrors check (+2 `DartLinkCheck`);
  - the rules' test runners (`@rules_dart//dart/private/tools:test_runner`, `@rules_flutter//flutter/private/tools:flutter_test_runner`) and the new check's own tool (`@rules_dart//dart/private/tools:link_check`, never prebuilt: not in `PREBUILT_TOOLS`) compile 30 module kernels in the exec configuration (26 of their pub closures, `@rules_dart//dart/runfiles`, and one each for the three tools) and link (+2 `DartKernelLink`); `link_check` itself is one `DartCompile` (AOT).
- **Not changed:** `DartAnalyzerSummary` 305, `DartImportCheck` 680, the per-test actions (`TestRunner`, `FlutterAssets`, `FlutterExtractLibraryTags`).
- The **analyzer summaries** (305) still run in a test build without the analysis output groups, with the new pins as with the old (T-0094's candidate 11; re-checked here: unchanged).

## 2. The configured graph (`aquery`), first round

The same with or without the output groups (see above). Before is `8da1b00d` (the first round), equal to `f2eaacdb` here: 11,804 actions both.

### `test //...`

`aquery 'deps(tests(//...))'` (the first round passed `--output_groups=+dart_analyze,+dart_format`, which does not change an `aquery`)

| Mnemonic | Before | After | Change |
|---|---|---|---|
| **total** | **11804** | **12238** | +434 |
| FileWrite | 3932 | 3931 | -1 |
| DartKernel | 934 | 937 | +3 |
| DartImportCheck | 683 | 684 | +1 |
| DartFix | 646 | 646 |  |
| DartAnalyze | 645 | 645 |  |
| RepoMappingManifest | 519 | 520 | +1 |
| RunfilesTree | 519 | 520 | +1 |
| SourceSymlinkManifest | 519 | 520 | +1 |
| ExecutableSymlink | 507 | 507 |  |
| DartKernelLink | 504 | 506 | +2 |
| TestRunner | 500 | 500 |  |
| DartFormat | 474 | 474 |  |
| DartOutlineStable | 0 | 421 | +421 |
| Symlink | 343 | 345 | +2 |
| FlutterAssets | 343 | 343 |  |
| FlutterExtractLibraryTags | 343 | 343 |  |
| DartAnalyzerSummary | 281 | 281 |  |
| Genrule | 86 | 86 |  |
| DartCompile | 10 | 11 | +1 |
| DartPatchSnapshot | 5 | 5 |  |
| DartAnalyzerSdkSummary | 2 | 2 |  |
| DartLinkCheck | 0 | 2 | +2 |
| DartModuleCompilerKernel | 2 | 2 |  |
| DartModuleCompilerSnapshot | 2 | 2 |  |
| FlutterAssetsToolKernel | 2 | 2 |  |
| FlutterAssetsToolSnapshot | 2 | 2 |  |
| DartTestRunnerSnapshot | 1 | 1 |  |

### The app build

`aquery --config=sim 'deps(//app/mini_client:mini_client_ios)'`

| Mnemonic | Before | After | Change |
|---|---|---|---|
| **total** | **1657** | **1971** | +314 |
| DartKernel | 315 | 317 | +2 |
| CppCompile | 308 | 308 |  |
| DartOutlineStable | 0 | 302 | +302 |
| SwiftPrecompileCModule | 292 | 292 |  |
| DartImportCheck | 145 | 146 | +1 |
| CppModuleMap | 116 | 116 |  |
| RepoMappingManifest | 63 | 64 | +1 |
| TemplateExpand | 62 | 62 |  |
| FileWrite | 54 | 55 | +1 |
| CppArchive | 51 | 51 |  |
| RunfilesTree | 48 | 49 | +1 |
| SourceSymlinkManifest | 48 | 49 | +1 |
| PyCompile | 35 | 35 |  |
| ExecutableSymlink | 18 | 18 |  |
| PythonZipper | 15 | 15 |  |
| DartCompile | 11 | 12 | +1 |
| Genrule | 11 | 11 |  |
| Symlink | 8 | 10 | +2 |
| DartPatchSnapshot | 7 | 7 |  |
| SwiftCompileModuleInterface | 7 | 7 |  |
| TranslateBuildInfo | 6 | 6 |  |
| DartKernelLink | 1 | 2 | +1 |
| DartModuleCompilerKernel | 2 | 2 |  |
| DartModuleCompilerSnapshot | 2 | 2 |  |
| FlutterAssetsToolKernel | 2 | 2 |  |
| FlutterAssetsToolSnapshot | 2 | 2 |  |
| ImportedDynamicFrameworkProcessor | 2 | 2 |  |
| StoryboardCompile | 2 | 2 |  |
| StoryboardLink | 2 | 2 |  |
| Action | 1 | 1 |  |
| AppleBundleVersion | 1 | 1 |  |
| AssetCatalogCompile | 1 | 1 |  |
| BundleApp | 1 | 1 |  |
| CcStrip | 1 | 1 |  |
| CompileRootInfoPlist | 1 | 1 |  |
| CppLink | 1 | 1 |  |
| CreateCombinedDossierZip | 1 | 1 |  |
| DartLinkCheck | 0 | 1 | +1 |
| FlutterAssets | 1 | 1 |  |
| FlutterIOSDebugAssets | 1 | 1 |  |
| FlutterIOSStubDylib | 1 | 1 |  |
| FlutterPlistMerge | 1 | 1 |  |
| GenerateCodesigningDossier | 1 | 1 |  |
| ObjcLink | 1 | 1 |  |
| ProcessAndSign | 1 | 1 |  |
| ProcessDEREntitlements | 1 | 1 |  |
| ProcessEntitlementsFiles | 1 | 1 |  |
| ProcessSimulatorEntitlementsFile | 1 | 1 |  |
| SolibSymlink | 1 | 1 |  |
| SwiftCompile | 1 | 1 |  |
| SwiftDumpAST | 1 | 1 |  |
| SwiftStdlibCopy | 1 | 1 |  |

### Kernel-family actions in `deps(tests(//...))`, by configuration (for T-0094)

Configuration names are shortened: `-ST` stands for the transitioned configuration of the pure-Dart tests (`darwin_arm64-fastbuild-ST-<hash>`, the same hash before and after).

| Mnemonic | Configuration | Before | After |
|---|---|---|---|
| DartKernel | darwin_arm64-fastbuild | 577 | 577 |
| DartKernel | darwin_arm64-fastbuild-ST | 252 | 252 |
| DartKernel | darwin_arm64-opt-exec | 55 | 58 |
| DartKernel | darwin_arm64-opt-exec-ST | 50 | 50 |
| DartKernelLink | darwin_arm64-fastbuild | 344 | 344 |
| DartKernelLink | darwin_arm64-fastbuild-ST | 160 | 160 |
| DartKernelLink | darwin_arm64-opt-exec | 0 | 2 |
| DartModuleCompilerKernel | darwin_arm64-opt-exec | 1 | 1 |
| DartModuleCompilerKernel | darwin_arm64-opt-exec-ST | 1 | 1 |
| DartModuleCompilerSnapshot | darwin_arm64-opt-exec | 1 | 1 |
| DartModuleCompilerSnapshot | darwin_arm64-opt-exec-ST | 1 | 1 |
| DartOutlineStable | darwin_arm64-fastbuild | 0 | 234 |
| DartOutlineStable | darwin_arm64-fastbuild-ST | 0 | 93 |
| DartOutlineStable | darwin_arm64-opt-exec | 0 | 47 |
| DartOutlineStable | darwin_arm64-opt-exec-ST | 0 | 47 |

- before: 789 labels with a `DartKernel*` module action; **71 compiled in more than one configuration**

- after: 790 labels with a `DartKernel*` module action; **71 compiled in more than one configuration**
- the set of labels compiled in more than one configuration is the same before and after

The per-action list (mnemonic, configuration, label) is `after/kernel-actions.part-*` (and `before/kernel-actions.part-*`), one file split in parts of 2,500 lines: `cat after/kernel-actions.part-* > kernel-actions.tsv`. Per test target, count its rows over `deps(<test>)`.

Which labels own the changed graph actions, and the output-name suffixes new or gone per mnemonic: `fix1/aquery-diff-test.txt`, `fix1/aquery-diff-app.txt` (fix round, `f2eaacdb` vs the branch).

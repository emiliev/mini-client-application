# T-0093-AC6: action counts, before (`8da1b00d`, rules_dart 0.38.0 / rules_flutter 0.42.0) and after (this branch, rules_dart 0.44.0 / rules_flutter 0.49.0)

The configured action graph (aquery), not executed spawns; no timings. Raw lists: `before/` and `after/`.

## `test //...` (with the dart_analyze and dart_format output groups, as `.bazelrc` sets them under `test`)

`aquery --output_groups=+dart_analyze,+dart_format 'deps(tests(//...))'`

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

## The app build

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

## Kernel-family actions in `deps(tests(//...))`, by configuration (for T-0094)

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

The per-action list (mnemonic, configuration, label) is `after/kernel-actions.tsv`; per test target, count its rows over `deps(<test>)`.

# T-0091-AC6: actions per mnemonic, before (`f6a8cf2a`, rules 0.28.3 / 0.30.2) and after (this branch, rules_dart 0.38.0 / rules_flutter 0.42.0)

Counts of the configured action graph (not executed spawns, no timings). Raw lists: `before/actions-B*.txt`, `after/actions-B*.txt`. The first round's counts on `cb301529` are in `round1-cb301529/`.

## B1: `aquery --config=sim deps(//app/mini_client:mini_client_ios)`

| Mnemonic | Before | After |
|---|---|---|
| **total** | **11241** | **1657** |
| Symlink | 9054 | 8 |
| DartKernel | 416 | 315 |
| FileWrite | 397 | 54 |
| CppCompile | 308 | 308 |
| SwiftPrecompileCModule | 292 | 292 |
| DartImportCheck | 260 | 145 |
| CppModuleMap | 116 | 116 |
| RepoMappingManifest | 60 | 63 |
| TemplateExpand | 62 | 62 |
| CppArchive | 51 | 51 |
| RunfilesTree | 45 | 48 |
| SourceSymlinkManifest | 45 | 48 |
| PyCompile | 35 | 35 |
| ExecutableSymlink | 12 | 18 |
| PythonZipper | 15 | 15 |
| DartCompile | 12 | 11 |
| Genrule | 11 | 11 |
| DartPatchSnapshot | 6 | 7 |
| SwiftCompileModuleInterface | 7 | 7 |
| TranslateBuildInfo | 6 | 6 |
| DartModuleCompilerKernel | 0 | 2 |
| DartModuleCompilerSnapshot | 0 | 2 |
| FlutterAssetsToolKernel | 0 | 2 |
| FlutterAssetsToolSnapshot | 0 | 2 |
| FlutterShaderCompile | 2 | 0 |
| ImportedDynamicFrameworkProcessor | 2 | 2 |
| StoryboardCompile | 2 | 2 |
| StoryboardLink | 2 | 2 |
| Action | 1 | 1 |
| AppleBundleVersion | 1 | 1 |
| AssetCatalogCompile | 1 | 1 |
| BundleApp | 1 | 1 |
| CcStrip | 1 | 1 |
| CompileRootInfoPlist | 1 | 1 |
| CppLink | 1 | 1 |
| CreateCombinedDossierZip | 1 | 1 |
| DartKernelLink | 1 | 1 |
| FlutterAssetBundle | 1 | 0 |
| FlutterAssets | 0 | 1 |
| FlutterIOSDebugAssets | 1 | 1 |
| FlutterIOSStubDylib | 1 | 1 |
| FlutterPlistMerge | 1 | 1 |
| GenerateCodesigningDossier | 1 | 1 |
| ObjcLink | 1 | 1 |
| ProcessAndSign | 1 | 1 |
| ProcessDEREntitlements | 1 | 1 |
| ProcessEntitlementsFiles | 1 | 1 |
| ProcessSimulatorEntitlementsFile | 1 | 1 |
| SolibSymlink | 1 | 1 |
| SwiftCompile | 1 | 1 |
| SwiftDumpAST | 1 | 1 |
| SwiftStdlibCopy | 1 | 1 |

## B2: `aquery --config=device deps(//app/mini_client:mini_client_app)`

| Mnemonic | Before | After |
|---|---|---|
| **total** | **4953** | **522** |
| Symlink | 4169 | 0 |
| DartImportCheck | 258 | 143 |
| FileWrite | 185 | 19 |
| DartAnalyzerSummary | 166 | 167 |
| DartKernel | 80 | 111 |
| DartCopyTree | 31 | 0 |
| RepoMappingManifest | 13 | 16 |
| RunfilesTree | 13 | 16 |
| SourceSymlinkManifest | 13 | 16 |
| DartCompile | 10 | 9 |
| DartPatchSnapshot | 6 | 5 |
| ExecutableSymlink | 0 | 6 |
| DartModuleCompilerKernel | 0 | 2 |
| DartModuleCompilerSnapshot | 0 | 2 |
| FlutterAssetsToolKernel | 0 | 2 |
| FlutterAssetsToolSnapshot | 0 | 2 |
| FlutterShaderCompile | 2 | 0 |
| Genrule | 2 | 2 |
| DartAnalyzerSdkSummary | 1 | 1 |
| FlutterAotMacho | 1 | 1 |
| FlutterAssetBundle | 1 | 0 |
| FlutterAssets | 0 | 1 |
| FlutterConstFinder | 1 | 0 |
| FlutterKernelCompile | 1 | 1 |

## B3: `aquery --output_groups=+dart_analyze,+dart_format tests(//...)`

| Mnemonic | Before | After |
|---|---|---|
| **total** | **153405** | **9857** |
| Symlink | 124657 | 343 |
| FileWrite | 22648 | 3414 |
| DartAnalyze | 500 | 500 |
| DartFix | 500 | 500 |
| DartImportCheck | 500 | 500 |
| DartKernel | 500 | 500 |
| DartKernelLink | 500 | 500 |
| ExecutableSymlink | 500 | 500 |
| RepoMappingManifest | 500 | 500 |
| RunfilesTree | 500 | 500 |
| SourceSymlinkManifest | 500 | 500 |
| TestRunner | 500 | 500 |
| DartFormat | 414 | 414 |
| FlutterAssetBundle | 343 | 0 |
| FlutterAssets | 0 | 343 |
| FlutterExtractLibraryTags | 343 | 343 |

## B4: `aquery --config=lint set(//...)`

| Mnemonic | Before | After |
|---|---|---|
| **total** | **193751** | **11506** |
| Symlink | 157846 | 343 |
| FileWrite | 28434 | 3948 |
| DartKernel | 860 | 692 |
| DartImportCheck | 765 | 679 |
| DartFix | 655 | 655 |
| DartAnalyze | 654 | 654 |
| RepoMappingManifest | 502 | 502 |
| RunfilesTree | 502 | 502 |
| SourceSymlinkManifest | 502 | 502 |
| DartKernelLink | 500 | 500 |
| ExecutableSymlink | 500 | 500 |
| TestRunner | 500 | 500 |
| DartFormat | 482 | 482 |
| FlutterAssetBundle | 343 | 0 |
| FlutterAssets | 0 | 343 |
| FlutterExtractLibraryTags | 343 | 343 |
| DartAnalyzerSummary | 184 | 182 |
| Genrule | 177 | 177 |
| DartCompile | 2 | 2 |

## Lockfile

`MODULE.bazel.lock`: 23840 before, 1600 after.

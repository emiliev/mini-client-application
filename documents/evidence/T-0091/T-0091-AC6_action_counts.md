# T-0091-AC6: actions per mnemonic, before (`cb301529`, rules 0.28.3 / 0.30.2) and after (this branch, rules_dart 0.38.0 / rules_flutter 0.42.0)

Counts of the configured action graph (not executed spawns, no timings). Raw lists: `before/actions-B*.txt`, `after/actions-B*.txt`.

## B1: `aquery --config=sim deps(//app/mini_client:mini_client_ios)`

| Mnemonic | Before | After |
|---|---|---|
| **total** | **9853** | **1617** |
| Symlink | 7786 | 8 |
| DartKernel | 376 | 295 |
| FileWrite | 357 | 54 |
| CppCompile | 308 | 308 |
| SwiftPrecompileCModule | 292 | 292 |
| DartImportCheck | 220 | 125 |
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
| **total** | **4239** | **482** |
| Symlink | 3535 | 0 |
| DartImportCheck | 218 | 123 |
| FileWrite | 165 | 19 |
| DartAnalyzerSummary | 146 | 147 |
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
| **total** | **124427** | **8466** |
| Symlink | 100139 | 292 |
| FileWrite | 19051 | 2937 |
| DartAnalyze | 429 | 429 |
| DartFix | 429 | 429 |
| DartImportCheck | 429 | 429 |
| DartKernel | 429 | 429 |
| DartKernelLink | 429 | 429 |
| ExecutableSymlink | 429 | 429 |
| RepoMappingManifest | 429 | 429 |
| RunfilesTree | 429 | 429 |
| SourceSymlinkManifest | 429 | 429 |
| TestRunner | 429 | 429 |
| DartFormat | 363 | 363 |
| FlutterAssetBundle | 292 | 0 |
| FlutterAssets | 0 | 292 |
| FlutterExtractLibraryTags | 292 | 292 |

## B4: `aquery --config=lint set(//...)`

| Mnemonic | Before | After |
|---|---|---|
| **total** | **157359** | **9913** |
| Symlink | 126979 | 292 |
| FileWrite | 23955 | 3411 |
| DartKernel | 747 | 600 |
| DartImportCheck | 653 | 587 |
| DartFix | 564 | 564 |
| DartAnalyze | 563 | 563 |
| DartFormat | 431 | 431 |
| RepoMappingManifest | 431 | 431 |
| RunfilesTree | 431 | 431 |
| SourceSymlinkManifest | 431 | 431 |
| DartKernelLink | 429 | 429 |
| ExecutableSymlink | 429 | 429 |
| TestRunner | 429 | 429 |
| FlutterAssetBundle | 292 | 0 |
| FlutterAssets | 0 | 292 |
| FlutterExtractLibraryTags | 292 | 292 |
| DartAnalyzerSummary | 164 | 162 |
| Genrule | 137 | 137 |
| DartCompile | 2 | 2 |

## Lockfile

`MODULE.bazel.lock`: 23840 before, 1600 after.

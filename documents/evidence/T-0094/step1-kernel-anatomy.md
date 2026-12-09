# Kernel anatomy of `bazel test //...` (counts only)

| mnemonic | kind | configuration | variant | origin | spawns |
|---|---|---|---|---|---|
| DartCompile | tool | exec | dart | external | 6 |
| DartCompile | tool | exec | flutter | external | 1 |
| DartKernel | entry | dart-test(ST) | dart | external | 2 |
| DartKernel | entry | dart-test(ST) | dart | first-party | 146 |
| DartKernel | entry | dart-test(ST) | flutter | first-party | 11 |
| DartKernel | entry | flutter-test | flutter | first-party | 343 |
| DartKernel | lib | dart-test(ST) | dart | external | 62 |
| DartKernel | lib | dart-test(ST) | dart | first-party | 29 |
| DartKernel | lib | dart-test(ST) | flutter | external | 1 |
| DartKernel | lib | flutter-test | flutter | external | 43 |
| DartKernel | lib | flutter-test | flutter | first-party | 146 |
| DartKernel | tool | exec | dart | external | 7 |
| DartKernel | tool | exec | flutter | external | 1 |
| DartKernelLink | base-link | dart-test(ST) | dart | external | 1 |
| DartKernelLink | base-link | flutter-test | flutter | external | 1 |
| DartKernelLink | link | dart-test(ST) | dart | external | 2 |
| DartKernelLink | link | dart-test(ST) | dart | first-party | 146 |
| DartKernelLink | link | dart-test(ST) | flutter | first-party | 11 |
| DartKernelLink | link | flutter-test | dart | first-party | 343 |
| DartModuleCompilerKernel | tool | exec | flutter | external | 1 |
| DartModuleCompilerSnapshot | tool | exec | flutter | external | 1 |
| DartTestRunnerSnapshot | tool | dart-test(ST) | dart | external | 1 |

Library modules compiled more than once: 23 first-party (of 152), 32 external (of 74).
First-party by reason: {'configuration and variant': 23}; by where: {'dart-test(ST)/dart + flutter-test/flutter': 23}.
External by reason: {'configuration and variant': 32}.

| test config | tests | link inputs: modules (min/median/max) | module MiB (median/max) | SDK files / MiB per link (median) | runner inputs (median) |
|---|---|---|---|---|---|
| dart-test(ST) | 157 | 502 / 502 / 718 | 13.9 / 16.9 | 16 / 231.7 | 163 |
| flutter-test | 343 | 2 / 360 / 2493 | 4.8 / 18.1 | 16 / 231.7 | 94 |

Per-test actions and their outputs: {"FlutterExtractLibraryTags": {"actions": 343, "distinct_outputs": 1}, "FlutterAssets": {"actions": 343, "distinct_outputs": 2}, "entry_kmod": {"actions": 502, "distinct_outputs": 502}}.

App build (X-17): {"app_libraries": 167, "test_libraries": 226, "compiled_by_both": 167, "first_party_by_both": 136, "external_by_both": 31, "app_configs": ["app-dbg/app_debug"], "identical_outputs": 0, "examples": ["//app/wiring/account_wiring:account_wiring", "//app/wiring/app_core:app_core", "//app/wiring/chronicle_wiring:chronicle_wiring", "//app/wiring/commerce_wiring:commerce_wiring", "//app/wiring/discovery_wiring:discovery_wiring", "//app/wiring/library_wiring:library_wiring", "//app/wiring/publishing_wiring:publishing_wiring", "//app/wiring/universe_wiring:universe_wiring"]}.

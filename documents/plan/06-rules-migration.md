# Plan 06: Migrating to the new `ai_rules_dart` / `ai_rules_flutter` releases (T-0088)

_Engineer (T-0088), 2026-12-03. Planning and a feasibility spike only: nothing in the build changed. Evidence: [`documents/evidence/T-0088/`](../evidence/T-0088/). ADR: [ADR-0020](../adr/0020-rules-monorepo-release-pins.md)._

> **Executed in T-0091 (2026-12-04)** on the then-latest releases, **`rules_dart-v0.38.0` (`54e90085`) and `rules_flutter-v0.42.0` (`9330ed6e`)**, re-pointed as §1 describes. From `e82c860a` to those tags there are 13 commits and none is breaking. They include the library-outline invalidation of §5 M5. Rows 23 to 25 of §2 are what the execution found beyond this plan (counts as of the tree after T-0087 wave 5: 144 packages, 118 Flutter libraries, 500 test targets, 5,593 JUnit cases); the ADR-0019 guard is CI gate 13; evidence is in [`documents/evidence/T-0091/`](../evidence/T-0091/).

## 0. Summary
- **The new version exists and is released.** Since 2026-11-23 both rule sets live in one repository, `Mivr/ai_rules_dart`, under `rules_dart/` and `rules_flutter/`. Each is released on its own tag line: `rules_dart-v<x>` and `rules_flutter-v<x>`.
  - The newest releases are **`rules_dart-v0.36.0`** and **`rules_flutter-v0.41.0`** (2026-12-02 and 2026-12-03). Both are published on GitHub with archives, notes and an `archive_override` snippet.
  - The old repository `Mivr/ai_rules_flutter` stopped at our pin, v0.30.2.
  - The TL saw "no tag past v0.28.3" because the new tags carry a prefix, and the `claude/rules-dart-bump-release-zxq0l8` branches are stale (2026-11-16, one CI commit).
- **The delta is large.** 538 commits after both pins, 34 of them marked breaking. Three of them reshape the rules:
  - **Code generation** is now one stock `build_runner` action per package (`dart_build_runner`). Every per-builder shim, `dart_codegen` and `dart/ext/*` is gone.
  - **Assets, fonts and localizations** come from `pubspec.yaml` and `l10n.yaml`, as with `flutter build`. `flutter_gen_l10n`, `flutter_font_family`, `material_icons` and the `assets` and `fonts` attributes are gone.
  - **Debug kernels** are always linked from modules, compiled by a new module compiler built on the SDK's own front end.
- **The patch queue empties.** `0001` to `0003` leave anyway in T-0086, and they target `dart/ext`, which no longer exists. **`0004` is obsolete:** upstream `529a3827` (2026-11-23) stopped staging `dart_analyze` projects as per-file symlink actions. A project is now a manifest that the runner lays out at execution, so the 560k-link family F-0084 removed no longer exists. None of the four patches applies on the target (§3).
- **The spike gets far on the pre-T-0086 tree.** 36 of 86 packages load, and the rest fail only on removed APIs. With 3 module-level fixes and 2 package edits:
  - 83 of 123 top-level targets build;
  - 41 of 42 runnable tests pass (the failure is a known cause with a one-line fix);
  - a throwaway iOS simulator app builds to an `.ipa` on our Apple rule versions.
- **Recommendation: migrate right after T-0086 and before the T-0087 generation waves**, in one task with one revertable merge (§5, §6). Pin with `archive_override` on the two release archives. Before that, two decisions are needed:
  - **D1**, how gen-l10n coexists with ADR-0019;
  - **D2**, the override form and the `rules_fork.sh` change it needs.

## 1. Target (T-0088-AC1)
Evidence: [`target.txt`](../evidence/T-0088/target.txt), from read-only clones made without credentials.

| | Our pin | Target (this plan) | Untagged alternative |
|---|---|---|---|
| Repository | `Mivr/ai_rules_dart` and `Mivr/ai_rules_flutter` | `Mivr/ai_rules_dart` only (monorepo) | same |
| `ai_rules_dart` | v0.28.3, `e7163aab` | **`rules_dart-v0.36.0`**; the `rules_dart/` subtree at `e82c860a` is byte-identical to the tag's (`90119b3d`) | `main` `dc5f2892` |
| `ai_rules_flutter` | v0.30.2, `876e263d` | **`rules_flutter-v0.41.0`**, commit **`e82c860affa0112081d8c941e63a35be60d94f4c`**; its floor is `ai_rules_dart` 0.36.0 | `main` `dc5f2892` |
| Form | `git_override(commit)` + patch queue | `archive_override(urls, integrity, strip_prefix)` from the release notes (§5 M1, ADR-0020) | `git_override(commit, strip_prefix)` |

**Why these.** They are the newest releases, and both are built from one commit (`e82c860a`), which is how upstream tests them: rules_flutter takes the sibling `rules_dart/` through `local_path_override`. `.github/release.json` names our v0.28.3 and v0.30.2 as the baselines these tag lines continue. The default SDK is again Flutter 3.47.7 / Dart 3.13.5, ours (`067b0926`, `56e94ef1`). Bazel is 9.3.0 upstream too.

**The untagged alternative.** `main` is 9 commits past the tag (`6509194e` … `dc5f2892`, "a dependant reruns only for an outline edit to a library it uses"). That work is aimed at our E03 core-edit cost. Take it in the first release that contains it, not untagged (§5 M5).

**To re-point this plan** (Q-015 may name another version):
1. Change the two `archive_override` blocks to the new release's snippet, or `git_override(commit = <sha>, strip_prefix = "rules_dart" | "rules_flutter")` for an untagged commit.
2. Re-run the spike recipe in §4, which takes about 20 minutes with a warm repository cache.
3. Re-read the breaking commits between `e82c860a` and the new commit: `git log --format=%s e82c860a..<sha> | grep -E '^[a-z]+(\([^)]*\))?!:'`.

Nothing else in this plan depends on the exact commit.

## 2. Delta from our pins to the target (T-0088-AC2)
The breaking commit bodies are in [`upstream-breaking-commits.txt`](../evidence/T-0088/upstream-breaking-commits.txt). "After T-0086" says what is left once generated code is committed and Bazel runs no generator (ADR-0019).

| # | Change (upstream commit) | Where it hits us | Fix | After T-0086 |
|---|---|---|---|---|
| 1 | Both modules move into `Mivr/ai_rules_dart`, under `rules_dart/` and `rules_flutter/`, with their own tag lines (`54c11dac`, `46397bef`) | `MODULE.bazel` `git_override` remote and commit (both); `tool/rules_fork.sh` (`pin_field` reads `git_override` only; `check` and `checkout` apply patches at the repository root) | `archive_override` with `strip_prefix` (or `git_override(strip_prefix=)`, which the spike proved works on Bazel 9.3.0); teach `rules_fork.sh` the module subdirectory and `archive_override` (§5 M1) | same |
| 2 | **Codegen:** `dart_codegen`, `dart_aggregate_codegen`, `dart_sqlcodegen`, `//dart/ext:builder_shim`, `dart/ext/{_shared,freezed,go_router,json_serializable,…}` removed; one `dart_build_runner` per package runs stock build_runner (`33b92b7e`, `891ebed9`, `be2cc658`) | 24 BUILD files with `dart_codegen`; 35 `combining_shim` and 60 shim references; `injectable_package` and `injectable_config` (21 BUILD files); `tool/bazel/defs.bzl` `mc_bdd_tests` (loads `dart/ext/bdd`, so every package that loads the macros fails); `buildgen` templates; patches `0001` to `0003` | T-0086 removes all of it | **nothing left** |
| 3 | **gen-l10n:** `flutter_gen_l10n` removed; a workspace member with an `l10n.yaml` gets gen-l10n automatically in `flutter_library`, `flutter_application` and `flutter_test`, and a copy of the outputs in the source tree is dropped from `srcs` (`89d90571`; `l10n_attach` in `flutter/private/flutter_gen_l10n.bzl`; no opt-out) | 12 BUILD files with `flutter_gen_l10n`; 12 `l10n.yaml` (11 features, `mc_l10n_core`); 7 `mcgen` bricks with `l10n.yaml` | **D1** (§5 M0): either the committed l10n output has no `l10n.yaml` beside it (`tool/gen` passes the options as flags), or we let upstream generate l10n in Bazel, as an exception to ADR-0019 | **conflicts with ADR-0019** if `l10n.yaml` stays |
| 4 | **Assets and fonts from `pubspec.yaml`:** `flutter_font_family`, `@rules_flutter//flutter:material_icons`, and the `assets`, `fonts`, `shaders` and `license_files` attributes removed; new `pubspec`, `pubspec_srcs` and `data` (`80f8845a`, `12fa73e3`; upstream `docs/assets.md` "Migrating") | `utility/mc_ds_theme` (`flutter_font_family`, `fonts`, a `:fonts` filegroup that 34 test targets use as `data`); `utility/mc_fixtures_media` (`assets` on `flutter_library`); `app/mini_client`, `app/sandbox/universe_sandbox` and `spike/hello` (`assets` and `material_icons`) | Name fonts and assets in each pubspec (`mc_ds_theme`'s already does) and list the files in `data` or `pubspec_srcs`. MaterialIcons for golden tests: `@flutter_material_fonts//:material-fonts/MaterialIcons-Regular.otf` (`use_repo(flutter, "flutter_material_fonts")`); apps: `uses-material-design: true` | same |
| 5 | **App config asset** (KD9): our env is a Bazel-selected file copied to `assets/app_config.json` by a genrule and passed as `assets` | `app/mini_client`, `app/sandbox/universe_sandbox` | Name `assets/app_config.json` in the app pubspec and pass the genrule output in `pubspec_srcs`. **Unverified:** whether the asset tool accepts a generated file there (R3). Fallbacks: a flavor-conditioned asset, or `dart_defines` (no longer forces a whole-program compile, `a0004b61`) | same |
| 6 | **`dart_test` and `flutter_test` run in their package's directory**, with the pubspec's language version and `test/` fixtures as `data` (`3e9946f4`) | `utility/mc_config` `bundled_config_test`: `MC_CONFIG_JSON=$(rootpath …)` is relative to the runfiles root (**the spike's only test failure**); `tool/bdd` (goes in T-0086) | Resolve through the runfiles library (`$(rlocationpath …)`) or a package-relative path. No other BUILD file passes a `$(rootpath)` or `$(location)` to a test | 1 package |
| 7 | **`pub.project` required.** The `flutter` extension refuses a lock that names pure-Dart workspace members with `test/` unless rules_dart's project index knows them (`3e9946f4` plus the check in `flutter_l10n_repo.bzl`) | `MODULE.bazel` (the spike's first failure named 25 members) | `pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")` and `pub.project(lock = "//:pubspec.lock")` | same |
| 8 | **Pub cycles are merged automatically;** `cycle_breaks` is only an edge-dropping override (`41a9c6a8`; `flutter_pub_tag.bzl` doc) | `MODULE.bazel` `cycle_breaks = {"dio": ["dio_web_adapter"]}` (F-0019). On the target, the dropped edge **fails `dio`'s module compile** ("Couldn't resolve the package 'dio_web_adapter'") | Remove `cycle_breaks`. The spike then builds `dio`, and the pure-Dart `no_flutter_test` targets (`mc_api_auth`, `mc_session` and 5 more) pass, so F-0019's sky_engine leak did not come back in what the spike reached | same |
| 9 | **Kernel modules on the SDK's own front end; debug kernels always modular;** `--@rules_dart//dart:modular_kernel`, `--@rules_flutter//flutter:incremental_kernel` and `incr_fkc_worker` removed (`23a7cbf9`, `a001da57`, `f23c3f55`) | We set none of the removed flags. New mnemonics `DartModuleCompilerKernel` and `DartModuleCompilerSnapshot`; `DartKernel` count on one closure goes from 97 to 134 (§4); `.bazelrc` `budget16` caps `FlutterKernelCompile`, which now runs only for profile and release | Update the `budget16` block (plan 04 §7.2 owns it): drop the codegen mnemonics, which are dead after T-0086, and re-calibrate on the new mnemonics in campaign 2 | same |
| 10 | **`track_widget_creation` defaults to True** in debug and profile (`d6aba631`) | Every debug kernel and app; F-0082 O4 comparisons across the migration | Accept (stock behaviour; the stock tool's hot reload needs it). Across the migration, byte identity is not an oracle for kernels or apps (§5 gates) | same |
| 11 | `consumer.bazelrc` adds `--incompatible_exclude_starlark_flags_from_exec_config` (`1ea35ff3`) | `.bazelrc` "rules_dart consumer preset (copied from dart/consumer.bazelrc @ e7163aa)" | Copy the new preset and update the comment | same |
| 12 | **`dart_analyze` lays out projects at execution** from a manifest; summary mode comes from closure facts (`529a3827`, `fa0c494b`) | Queue patch `0004`; F-0084; U-0003 | Drop `0004` (§3). The aspect line in `.bazelrc` and `--@rules_dart//dart:analysis_config` work unchanged (spike: `test` with `+dart_analyze,+dart_format` passes on 83 targets) | same |
| 13 | Pub planning from the hosted API; per-package repository specs (`4611cbc5`) | `MODULE.bazel.lock`: 26,268 lines on `main`, **1,600** on the target | Regenerate the lock in the same commit (`--lockfile_mode=update` once, then the CI's `error`) | same |
| 14 | An app's default `pub_packages` is `@<hub>//packages:main`, without dev-only packages (`f3f5235a`); stock `NOTICES` | App `NOTICES.Z` bytes | Accept; the asset-manifest oracle excludes `NOTICES.Z` | same |
| 15 | Build hooks run through the SDK's hook runner; on Apple targets a hook fails, naming the package (`18c2f787`) | None today: none of the 83 locked packages has a hook | Watch new dependencies (T-0087 domains) | same |
| 16 | Prebuilt tool archives ship only in releases, and only for Linux and Windows; macOS builds the tools from source; a `git_override` never gets them (`prebuilt_tools.bzl`, release notes) | F-0082 H6 (exec-config tools on the clean critical path) | Nothing for us: our Mac and the macOS CI runner build them either way. A note for campaign 2 | same |
| 17 | `flutter_bazel` dev tool, dev-config writers and debug-agent injection removed; `flutter_dev` drives stock `flutter` (`1189996e`, `3d89e175`) | Not used (grep) | none | none |
| 18 | `flutter_l10n` repository renamed `flutter_projects` (`02b915ca`) | Not used in `use_repo` | none | none |
| 19 | Android path rebuilt on the Gradle model; `rules_android`, `rules_jvm_external` and `rules_go` no longer declared (`ac9db999`) | iOS only (Q-009). Fewer modules in our graph | none | none |
| 20 | Toolchains: Flutter 3.47.7 and Dart 3.13.5 are the defaults; `bazel_compatibility >=9.0.0`; upstream's iOS e2e uses rules_apple 5.2.0, rules_swift 4.1.2 and apple_support 2.9.1 | `.fvmrc`, `.bazelversion`, `MODULE.bazel` Apple deps | none. The spike's simulator `.ipa` builds on exactly these | none |
| 21 | iOS integration tests still pick "an available iPhone on the newest runtime" (no UDID variable upstream) | KD10 (`flutter_integration_test(platform = "ios")` stays `manual`) | Keep KD10; U-F1 stays relevant | same |
| 22 | `dart_library`, `dart_test`, `flutter_library` and `flutter_test` are macros that read `language_version` and `package_name` from the pubspec in a project's own package (`3e9946f4`, `89d90571`) | `buildgen` writes both explicitly | Works as is (spike). Optional later: drop them from `buildgen` | same |
| 23 | **The asset tool walks the pubspec graph through each library's own `pubspec.yaml`, which must be in the library's `data`** (`80f8845a`, upstream `docs/assets.md`: "a hand-written `flutter_library` lists them itself"). A library without it is skipped silently, together with every asset of the packages behind it (found by T-0088's spike and T-0091: the 72 `mc_fixtures_media` images were missing from the app until `app_core` listed its pubspec) | All 118 first-party `flutter_library` targets after wave 5 (features, wirings, utilities, both apps, `spike/*`, vendored `flow_builder`) | `buildgen` templates (`feature_build.dart`, `wiring_build.dart`) and the two BUILD bricks write `data = ["pubspec.yaml"]`; hand-written BUILD files edited; `tool/checks/T-0091-AC3_library_pubspec_data.sh` (CI gate 12 and a TL merge gate) fails on any library that lacks its **own** `//<pkg>:pubspec.yaml` | T-0091 |
| 24 | **Tests that read files by workspace path break** when a test runs in its package's directory (row 6). This hits 86 tests on the tree after wave 5, not 1: the 84 `architecture_test`s (one helper, `_path`, from 6 `mcgen` emitters; 8 of them exemplars, 8 from the ST skeleton, and `trivia_quiz` hand-written), `trivia_quiz:outline_matches_contract_test`, `l10n_check:workspace_gate_test`, plus `mc_config` (row 6) | `tool/mcgen/lib/src/emit/*/tests.dart`, `feature_settings/skeleton.dart`; 64 committed tests; 3 hand-written tests | Package-relative `_path(rel) => rel` in the emitters, then regeneration; exemplars and skeleton outputs edited to match. The helper is Bazel-only (`pure_srcs.txt` is a genrule output). Cross-package reads resolve from `$TEST_SRCDIR/${TEST_WORKSPACE ?? _main}` (`mc_config`, `trivia_quiz` contract test); the l10n gate's `setUpAll` returns to the runfiles root. `trivia_quiz:architecture_test`'s R7 check matches `/test/unit/` against `'/'+path`, because paths are now package-relative | T-0091 |
| 25 | `spike/hello`'s pubspec had no `flutter:` section, so `uses-material-design` (row 4) had nowhere to go | `spike/hello/pubspec.yaml` | `flutter: uses-material-design: true` added | T-0091 |

### 2.1 Step M5 (T-0093): rules_dart 0.38.0 → 0.44.0, rules_flutter 0.42.0 → 0.49.0
126 commits under `rules_dart/` and 67 under `rules_flutter/`; 2 are marked breaking, both in rules_dart. Subjects, breaking bodies and Changelog lines: [`documents/evidence/T-0093/`](../evidence/T-0093/) (`delta.txt`, `bodies.txt`).

| # | Change (upstream commit) | Where it hits us | Fix | |
|---|---|---|---|---|
| 26 | **Default Dart SDK 3.14.2** (`c52f796b`; 3.13.5 stays selectable). rules_dart's default SDK is the host SDK of its own tools: the pub archive scanner and the module compiler | Every pub fetch | `dart.toolchain(dart_version = "3.13.5")` in `MODULE.bazel`: Flutter 3.47.7's own Dart, as before. Unpinned, the scanner fails on macOS (row 27) | T-0093 |
| 27 | **Prebuilt tool archives for `macos-arm64`** (`7cd516db`; release notes). The prebuilt pub scanner is used on any host the table lists, whatever the SDK | On this Mac, **every pub fetch fails**: "the header scanner failed (exit 137)". The released macOS archives hold ELF AOT snapshots (`app-aot-elf`), and Dart 3.14.2's `dartaotruntime` is SIGKILLed loading them. The same holds for a scanner the rules compile from source with 3.14.2. Under 3.13.5's runtime the same ELF runs, and stock `dart compile aot-snapshot` writes Mach-O | `common --repo_env=RULES_DART_TOOLS=source` in `.bazelrc` (no prebuilt tools, as on 0.38) together with row 26's pin. Draft U-0006; F-0093 | T-0093 |
| 28 | **Breaking:** `dart_binary` `exe` and `aot-snapshot` link module kernels by default (`b3f9bdb3`, `//dart:link_modules`); `compile_mode = "auto"` is a kernel in fastbuild and dbg (`770f68cc`) | Every `exe` / `aot-snapshot` binary now compiles the module kernels of its closure, links them (`DartKernelLink`, `<name>.linked.dill`) and runs the mirrors check (`DartLinkCheck`, `<name>.link_check`; the rule existed opt-in at 0.38, `b3f9bdb3` turns it on). Ours: `//tool/mc_arch_check:bin` and `//tool/l10n_check:bin` (neither imports `dart:mirrors`; both run in CI gates 4 and 7). The rules' own exec tools too: `test_runner` and `flutter_test_runner` in the test graph, `merge_plists` in the app's. The check's tool `@rules_dart//dart/private/tools:link_check` is not in `PREBUILT_TOOLS`, so it is always built. Counts: row 34 | none | T-0093 |
| 29 | Kernel modules of 2,048 or more sources run in their own pool, `DartKernelBig`; the migration note says to twin every `DartKernel` worker flag (`17114056`, `9fd9887f`, `b3fa705e`) | `budget16`; no package here is that large | `--worker_max_instances=DartKernelBig=1` in `budget16` (inert today) | T-0093 |
| 30 | `consumer.bazelrc` is unchanged; new opt-in presets `consumer_big_module.bazelrc` and `dev.bazelrc` (`--config=dev`: `--watchfs`) (`9fd9887f`, `59e21359`) | `.bazelrc` | Comment updated; the presets are T-0094's to try | T-0093 |
| 31 | Flutter 3.44.9 and Dart 3.12.2 listed; the rules' own Dart rewritten in the Dart 3.12 language (`6b6e6dcb`, `a816e8ef`, `8271fa1e`) | none (we stay on 3.47.7) | none | |
| 32 | Android: Gradle-model fixes, split APKs share kernel modules (`3fe5a112`, `d8d83b5a` and others) | none (iOS only, Q-009) | none | |
| 33 | Gate 13's generator kinds and mnemonics, re-derived from the source at the target | `tool/checks/lib/no_generator_in_build.py` | Unchanged; the comment now names both versions | T-0093 |
| 34 | **New or moved action kinds in our graphs** (fix round; `fix1/aquery-diff-*.txt`, `fix1/spawns-by-label.txt`). `DartOutlineStable` +421 (test graph) / +302 (app): row T1, `1862e576` and `498d29dc`. From row 28 (`b3f9bdb3`): **`DartLinkCheck` +2 / +1** (test graph: `test_runner`, `flutter_test_runner`; app: `merge_plists`); `DartKernelLink` +2 / +1 (the same binaries); **`DartCompile` +1 and `DartImportCheck` +1** in both graphs, both for the `link_check` tool itself (AOT, exec configuration); `DartKernel` +3 (test graph: the entry modules of the two runners and `link_check`'s module) and +2 (app). `FileWrite`, `Symlink`, runfiles actions: ±1 or 2 for the same tools. `DartKernelBig` (`17114056`) is new but absent here (row 29). In a clean `test //...` (executed spawns, after T-0094 OPT 1): 3,662 → 4,049, of which +328 `DartOutlineStable` and +52 `DartKernel`, +4 `DartKernelLink`, +2 `DartLinkCheck`, +1 `DartCompile` for linking `exe` binaries from modules (our two tools' pub closures and the rules' runners) | `test //...` and the app build; `tool/perf`'s anatomy and bounds (T-0094; see T-0093's Outcome, "For T-0094 after the merge") | none (one-off per clean build; the module kernels are cached) | T-0093 |

### 2.2 Test-related changes in M5 (T-0093-AC1, the input of T-0094)
"Knob" means an attribute, flag or build setting that changes the behaviour. The test rules themselves (`dart_test.bzl`, `flutter_test.bzl`, `test_runner.dart`, `flutter_test_runner.dart`) changed only by the Dart 3.12 rewrite (`8271fa1e`, `e178c81c`). Counts are from `documents/evidence/T-0093/T-0093-AC6_action_counts.md`: the configured graph (`aquery` of `deps(tests(//...))` and the app; the same with or without output groups) and, since the fix round, the executed spawns of a clean `test //...`.

| # | Area | Change (commit) | What it changes for us | Knob |
|---|---|---|---|---|
| T1 | Outline invalidation | **A library's outline is published through a copy action** (`DartOutlineStable`): the module compile writes `<name>.koutline.raw`, a copy publishes `<name>.koutline`, and an equal copy is an action-cache hit, so the dependents' module actions are not re-evaluated after a body-only edit (`1862e576` rules_dart; `498d29dc` for Flutter modules) | +421 `DartOutlineStable` actions in the test graph and +302 in the app's; a clean `test //...` executes 328 of them (one per module compiled). A body edit should stop at its library with fewer action-cache checks above it; the spawns a body edit executes should be unchanged apart from the copies. T-0094 measures it | none (always on) |
| T2 | Summary invalidation (the `dart_analyzer_summary` aspect: the summaries run in every `test` build, the analysis itself only under `--config=lint` since T-0094 OPT 1) | `DartAnalyzerSummary` now writes an `unused_inputs_list`: after an API edit, a summary re-runs only when a summary it read changed (`4f7e8428`). The summary also writes per-library API digests, not used yet (`af4da720`) | Fewer `DartAnalyzerSummary` re-runs after an API edit, under `test` and under `--config=lint`; under lint the analysis of a target still re-runs on any summary change in its closure. Since OPT 1 nothing in a `test` build reads the summaries but other summaries (T-0094 candidate 11): 305 executed in a clean `test //...`, before and after the bump | none |
| T3 | Module sharing across configurations | A module compile records the environment keys it read (`--output-env-record`), and a flavour fixes up a shared module by copying it when nothing it read differs (`c31cbd36`); `dart.vm.product` is recorded only where an `await for` lowers by it (`79149042`). **The wiring for `dart_test` (upstream "DEV-19b") is not in the target** | Unchanged for us: **56 labels compile in both test configurations, 23 of them first-party** (`darwin_arm64-fastbuild` and the pure-Dart tests' `-ST-5d9b44f4dbf9`), before and after. 71 labels compile in more than one configuration if the exec configurations are counted too; the other 15 are external packages compiled in a target and an exec configuration (T-0093 Verifier D1, `verifier/aq/*-kernel-multi-config.txt`). This is the substrate a fix would use; T-0094 should quantify it and watch upstream | none yet |
| T4 | Debug app flavours | A debug app's flavours share one set of modules, each fixed up for its environment (`68af96b8`) | Apps only; our apps have no defines or flavours, so nothing changes | `--@rules_flutter//flutter:share_flavour_modules` (default true) |
| T5 | Declared module inputs | **Closed outlines**, opt-in and experimental: a module declares its direct dependencies' outlines only, and external modules are declared in full (`fe2d56a0`, `15ac014b`, `effcd91a`; Flutter modules `81a7b913`). Upstream measures faster API edits and clean builds on deep Dart graphs, with known failures | Off. A candidate A/B for T-0094 (API-edit re-evaluation of tests); it must keep the kernels byte-identical and every test passing | `--@rules_dart//dart:closed_outlines` |
| T6 | Kernel worker | Kept modules: an LRU within a memory budget (`1acb2ec6`), re-serializing only edited libraries (`1df33fdc`), written in bundles at 512+ kernels (`12966a89`), a separate `DartKernelBig` pool at 2,048+ sources (`17114056`, `b3fa705e`), and an opt-in dependency-edit seed (`e9f3ad33`, `37b57fc0`, `84c3882d`) | Only for packages of 256+ sources (the keep threshold); T-0094 should check whether any of ours reaches it | worker flags: `--worker_extra_flag=DartKernel=--module-budget-mb=N`, `--dep-edit-seed`, `--module-kb-per-source`; `dart/consumer_big_module.bazelrc` |
| T7 | Test linking | `DartKernelLink` for tests is unchanged (504 → 506 in the test graph; the 2 new ones link the rules' `test_runner` and `flutter_test_runner` in the exec configuration, row 28; 504 → 508 executed in a clean `test //...`, the other 2 being our two `dart_binary` tools) | none for tests | `link_modules` and `auto_binary_mode` affect `dart_binary` only |
| T8 | Test runners and launchers | `kernel_launcher` forwards SIGTERM, SIGHUP and SIGINT to the VM and watches SIGINT before the VM exists (`0c2170cf`, `64aace81`, `cd999e07`); Windows job objects (`d5ef2183`) | A timed-out or interrupted test no longer leaves its VM running | none |
| T9 | Runfiles | `Runfiles.tryCreate` and `tryRlocation`, which return null instead of throwing (`72385ee1`) | Could replace our three `$TEST_SRCDIR/${TEST_WORKSPACE}` lookups (T-0091) with a runfiles lookup | API |
| T10 | The edit loop | `dart/dev.bazelrc` (`--config=dev`: `--watchfs`); the guide "Fast edit loops" measures the analyze and format aspects at +3 to 17 % on a one-test run, and recommends a `lint` config instead of attaching them to every `test` (`59e21359`, `9afafb95`) | Done for us by T-0094 OPT 1 (`28236c62`): `.bazelrc` no longer requests the analyze and format output groups under `test`; the lint gate (`--config=lint`, CI gate 3, the TL merge gate) runs them over every target, and `bazel test --config=lint` gives both in one invocation. `--config=dev` (`--watchfs`) is still untried | `--config=dev`; `--config=lint` |
| T11 | SDK | The default Dart SDK moved to 3.14.2 (row 26). Pinned to 3.13.5, so the SDK of the rules' repository-phase tools is unchanged; the tests never used it (every build action runs on the Flutter SDK's Dart, T-0093 Verifier D2) | none while pinned | `dart.toolchain(dart_version = ...)` |
| T12 | Sharding, test data, sizes | No change found in `dart_test` or `flutter_test` attributes, sharding, test data or runfiles handling | none | |

## 3. Patch queue fate (T-0088-AC3)
The queue is as on `origin/main` `b3eca6eb`: `0001` to `0004`. Real runs, logged in [`patch-queue-replay.txt`](../evidence/T-0088/patch-queue-replay.txt):
- **(a)** `tool/rules_fork.sh check` with the pins pointed at `e82c860a`;
- **(b)** each patch alone, with `git am` (strict, then `-3`) re-rooted under `rules_dart/` (`--directory=rules_dart`);
- **(c)** the same patch alone on the old pin, as a control.

| Patch | (a) `rules_fork.sh check` | (b) on the target | (c) control on `e7163aab` | Fate |
|---|---|---|---|---|
| `0001` retrofit shim | fails at the repository root: `README.md` hunk; `dart/ext/pubspec.*`, `dart/tests/BUILD.bazel`, `docs/*` "does not exist in index". The tool does not know the module subdirectory | strict fails in 5 files, 3-way fails; `docs/ext.md` is gone. The shim builds on `dart/ext/_shared` and `builder_shim`, which are removed | applies | **Dropped by ADR-0019** (T-0086), and **obsolete upstream**: stock retrofit runs under `dart_build_runner` |
| `0002` injectable two-stage | not reached (check stops at the first patch) | strict and 3-way fail (`dart/ext/pubspec.yaml`, `docs/ext.md`) | fails alone by design (stacks on `0001`) | **Dropped by ADR-0019**, and **obsolete upstream** (aggregate builders run in stock build_runner) |
| `0003` BDD generator | not reached | strict and 3-way fail (`dart/ext/pubspec.*`) | fails alone by design | **Dropped by ADR-0019** (the BDD tests are committed) |
| `0004` analyze: stage each external package once | not reached | strict and 3-way fail in `dart/private/BUILD.bazel`, `dart_analyze_aspect.bzl`, `project_staging.bzl` and `dart/tests/BUILD.bazel` | applies | **Obsolete.** Since `529a3827` the aspect calls `project_layout` (a manifest the runner lays out inside the action); `stage_config_project` is left only for `dart_format`, with no packages, and the web rule. The per-target, per-file `extpkgs` links `0004` shared are not registered any more. On one test closure, `Symlink` actions go from 4,153 to 1 (§4). **Do not rebase it.** Check the effect in campaign 2 (§7) |
| (`ai_rules_flutter` queue) | empty, OK | empty | empty | stays empty |

**After the migration the queue is empty.** `rules_fork.sh check` must still pass, because it is a merge gate, and it must still support a future patch on a module subdirectory (§5 M1).

## 4. Feasibility spike (T-0088-AC4)
- **Where.** On this branch's worktree, on `origin/main` `b3eca6eb` (before T-0086), with its own output base. The changes are in [`spike-changes.diff`](../evidence/T-0088/spike-changes.diff); the logs, errors and counts only, are in [`spike-logs.txt`](../evidence/T-0088/spike-logs.txt).
- **Restored.** `MODULE.bazel`, the lockfile, the two BUILD files and the throwaway app were restored or removed. `git diff origin/main -- . ':!documents'` is empty, and there is no `.bazelrc.user`.
- **Restore check.** `rules_fork.sh check` applies 4 patches strictly on `e7163aab`, and `build //...` succeeds for 653 targets on a fresh output base.

| Step | Change | Result |
|---|---|---|
| 1 | Both pins at `e82c860a` with `strip_prefix`; queue emptied | Module graph resolves (`git_override(strip_prefix=)` works on 9.3.0). The `flutter` extension fails: `pub.project` is required (delta 7) |
| 2 | + `pub.project(lock = "//:pubspec.lock")` | **36 of 86 packages load.** Every other package fails on a removed API: `dart/ext/injectable` (34 packages, incl. 11 features and 8 wirings), `dart/ext/bdd` through `tool/bazel/defs.bzl` (29 + 3), `dart_codegen` (2 spikes), `flutter_font_family` (`mc_ds_theme`), `flutter_gen_l10n` (`mc_l10n_core`), `assets` (`mc_fixtures_media`, `universe_sandbox`) |
| 3 | `build --keep_going //...` | 56 of 114 top-level targets build; the rest wait on `mc_ds_theme` and `mc_l10n_core` |
| 4 | Throwaway edits: `mc_ds_theme` (font family out, `data` in, MaterialIcons label), `mc_l10n_core` (`flutter_gen_l10n` out; upstream's `l10n.yaml` path), `use_repo(flutter_material_fonts)` | Analysis passes for 123 top-level targets; **one execution failure**: `dio.kmod` cannot resolve `dio_web_adapter` (delta 8) |
| 5 | − `cycle_breaks` | **83 of 123 top-level targets build, 0 execution errors.** The 40 left are in packages blocked by step 2's removed APIs |
| 6 | `test --keep_going //...` (analyze and format aspects on) | **42 tests run: 41 pass, 1 fails**: `mc_config:bundled_config_test` (delta 6). They include `mc_l10n_core:l10n_test` on upstream's own gen-l10n, the DS kits' widget tests, `mc_feature_flow` (5), the `no_flutter` purity tests, `mc_arch_check` and the lints test |
| 7 | Throwaway `flutter_application` + `flutter_ios_app` (mc_ds_theme, mc_l10n_core, a copy of `spike/hello/ios`), `build --config=sim` | **`.ipa` builds** (rules_apple 5.2.0, rules_swift 4.1.2, apple_support 2.9.1). Without a pubspec naming the DS package, `FontManifest.json` is `[]`, which is the pubspec-driven model of delta 4. Our apps have pubspecs, so the gate is "the manifests match today's" (§5) |
| 8 | `--config=` lint, ci, budget16, device-profile, profile | All parse. `profile` reports 2 errors that **also occur on `origin/main`** (the `%workspace%` profile paths), so they are not a rules change. Reported to the TL as a pending item |

**Counts, one closure** (`aquery deps(//utility/mc_ds_buttons:buttons_test)`, old → target):

| Mnemonic | Old | Target |
|---|---|---|
| `Symlink` | 4,153 | 1 |
| `DartCopyTree` | 24 | 0 |
| `FileWrite` | 121 | 23 |
| `DartKernel` | 97 | 134 |

The target also adds `DartModuleCompiler{Kernel,Snapshot}` (2 + 2) and `FlutterAssetsTool{Kernel,Snapshot}` (2 + 2), and `FlutterAssets` replaces `FlutterAssetBundle` and the two `FlutterShaderCompile` actions.

**Not reached:**
- the 11 features, 8 wirings and 2 apps;
- the BDD tests, the goldens (`mc_ds_testing` depends on `mc_test_utils`, which loads the BDD macro), and `mcgen`'s `buildgen` output.

They are blocked only by the codegen APIs T-0086 removes, so the first real run of them is step M2's.

## 5. The plan
**Order:** T-0086 merged → M0 → M1 → M2 → M3 → (T-0087 waves, campaign 2) → M5 later.
Effort is in agent-task sizes:
- **S:** one short task;
- **M:** one task with a fix round;
- **L:** one task with a Verifier.

| Step | What | Gate (oracles) | Rollback | Effort |
|---|---|---|---|---|
| **M0** Decide and baseline | **D1** (gen-l10n, §5.1); **D2** (override form, ADR-0020); Q-015 answered or its default kept. Then the "before" cells of §7 on the post-T-0086 tree at the old pins | Decisions recorded (ADR-0020 Accepted, Q-015 answer); before-cells in `documents/perf/runs/` | none needed | S (TL + PO) |
| **M1** `rules_fork.sh` for the new layout | `pin_field` reads `archive_override` (`urls`, `integrity`, `strip_prefix`), with the fork remote and commit in a structured comment, or keeps reading `git_override(commit, strip_prefix)`. `checkout` and `check` apply patches with `git am --directory=<strip_prefix>`. `check` passes with an empty queue and no `git_override` | `rules_fork.sh check` green on `main` before and after (today's 4-patch queue and an empty one); a test fixture patch on a subdirectory applies; `status` reports "patches match the queue" | revert the tool commit | S |
| **M2** Move the pins (one task, one merge) | Everything that must change together, because no intermediate state builds: (1) `MODULE.bazel`: two `archive_override`s, no `cycle_breaks`, `pub.project`, `use_repo(flutter_material_fonts)`, `0004` and its line out (the queue is empty); the lock regenerated. (2) `.bazelrc`: new consumer preset; `budget16` codegen caps out. (3) BUILD files: fonts and assets through pubspecs and `data`/`pubspec_srcs` (`mc_ds_theme`, `mc_fixtures_media`, both apps, `spike/hello`); the `:fonts` filegroup on the new MaterialIcons label; l10n per D1. (4) `mc_config` test path fix. (5) `tool/bazel/defs.bzl`, `mcgen buildgen` templates and the 7 bricks to the new shape; regenerate and `--check` the 11 exemplars. (6) Docs in the same commit (§5.2) | **The TL merge gates**: build, `test --lockfile_mode=error //...`, lint, `mc_arch_check`, `rules_fork.sh check`, the format gate, 20 uncached runs of changed tests. **Plus:** (a) the test-target count and every JUnit case name equal M0's (no test lost, none skipped, none weakened); (b) **every golden passes with no golden file changed**, which proves fonts and MaterialIcons; (c) the app's `AssetManifest.bin` and `FontManifest.json` decode to the same entries as M0's, and `assets/app_config.json` per env matches; `NOTICES.Z` is exempt (delta 14); (d) committed generated code: `tool/gen --check` passes, and with D1 option A there is no l10n action in `aquery`; (e) `mcgen` `gen --check`, `wire --check`, `buildgen --check` and `check --all`; (f) the iOS e2e suite (11/11, own simulator, deleted after) and the app boots on `--config=sim`; (g) CI green on a `fleet/**` push. Byte identity of kernels and apps is **not** an oracle here (deltas 9 and 10) | `git revert -m 1 <merge>`: the pins, the lock, the queue and the BUILD changes revert together. The removed `0004` returns with it | L (Opus engineer, Opus Verifier: an ADR-0015 rules exception) |
| **M3** Retire the obsolete material | Upstream drafts: U-0001, U-0002, U-0003 and U-D-* marked obsolete against the target (§8), with `0004` stored in U-0003's folder like `0001` to `0003`; F-0082 H1 to H3 and F-0084 get a "fixed upstream in rules_dart-v0.36.0" note; plan 03 KD1, KD2, KD7, KD9 and KD10 and ADR-0008 updated (ADR-0020 supersedes their pin and queue parts) | Docs only; links resolve | revert | S (Haiku or Sonnet; the TL owns indexes) |
| **M4** Campaign 2 on the new rules | P-133's cells, plus §7's "after" set | Campaign-2 report; counts against M0 | n/a | per P-133 |
| **M5** Next release (later) | Move to the first tag that contains `dc5f2892` (library-outline invalidation), repeating M2's gates (much smaller then) | M2's gates + B1 E03 spawn count vs M4 | revert | S to M |

### 5.1 D1: gen-l10n and ADR-0019 (decide before T-0086 settles its l10n shape)
- **Option A (recommended): no `l10n.yaml` beside committed l10n output.**
  - `tool/gen` runs `flutter gen-l10n` with the options as flags, or with the config file under another name, and the 12 `l10n.yaml` files and the 7 in the bricks go.
  - Bazel then compiles the committed files as plain sources. ADR-0019 holds as written ("no Bazel action runs a code generator"), and the migration leaves l10n alone.
  - Cost: developers cannot run bare `fvm flutter gen-l10n` in a package; they use `tool/gen`.
- **Option B: keep `l10n.yaml` and let upstream generate l10n in Bazel.**
  - Upstream's output is byte-equal to stock's, and its committed copies are dropped from `srcs`. It also exercises one more upstream path, which is the purpose of this repository.
  - Cost: it is an exception to ADR-0019 (PO decision), the committed copies become dead weight in the build, and the staleness gate must also compare them with Bazel's outputs.
- **T-0086 is in flight now.** If it keeps `l10n.yaml`, option A costs one more small change in M2. If T-0086 can drive gen-l10n by flags from the start, M2 has nothing to do for l10n.

### 5.2 Documentation shipped with M2
- ADR-0020 → Accepted.
- ADR-0008's "Pins" and "Patches" bullets → "superseded by ADR-0020".
- Plan 03:
  - KD1 (pins);
  - KD2 (queue, now empty; `archive_override`);
  - KD7 (shims: gone);
  - KD9 (defines no longer force whole-program; the rule stays for now);
  - §1.1 and §1.4 (`.bazelrc`).
- `third_party/rules_patches/README.md` "To move the pin" for the new form.
- The README "Developing" section, if T-0086 left `tool/ide_sync` pieces.
- A finding, **F-next: "rules_dart 0.36 / rules_flutter 0.41 migration gotchas"**, covering deltas 5, 6, 7 and 8 and the MaterialIcons label.

## 6. Order against T-0086 and the generation waves
**Recommendation:**
1. T-0086 first;
2. then M0 to M2;
3. then T-0087's waves;
4. then campaign 2 on the new rules.

T-0087 part 1 (catalogue, `mcgen spec synth`, fixtures) does not touch BUILD shapes and can run alongside M1 and M2. The waves should wait for M2.

**Why after T-0086.** On the post-T-0086 tree, delta 2 is free, and `0001` to `0003` are already out. What is left is about 10 BUILD files, `MODULE.bazel`, `.bazelrc`, the macros and `buildgen`.

**Why before the waves.**
- Every wave emits BUILD files and `l10n.yaml` from the `mcgen` bricks. Migrating first means the bricks change once, with 11 exemplars to regenerate instead of 70 or more.
- Campaign 2's purpose is to stress the rules. Measuring rules whose codegen, staging and kernel paths upstream has already replaced would mostly re-measure F-0082 findings that are fixed upstream (U-0001 to U-0003).

**If the migration went first** (before T-0086):
- It would have to port every generator to `dart_build_runner`, which needs `build_runner` ≥ 2.8 and every generator in our lock (against KD3 today).
- It would have to re-solve the BDD generator, which writes outside its outputs (X4), and injectable's analyzer pin (X3) under stock build_runner.
- It would keep `0001` to `0003` alive as ports, and prove byte identity for 7 generators.
- T-0086 would then throw that work away.

That is about two L tasks of wasted effort and a second byte-identity campaign. Only the generation-independent items (deltas 4 to 8, 11, 13) are the same in either order.

## 7. What to measure before and after
Counts on any power state. Times and memory **only on AC in an exclusive window** (F-0082 rules).
- **Before (M0)**, on the post-T-0086 tree at the old pins, with campaign-1 method and run ids:
  - B1 and B3 clean ×3;
  - K2.1 warm null build and K2.2 null after restart, with "Load and analyze";
  - B1 E01 and E03 (spawns, K4 sets);
  - B4 created and executed actions, and `Symlink` counts by family (F-0084's `symlink_families.py`);
  - server heap after a restart (K9);
  - K7 peak footprint for B1 clean and B3 clean.
- **After (M4)**, the same cells on the new pins, plus:
  - `DartKernel` and `DartModuleCompiler*` spawns and worker counts;
  - the analyze actions' own wall time, now that they lay out their project at execution (does the cost move from analysis into execution?);
  - the clean critical path with exec tools built from source (delta 16).
- **Expected direction, not a target:**
  - created actions and server heap fall (deltas 2 and 12);
  - the null build falls, now that `pkg_roots` links went with codegen (F-0084's next lever);
  - `DartKernel` spawns rise per closure (§4: 97 → 134);
  - the E03 rebuild set is the M5 question.

## 8. Upstream drafts against the target

| Draft | Against `rules_dart-v0.36.0` / `rules_flutter-v0.41.0` | Action |
|---|---|---|
| U-D-retrofit, U-D-injectable, U-D-bdd | Obsolete: `dart/ext` and `builder_shim` are removed; stock builders run in `dart_build_runner` | Mark obsolete (T-0086 already marks them "not in our queue") |
| U-0001 codegen inputs | Obsolete as written (`dart_codegen` removed). Re-test only if we ever use `dart_build_runner`: does its per-package action re-run on a dependency body edit? | Mark obsolete; open question noted |
| U-0002 worker pool per shim | Obsolete as written (one generic runner, one worker key) | Mark obsolete |
| U-0003 per-target staging | Fixed upstream by `529a3827` (2026-11-23, before our patch). Store `0004` in the folder for the record | Mark "fixed upstream"; re-measure in M4 |
| U-X-injectable-lean_builder | Still true of injectable_generator, but irrelevant to our build after ADR-0019 | Keep as is |
| U-X-flow_builder-navigation-channel | Unrelated to the rules | Keep |
| Plan 03 U-F1 (iOS simulator UDID) | Still needed: no UDID variable upstream (delta 21) | Re-check the launcher at M2 |
| F-0082 "`--batch` exit 37" (bazelbuild/bazel) | Bazel's, unchanged by the rules | Keep |
| F-0082 H8 (shim JIT warm-up) | Obsolete (shims removed) | Note in M3 |

## 9. Risks, ranked

| # | Risk | Likelihood / impact | Mitigation |
|---|---|---|---|
| R1 | **gen-l10n collides with ADR-0019**: any `l10n.yaml` in a workspace member silently brings a Bazel generator back and drops the committed copies from `srcs` | certain if `l10n.yaml` stays / H | D1 before T-0086 finalises; M2 gate (d): no l10n mnemonic in `aquery` (option A) |
| R2 | **Most of the tree is unproven on the target** (features, wirings, apps, BDD tests, goldens; 60 % of targets): failures of the kind found in deltas 6 and 8 may be hiding there | H / M | M2 is an L task with an Opus Verifier and the full gate list; the spike recipe in §4 is re-run first on the post-T-0086 tree (half a day) |
| R3 | **Assets through pubspecs**: the Bazel-selected `app_config.json` as a generated `pubspec_srcs` file is unverified; fonts bundle only if the app's pubspec names the packages; goldens depend on the MaterialIcons file being the same font | M / H (wrong config or boxes in goldens) | M2 gates (b) and (c); fallbacks for the config in delta 5 |
| R4 | **Upstream churn**: 34 breaking commits in 10 days, releases several times a day, alpha | H / M | Pin release archives with `integrity`; move only on a tag, behind M2's gates; read the breaking list each time (§1) |
| R5 | **New kernel path** (module compiler, always-modular debug): stricter resolution (the `dio` case) and more `DartKernel` actions; time and memory unknown | M / M | `cycle_breaks` removed; campaign 2 measures (§7); `budget16` re-calibrated |
| R6 | **`rules_fork.sh check` is a merge gate** and breaks with `archive_override` unless M1 lands first | certain without M1 / M | M1 before M2 |
| R7 | **Lockfile churn**: the lock is rewritten (26k → 1.6k lines); pub planning now queries the hosted API at evaluation | M / L | One regeneration in M2; CI `--lockfile_mode=error`; repository cache |
| R8 | **No prebuilt tools on macOS**: exec-config tools build from source on the Mac and on CI (H6 stays) | certain / L | Measure; nothing to do upstream-side for us |
| R9 | **Hooks fail on Apple targets** if a new dependency has one | L / M | Check new dependencies in T-0087 for `hook/` |
| R10 | **Comparisons across the migration**: kernels and apps change bytes (`track_widget_creation`, module compiler, `NOTICES`) | certain / L | Oracles in M2 are test cases, goldens, manifests and `--check`s, not kernel bytes |

## 10. Task breakdown for the TL
IDs are left as `T-next`.

| Task | Scope | Depends on | Model / Verifier | Size |
|---|---|---|---|---|
| **T-next-1: D1 and D2** | PO/TL decide gen-l10n (§5.1) and the override form (ADR-0020); answer Q-015. If D1 is A, tell T-0086 now | — | TL | S |
| **T-next-2: `rules_fork.sh` for module subdirectories and `archive_override`** | M1 | — (can start now) | Sonnet / none (tool change; TL review) | S |
| **T-next-3: Pre-migration baseline cells** | §7 "before" on the post-T-0086 tree | T-0086 | TL perf window (AC) | S |
| **T-next-4: Migrate to `rules_dart-v0.36.0` / `rules_flutter-v0.41.0`** | M2 in full, including F-next and the docs of §5.2 | T-0086, T-next-1, T-next-2 | Opus / Opus Verifier | L |
| **T-next-5: Retire obsolete upstream material** | M3 | T-next-4 | Haiku or Sonnet | S |
| **T-next-6: Campaign 2 on the new rules** | M4 (P-133) | T-next-4 | per P-133 | per P-133 |
| **T-next-7: Next release with library-outline invalidation** | M5 | a tag containing `dc5f2892`; T-next-6 | Sonnet / none | S to M |

**Pending items for the TL** (not done here):
- the `--config=profile` `%workspace%` errors, which occur on `main` too;
- `buildgen` could stop writing `language_version` and `package_name` (delta 22).

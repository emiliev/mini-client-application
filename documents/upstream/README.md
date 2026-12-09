# Upstream drafts

_Index owned by the Tech Lead (R25)._ One folder per draft: `U-D-*` is a PR draft that matches exactly one patch in `third_party/rules_patches/`, and `U-X-*` is an issue against another project. Nothing is filed until the PO grants GitHub access ([Q-013](../open-questions.md#q-013)).

| Draft | Target | Patch | Status | Source |
|---|---|---|---|---|
| [U-D-retrofit](U-D-retrofit/README.md) | Mivr/ai_rules_dart: `retrofit_generator` shim + `retrofit_library` | none (the patch is kept in the draft folder) | **Obsolete** since `rules_dart-v0.29`: `dart/ext` and the builder shims are gone; and out of our queue since ADR-0019 | T-0027, T-0086, T-0091 |
| [U-D-injectable](U-D-injectable/README.md) | Mivr/ai_rules_dart: injectable two-stage shim (shards + aggregate), vendored generator | none (the patch is kept in the draft folder) | **Obsolete** (as U-D-retrofit) | T-0028, T-0086, T-0091 |
| [U-X-injectable-lean_builder](U-X-injectable-lean_builder/README.md) | injectable_generator: make lean_builder optional (it forces analyzer 14.1.0) | none | Draft issue | T-0028 |
| [U-D-bdd](U-D-bdd/README.md) | Mivr/ai_rules_dart: BDD generator (`.feature` → `flutter_test`) with step indexes | none (the patch is kept in the draft folder; the generator now lives in `tool/gen`) | **Obsolete** (as U-D-retrofit) | T-0029, T-0086, T-0091 |
| [U-X-flow_builder-navigation-channel](U-X-flow_builder-navigation-channel/README.md) | felangel/flow_builder: the channel handler drops `pushRouteInformation` and is never restored | `third_party/flow_builder` (vendored, 3 hunks) | Draft issue | T-0035 |
| [U-0001](U-0001-codegen-flutter-closure-reads-sources/) | Mivr/ai_rules_dart: code generation re-runs on body-only edits in a dependency | proposed fix for the old `dart_codegen` in the draft folder (`patch/`); not in our queue | **Still open on `rules_dart-v0.44.0`** (T-0093, `repro/run_v044.sh`: each body edit re-runs both generator actions, the pure-Dart control included); first seen on v0.38.0 (T-0091) | T-0082, T-0083, T-0091 |
| [U-0002](U-0002-codegen-worker-pool-per-shim/) | Mivr/ai_rules_dart: one worker pool per builder shim (21 to 26 resident codegen workers, Σ 8 to 10 GiB) | none | **Obsolete** on `rules_dart-v0.38.0`: the shims are gone (one build_runner action per package); its memory behaviour is unmeasured | T-0082, T-0091 |
| [U-0003](U-0003-per-target-symlink-staging/) | Mivr/ai_rules_dart: per-target, per-file staging of external packages (710k `Symlink` actions at 69 packages) | none (our patch `0004` is kept in the draft folder) | **Fixed upstream** in `529a3827` (2026-11-23): `dart_analyze` lays out projects at execution from a manifest | T-0082, T-0084, T-0091 |
| [U-0006](U-0006-macos-aot-elf-snapshots-killed/) | Mivr/ai_rules_dart: on macOS arm64, Dart 3.14's `dartaotruntime` is SIGKILLed by the rules' ELF AOT snapshots (the pub scanner, the prebuilt tools), so no pub package can be fetched with the default SDK | none (workaround: `dart.toolchain(dart_version = "3.13.5")` and `--repo_env=RULES_DART_TOOLS=source`) | Draft issue | T-0093 (F-0093) |

## Candidates not drafted yet (2026-12-04; re-checked at rules_dart-v0.44.0 / rules_flutter-v0.49.0 in T-0093)
Found during the migration and campaign 2's preparation. None is filed (Q-013).

| Candidate | Target | Kind | Evidence | Next step |
|---|---|---|---|---|
| A `flutter_library` that does not list its own `pubspec.yaml` in `data` is skipped by the asset tool without an error, with every package behind it | Mivr/ai_rules_dart (`rules_flutter`) | Correctness (silent asset loss) | F-0091 item 1: the app built green with all 72 `mc_fixtures_media` images missing; plan 06 delta row 23; our guard is CI gate 12 | Draft with a standalone repro against the newest release. **Candidate to file.** **Still holds at v0.49.0** (T-0093: `app_core` without its pubspec in `data` drops all 72 `mc_fixtures_media` files, with 0 errors and 0 warnings; `evidence/T-0093/upstream/candidates_at_target.txt`) |
| An `l10n.yaml` makes the rules generate l10n in the build and drop committed copies, with no opt-out | Mivr/ai_rules_dart (`rules_flutter`) | Feature request | plan 06 delta row 3; T-0091 Verifier D1; our guard is CI gate 13 | Draft. **Still holds at v0.49.0** (T-0093: an `l10n.yaml` creates `_gen_l10n` and a `FlutterGenL10n` action; no opt-out in the source) |
| Bazel 9.3.0 exits 37 at shutdown in `--batch` mode after a successful build when multiplex workers are alive (`IllegalStateException: Shutdown in progress` in `WorkerMultiplexer.destroyProcess`) | bazelbuild/bazel | Bug | F-0082 (old rules) | Re-check on the new rules, then draft |
| The simulator app can only be built in debug mode ("The iOS simulator runs debug builds only") | Mivr/ai_rules_dart (`rules_flutter`) | Limitation to confirm | F-0090; Q-016 | Ask whether it is intended |
| Performance on the new rules: kernel-compile worker memory, lint cost per target, the pub-closure kernel module on the clean critical path, tools rebuilt from source in a fresh output base | Mivr/ai_rules_dart | Performance | F-0082 and F-0089 measured these on the old rules only | Campaign 2 phase 2 (T-0089) measures them on `rules_dart-v0.38.0`; file only what still holds, with numbers |

Before filing anything, re-check against the newest upstream releases (T-0093 checked `rules_dart-v0.44.0` and `rules_flutter-v0.49.0`, 2026-12-09).


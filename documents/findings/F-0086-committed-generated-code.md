# F-0086: Committing the generated code: what Bazel stops doing, what differs, and the policy it needs

- **Date:** 2026-12-03
- **Author:** crew: Engineer (T-0086)
- **Type:** Spike result, Benchmark (counts only), Gotcha
- **Related:** [ADR-0019](../adr/0019-committed-generated-code.md), T-0086, F-0011, F-0023, F-0025, F-0027, F-0028, F-0082 (H1, H2, H4, H5), F-0084, T-0088; evidence [`documents/evidence/T-0086/`](../evidence/T-0086/)

## Summary
1. **`tool/gen.sh` reproduces the Bazel codegen byte for byte, with one explained exception.** On `origin/main` `b3eca6eb` the Bazel actions produced 189 committable files (52 freezed, 32 `.g.dart`, 19 injectable configs, 36 gen-l10n, 37 BDD tests, 13 BDD suite mains). `tool/gen.sh --all` writes 188 of them identically. The exception is `utility/mc_paging/lib/src/paged_state.freezed.dart` (§3). The switch was made with the Bazel bytes committed first, so the build proof below is exact; `tool/gen.sh`'s own file was committed after it (`b1edff25`).
2. **The build switch changes no first-party output that matters.** With `--remote_download_outputs=all` on both sides, B1 to B4 in fresh output bases: 16,850 first-party files compared, 16,819 identical, 31 different, none only in the switched tree. The device `App` binary, every kernel (`.dill`, `.kmod`, `.koutline`), every analysis and fix stamp and every test output are identical; all 247 tests are cache hits of `origin/main`'s, so their action inputs are identical too. The 31 differences, all explained:
   - 19 `*.dart_analyzer_summary.sum` (11 features, 7 wiring groups, `mc_l10n_core`): the same libraries in another order. A summary lists libraries in `srcs` order; the old `srcs` were the hand-written glob followed by the codegen targets, the new one is one sorted glob, so a generated *library* (gen-l10n, the injectable config) now sorts among the others. Parts (freezed, `.g.dart`) are not libraries, so `mc_paging`'s and `mc_api_client`'s summaries are identical. Proven: `mc_l10n_core` built with the old order gives a byte-identical summary.
   - 11 `*.dart_analyze.format_manifest`: the format check of a target without `no-dart-format` now lists its committed generated files (freezed, `.g.dart`, injectable configs are formatter-stable).
   - 1 `mini_client_app.dill.flutter_inputs`: the app compile's input list names `lib/src/router/app_routes.g.dart` and friends by source path instead of `bazel-out/...`.
   - 1310 files exist only on `origin/main`: codegen outputs and intermediates (`.g.part`, `.injectable.json`, shard package configs, the bazel-bin copies of generated Dart), the `_stage*` libraries, the step index, analyzer summaries in the device and simulator configurations that only codegen actions read, and the format stamps of the 24 targets now tagged `no-dart-format` that the manifest covers (`spike/` is outside it) plus the retired `//app/mini_client:_stage`. `T-0086-AC4_o4_B1-B4.json` classifies every one; none is unexplained.
   - **At the handoff commit (Verifier, `documents/evidence/T-0086/verifier/verification-report.md`).** The comparison above was made with the Bazel bytes of `paged_state.freezed.dart` committed. With `tool/gen.sh`'s own file committed (`b1edff25`), the deliberate `paged_state` change reaches further: 57 kernels, the simulator app and 46 `test.xml` files differ from `origin/main`, all downstream of `mc_paging`. 41 staged `analysis_options.yaml` files are a further difference class. The Verifier's numbers are the reference: 20,097 files compared, 77 differing once `paged_state` is swapped back to the Bazel bytes, every one explained.
3. **`paged_state.freezed.dart`: the Bazel action had incomplete inputs.** Its `dart_codegen` listed only `paged_state.dart` and the `mc_api_errors` and `freezed_annotation` deps, not `page_request.dart` in the same package. freezed saw `PageRequest` as an unresolved type and generated for an unknown type: `DeepCollectionEquality` for `==` and `hash`, and the `freezed` sentinel in `copyWith`. build_runner sees the whole package, resolves the type and generates plain `==`, `hash` and a `null` sentinel. Behaviour is the same: `DeepCollectionEquality` on a non-collection is `==`, and `PageRequest` is non-nullable, so `copyWith(request: null)` never compiles. The 46 tests over `mc_paging` pass with the new file. This is an instance of the R15 staging risk (generators reading only part of a package), and the class of bug committed code removes.
4. **The formatter policy needs one tag.** Freezed, json_serializable, retrofit, go_router_builder, injectable and BDD tests are stable under `dart format` at 3.13. gen-l10n output (36 files) and the BDD suite mains (13) are not: they are the retired Bazel rule's bytes (the rule never formatted, F-0023; the suite main came from a Starlark template). rules_dart's format check names every source file of a target and has no per-file opt-out, so the 12 libraries that hold gen-l10n output and every `bdd_test` carry `no-dart-format`. Their hand-written files stay under `tool/checks/lib/format_gate.sh` (merge gate and CI gate 5), which now skips the committed generator outputs. Analysis needed nothing: `mc_analysis` already excludes the generated paths, and the suite mains carry `ignore_for_file: type=lint`.
5. **gen-l10n reads `l10n.gen.yaml`, never `l10n.yaml`** (TL decision from the T-0088 plan: the next rules release runs gen-l10n in Bazel for any member with an `l10n.yaml`). `tool/gen.sh` passes the options as flags with `--no-format` (and `--no-synthetic-package`); the output equals the Bazel rule's. With an `l10n.yaml` in the overlay, `flutter gen-l10n` ignores every flag and formats.
6. **Stock build_runner runs offline in an overlay per package.** As in T-0080: a copy of the package's Dart sources and a `package_config.json` that merges the root workspace's resolution, the toolchain's (`tool/build_runner_overlay`, or `.../injectable` for injectable_generator's own analyzer, F-0028) and the package. No `pub get`; the build script is compiled once and cached. Packages run in dependency order (a dependent's generator reads its dependencies' generated code), a level in parallel. `--all` takes about 100 s on this Mac, one package about 20 s, a second `--all` writes nothing.
7. **Gotchas met on the way.**
   - Codegen in `test/` exists: `utility/mc_paging/test/support/holder_state.freezed.dart`. The generator scan and `--check`'s copy include `test/`.
   - `flutter gen-l10n` run outside the repo picks FVM's global SDK; `tool/gen.sh` derives `flutter` from the pinned `dart` it runs under.
   - A Bazel build with a warm disk cache does not download intermediate outputs (`--remote_download_outputs=toplevel` is the default since Bazel 7), so an O4 manifest of a cache-hit build lacks them. Compare with `--remote_download_outputs=all` on both sides, or the "only in one side" lists are about materialisation, not content.
   - `mcgen buildgen` keeps the comment above a statement as the file's own; removing the first `load` (the codegen one) removed the file header with it in the 7 generated wiring groups. The headers were restored by hand.

## Counts (no timings)

Actions per mnemonic from `aquery` (`T-0086-AC7_action_counts.md`, raw summaries in `aquery-base/`, `aquery-after/`):

| Build | Before | After | Change | Generator mnemonics before → after |
|---|---:|---:|---:|---|
| B1 sim app (`deps(//app/mini_client:mini_client_ios)`, `--config=sim`) | 92,699 | 6,193 | −86,506 | DartCodegen 157, DartAggregateCodegen 18, FlutterGenL10n 12 → none |
| B2 device App.framework (`--config=device`) | 86,920 | 284 | −86,636 | DartCodegen 157, DartAggregateCodegen 18, FlutterGenL10n 12 → none |
| B3 tests (`tests(//...)` with the lint groups) | 50,124 | 49,628 | −496 | none → none |
| B4 lint (`set(//...)`, `--config=lint`) | 157,670 | 62,733 | −94,937 | DartCodegen 196, DartSqlCodegen 37, DartAggregateCodegen 20, FlutterGenL10n 12 → none |

- `Symlink` actions: B4 139,745 → 46,518; B1 90,221 → 4,444; B2 85,907 → 0. These are the codegen `pkg_roots` links F-0084 counted.
- `DartAnalyzerSummary`: B1 and B2 113 → 0 (only codegen read summaries there); B4 140 → 107.
- `DartFormat`: B3 247 → 234 (the 13 `bdd_test` targets) and B4 329 → 300 (those, the 12 gen-l10n libraries, and the retired `//app/mini_client:_stage`, `//spike/hello:_stage`, `//spike/retrofit_api:_stage_frz` and `//tool/bdd:scaffold`); `DartAnalyze` B4 329 → 326 (`//app/mini_client:_stage`, `//spike/hello:_stage`, `//tool/bdd:scaffold`).
- Executed actions of a clean B4 in a fresh output base (BEP, warm disk cache): 111,290 → 18,779.

Committed generated code (`tool/loc` D8 lines, its "generated, committed" class; physical lines in brackets), 189 files:

| Generator | Files | D8 LOC |
|---|---:|---:|
| freezed | 52 | 18,209 (36,688) |
| json_serializable | in 32 `.g.dart` | 781 |
| retrofit | in 32 `.g.dart` | 1,189 |
| go_router_builder | in 32 `.g.dart` | 504 |
| injectable | 19 | 771 (1,040) |
| gen-l10n | 36 | 3,474 (7,122) |
| BDD tests and suite mains | 37 + 13 | 11,189 (11,447) |
| **Total** | **189** | **36,117 (59,405)** |

The `.g.dart` files hold 3,108 physical lines. Hand-written `source` (29,797 hand + 5,133 scaffold) and `test` (61,774 + 2,269) are unchanged; `tooling` grows by 1,753 (`tool/gen`).

## Implications / actions
- `tool/gen.sh --check --all` is the only staleness guard (a TL merge gate and an engineer gate, not CI). A stale file builds and tests fine, so a missed run is invisible to Bazel.
- New modules: no codegen rule, the library globs `lib/**/*.dart`, gen-l10n options in `l10n.gen.yaml`, `no-dart-format` on a library with gen-l10n output; `mcgen gen` then `mcgen wire`, `mcgen buildgen`, `tool/gen.sh <dir>` (gen already ran it once, wire's flow scope can change the injectable config).
- The analyze overlay of T-0080 is kept: it analyses rendered code before it is written, for `--out` and for modules that are not workspace members, with stand-ins that need no generator for injectable and gen-l10n. With committed outputs it could become "`tool/gen.sh`, then `dart analyze` in place" (P-item proposed in the task file).
- Profiling campaign 2 measures time and memory on this tree; F-0082's codegen hypotheses (H1, H4, H5) no longer apply to our build and stay upstream material (U-0001, U-0002).

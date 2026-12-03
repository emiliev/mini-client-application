# T-0086 narrow Verifier report (ADR-0015 exception: build rules and codegen)

**Verdict: FAIL.** One defect breaks the "never destroy hand-written code" requirement (item 5). A hand-written file in `lib/src/l10n/` whose name starts with the package's l10n file stem, such as `store_home_l10n_ext.dart`, counts as "provably generated". `--check` then reports it as `ORPHAN` and tells you to run `tool/gen.sh`, and write mode deletes it with exit 0. Every other item passes. The fix is narrow (D1).

- Code under test: `75ee6307` (`fleet/T-0086-committed-generated-code`), checked out detached. Baseline: `origin/main` `03146e31`, checked out in a second worktree.
- Bazel always ran through `tool/bazelw` with its own output bases (`/tmp/mc-ob-T-0086-verifier-{base,branch,swap,probe2}`). All outputs were downloaded (`--remote_download_outputs=all`) on every side. Every server was shut down, and the output bases and extra worktrees were deleted afterwards.
- The probes ran in two throwaway worktrees of `75ee6307`. After each probe, the package it touched was restored from the clean checkout and diffed against it; at the end, both whole trees were diffed against the clean checkout and were identical. Nothing outside this folder was changed in this worktree.
- Scripts are in `scripts/`. No timings are reported.

## 1. No generator left in the build: PASS
- **Commands:** `scripts/aq.sh` ran `aquery --output=summary` and `--output=text` on both sides:
  - B1: `--config=sim 'deps(//app/mini_client:mini_client_ios)'`
  - B3: `--output_groups=+dart_analyze,+dart_format 'deps(tests(//...))'`
  - B4: `--config=lint 'deps(//...)'`

  Also: the action executables taken from the text output, the Genrule and DartCompile actions, a grep of every `*.bazel`/`*.bzl` for codegen rules, and `tool/rules_fork.sh check` and `status`.
- **Evidence:** `aquery/{B1,B3,B4}-{base,branch}.mnemonics.txt`, `aquery/exe-B*-branch.txt`, `item1_rules_fork_check.log`.
- **Result:**
  - `origin/main` has DartCodegen 157/180/196, DartAggregateCodegen 18/19/20, DartSqlCodegen 0/37/37 and FlutterGenL10n 12/12/12 (B1/B3/B4).
  - The branch has none of them, and no BDD, step-index or l10n mnemonic.
  - The only executables on the branch are rules_dart and rules_flutter tools: kernel_module, analyzer_summary, import_check, fix_runner, format_runner, kernel_link, copy_tree, compile_wrapper, comma_patch, compile_shader, the flutter tool, and the compiles of `//tool/l10n_check:bin` and `//tool/mc_arch_check:bin`. No build_runner, no shim.
  - The 31 B4 Genrules are the `_pure_srcs_list`/`_engine_srcs_list` lists, `app_config`/`app_config_asset`, and `tool/perf/testdata`. None runs a generator.
  - No BUILD file or macro loads a codegen rule.
  - `MODULE.bazel` queues only `0004`. `rules_fork.sh check` exits 0 ("1 patch(es) apply strictly"; ai_rules_flutter queue empty), and `status` shows that MODULE.bazel matches the queue.
  - There is no `.bazelrc.user`.

## 2. The committed generated files are right: PASS
- **Clean-tree check:** `tool/gen.sh --check --all` prints `GEN_CHECK ok packages=78` and exits 0 (`item2_check_all.log`).
- **Determinism:** two runs of `tool/gen.sh --all` each print 27 `GEN` lines (the 27 packages with generator work), and every line is `wrote 0, … removed 0`. `git status` stays clean (`item2_gen_all_run{1,2}.log`).
- **Committed files against the baseline Bazel outputs:**
  - Method: I built B1, B3 and B4 on `origin/main` myself, with full downloads. `scripts/ref.py` then compared every committed file that matches a generated pattern in a workspace package with the codegen outputs in `bazel-out/*/bin`, excluding the staging, `pkg_roots` and summary-root copies.
  - Result: `committed=189 bazel_outputs=189 equal=188 differ=1 no_bazel_output=0 bazel_only=0`, and no configuration disagrees (`item2_committed_vs_base_bazel.txt`). The one difference is `utility/mc_paging/lib/src/paged_state.freezed.dart`, which confirms the engineer's claim.
- **`paged_state.freezed.dart` (`item2_paged_state_bazel_vs_committed.diff.txt`):** only the `request` field differs, in three places:
  - `==` uses `identical || ==` instead of `DeepCollectionEquality().equals`;
  - `hashCode` passes `request` instead of `DeepCollectionEquality().hash(request)`;
  - the `copyWith` sentinel for `request` is `null` instead of `freezed`.

  These are semantically equivalent:
  - `PageRequest` is a `final class` (`lib/src/page.dart`), so it can never be a collection. `DeepCollectionEquality` then falls back to `DefaultEquality`, which is `==` and `hashCode`.
  - The `copyWith` parameter is a non-nullable `PageRequest`, so `request: null` cannot be passed through the typed interface. Only a dynamic call could tell the two sentinels apart: there, the old file would throw a cast error and the new one keeps the old value.

  The engineer's root cause (the Bazel action did not list `page.dart`, so freezed treated `PageRequest` as unresolved) fits the diff.
- **mc_paging tests:** `test --nocache_test_results //utility/mc_paging/...` runs 6 of 6 targets and all pass (`item2_mc_paging_tests.log`). Every target that depends on mc_paging also passes in the uncached full run (item 8).
- **No missing output:** `scripts/missing.py` (`item2_no_missing_output.txt`) checked:
  - 88 `part` directives;
  - 37 `.feature` files, each with its `_test.dart` and suite main;
  - 12 `l10n.gen.yaml`, each with its output file and one file per ARB locale;
  - 26 `@InjectableInit` hits;
  - 17 files with typed routes, whose `.g.dart` is covered by the `part` check.

  Every hit is a template string or regex literal in `tool/gen` or `tool/mcgen`. No workspace package input lacks its output, and no package keeps an `l10n.yaml`.

## 3. Outputs are unchanged: PASS for the switch itself; the handoff evidence is incomplete (D4)
- **Commands:** `scripts/runs.sh` ran B1 (`build --config=sim //app/mini_client:mini_client_ios`), B3 (`test //...`) and B4 (`build --config=lint //...`) with `--lockfile_mode=error --remote_download_outputs=all`, in a fresh output base per side. `scripts/manifest.py` then hashed every regular first-party file under `bazel-out/*/{bin,testlogs}`, skipping `bin/external` and `*.runfiles`, with the output-base and worktree paths normalised. `scripts/cmp.py` compared the two manifests. B2 was not run.
- **Branch head `75ee6307` against main (`item3_o4_head_vs_main.txt`):**
  - 20,097 files compared, 19,666 identical, 431 differ. 1,321 files exist only on main.
  - 100 files exist only on the branch: `.params` and `.unused_inputs` side files of kernel actions that ran locally, which is materialisation, not content.
  - Of the 431 differences, 247 are `test.cache_status`. These are Bazel bookkeeping files that hold a timestamp, and I excluded them.
  - That leaves 184 differences. Because of the deliberate `paged_state` change, they include 57 kernels (`.dill`/`.kmod`/`.koutline` of mc_paging and everything that depends on it), `mini_client_app.dill`, `mini_client_ios.ipa` with its `unprocessed_archive.zip`, and 46 `test.xml` files of the tests that depend on mc_paging.
  - So at the handoff commit, the claim "no kernel, app binary or test output differs" is not true. It is true for the intermediate commit that carried the Bazel bytes, which F-0086 §1 says was the proof point.
- **To isolate the switch:** I built the head again with only `paged_state.freezed.dart` replaced by main's Bazel bytes (`item3_o4_head_bazel_paged_state_vs_main.txt`).
  - 20,097 files compared, 19,773 identical. The 247 `test.cache_status` files are excluded again, which leaves 77 differences, and no file exists only on the branch.
  - No kernel, app binary, `.analyzed`/fix stamp, `test.log` or `test.xml` differs: all 247 `test.log` and all 247 `test.xml` files are byte-identical to main's.
  - The 77 differences fall into three classes:
    - **21 `*.dart_analyzer_summary.sum`:** the engineer's 19 plus `spike/di_sample` in two configurations, which also holds an injectable config library. These are the library-order class.
    - **15 `*.dart_analyze.format_manifest`:** the engineer's 11 plus 4 under `spike/` (`api_envelope`, `di_sample`, `hello`, `retrofit_api`). The engineer's manifest left out `spike/`.
    - **41 `*.dart_analyze.summary.proj/analysis_options.yaml`:** not among the engineer's 31 (the engineer's manifest seems to skip `.proj` directories). rules_dart's staged summary project used to exclude every codegen output by explicit path. Generated files are sources now, so the list keeps only the pubspec and options entries. The analysis and fix stamps that depend on it are identical, so this is benign, but it is an unlisted class.
  - The one `mini_client_app.dill.flutter_inputs` difference that the engineer reports is B2-only (`darwin_arm64-opt`), and I did not run B2.
  - Every file that exists only on main is a retired output: codegen parts, shards, `.g.part`, `.injectable.json`, `_stage*`, `//tool/bdd:scaffold` (dill, analyzed, import_check, runfiles), `//app/mini_client:_stage` and `//spike/hello:_stage` analysed stamps, and summaries and format stamps of retired or `no-dart-format` targets.

## 4. The staleness guard catches real edits: PASS
- **Commands:** `scripts/probes.sh` and `scripts/dep.sh`. Each edit was made without regenerating; then `tool/gen.sh --check <pkg>`, `tool/gen.sh <pkg>`, `--check` again, and the package was restored and diffed against the clean tree.
- **Evidence:** `item4_staleness_probes.log`, `item4_dependency_probe2.log`.
- **Result:** every seeded edit made `--check` exit 1 and name the right file. Each passed again after regenerating, and each package was restored identical:

  | Edit | `--check` reported |
  |---|---|
  | freezed field (`store.dart` `Product`) | `STALE store.freezed.dart` |
  | json_serializable field (`ApiPage`) | `STALE api_page.g.dart` |
  | retrofit method (`ComicsDetailsApi`) | `STALE comics_details_api.g.dart` |
  | injectable constructor parameter (`StoreHomeRepository`) | `STALE di_initializer.config.dart` |
  | typed route field (`PlaceholderRoute`) | `STALE app_routes.g.dart` |
  | ARB string (`store_home_en.arb`) | `STALE` on the three l10n files |
  | `.feature` scenario | `STALE store_home_test.dart` |
  | deleted `store.freezed.dart` | `MISSING` |
  | deleted `store_home_l10n.feature` | `ORPHAN store_home_l10n_test.dart` plus `STALE bdd_test_main.dart`; the regeneration removed 1 file |
  | deleted `store_home_de.arb` | `ORPHAN store_home_l10n_de.dart` plus `STALE store_home_l10n.dart` |

- **Attempts to fool it:**
  - Touching an input and its output passes, which is correct.
  - A whitespace-only change in a freezed constructor or in a `.feature` step line passes. That is correct: the generator output is unchanged.
  - A dependency's type that dependents embed: making `ApiPage` non-generic in `mc_api_client` makes `--check feature/store/store_home` report `STALE store_home_api.g.dart`. So the dependent is caught when it is in scope. For the same edit, `--check` of `mc_api_client` alone, and `--check --all`, fail because the dependency's own build_runner fails, so the run fails either way.
  - A second variant (`dep.sh`: a hand-written non-generic `fromJson`) left the retrofit output unchanged. `--check --all` passed, but the dependents' committed `.g.dart` would no longer compile against the new signature. That is a compile error Bazel reports, not a staleness case.
  - `--check <pkg>` compares only the packages you name (D5).

## 5. The tool never destroys hand-written code: FAIL (D1)
- **Commands:** `scripts/unowned.sh`. Each shape was planted, then `--check <pkg>`, write mode `<pkg>`, `--check --all` and write mode `--all` were run, and I recorded whether the file survived.
- **Evidence:** `item5_unowned_probes.log`.

  | Shape | All four modes | Acceptable |
  |---|---|---|
  | 1 `store_home/test/feature/manual_widget_test.dart` | `UNOWNED`, exit 1, file kept | yes |
  | 2 `store_home/lib/src/l10n/foo_l10n_ext.dart` | `UNOWNED`, exit 1, kept | yes |
  | 3 `store_home/lib/src/l10n/store_home_l10n_ext.dart` | `--check` (pkg and `--all`): `ORPHAN`, exit 1, plus "Run tool/gen.sh … and commit the result". Write mode (pkg and `--all`): **exit 0, file DELETED** (`removed 1`) | **no** |
  | 4 `store_home/lib/src/notes.g.dart`, named by no `part` | `UNOWNED`, kept | yes |
  | 5 `mc_prelude/lib/src/notes.g.dart` (a package with no generator) | `UNOWNED`, kept | yes |
  | 6 `store_home/lib/src/helpers.g.dart` whose first line is the faked `// GENERATED CODE - DO NOT MODIFY BY HAND` | `--check`: `ORPHAN` plus the advice to regenerate. Write mode: **file deleted**, exit 0 | acceptable by design (the header is the documented proof), see D2 |
  | 7 `store_home/lib/src/di/manual.config.dart` without `@InjectableInit` | `UNOWNED`, kept | yes |
  | 8 `mc_prelude/test/feature/bdd_test_main.dart` (no `.feature` in the package) | `UNOWNED`, kept | yes |

## 6. BDD setup agrees with the BUILD file: PASS
- **Commands:** `scripts/setup.sh` on `spike/bdd_sample`. No real package declares a setup outside `util/` or a `Future<void>` setup, so I made both.
- **Evidence:** `item6_bdd_setup_probes.log`.
- **A.** A new `test/feature/support/async_env.dart` defines `Future<void> bddSetUpAll() async`, and the BUILD file declares it. Without regenerating, `--check` reports `STALE bdd_test_main.dart`. After `tool/gen.sh`, the main imports `support/async_env.dart` and calls `setUpAll(bdd_setup.bddSetUpAll)`, `--check` passes, and `bazel test --nocache_test_results //spike/bdd_sample:bdd_test` passes.
- **A2.** When the async setup throws, the test fails with `StateError: verifier: async setup ran` in `setUpAll`. This proves the main awaits and runs it.
- **B.** BUILD points back to `util/` while the main still imports `support/`: `--check` reports STALE and the Bazel build fails, because the file is not in `srcs`.
- **C.** BUILD declares the setup but the committed main calls none: `--check` reports STALE. Bazel compiles and runs it, and here the scenarios fail only because the fixture set is never registered. A package whose scenarios do not need their setup would pass silently, so only `--check` guards this direction (noted, not a defect).
- **D.** A setup outside `test/feature/`: `tool/gen.sh` refuses (`is not a file under test/feature/`) and the macro `fail()`s at load time.

## 7. mcgen still works end to end: PASS
- **Checks:** `documents/evidence/T-0086/scripts/ac5_checks.sh` (`item7_mcgen_checks.txt`): `gen --check` for the 11 modules, `wire --check` (75 files, 0 out of date), `buildgen --check` (18 BUILD files, 0 out of date), `check --all` (11 modules, 0 drift) and `spec lint --all` (11 specs, 0 errors) all exit 0. This needs `tool/mcgen` resolved first; see "Growth risks".
- **Throwaway module (`scripts/module.sh`, `item7_probe_module_zz_fw_probe.log`), using the form/wizard fixture `zz_fw_probe`:**
  - `mcgen gen` exits 0 and its `tool/gen.sh` step wrote 7 generated files. `mcgen wire` and `mcgen buildgen` exit 0.
  - `tool/gen.sh` then reports `wrote 0, unchanged 7`, `--check` passes, and `mcgen gen --check` reports up to date.
  - The module has 41 files, 7 of them generated, and no codegen word in its BUILD file.
  - `build --config=lint //feature/zz_probe/zz_fw_probe/...` passes. `test --nocache_test_results` passes 3 of 3 targets: `architecture_test`, `bdd_test`, `flow_scope_test`.
  - `feature/zz_probe` was then removed, and the whole tree is identical to the clean checkout.

## 8. The tests are real and the gates pass: PASS
- **Test targets (`item8_test_targets.txt`):** `test --lockfile_mode=error //...` gives 247 on main and 247 on the branch, and the sorted lists of targets are identical. No target appears or disappears. Both runs were disk-cache hits, so I also ran `test --lockfile_mode=error --nocache_test_results //...` on the branch: 247 of 247 executed, all pass (`item8_test_uncached.txt`).
- **`tool/gen` tests:** `cd tool/gen && fvm dart test` passes 36 tests (`item8_tool_gen_tests.log`).
- **Mutations:** in a scratch copy of `tool/gen` (`scripts/mut.sh`, `mut3.sh`; `item8_tool_gen_mutations.log`), I reverted one behaviour at a time. Six mutations, each made the AC1 tests below fail:

  | Mutation | AC1 tests that failed |
  |---|---|
  | M1: no unowned guard (`provablyGenerated` always true) | `_unowned` ×3, `_provably_generated` |
  | M2: STALE never reported | `_stale`, `_stale_input`, `_stale_missing_orphan`, `_setup_check` |
  | M3b: BUILD setup ignored | `_setup_check`, `_setup_mismatch`, `_setup_none` |
  | M4: root resolution never refreshed | `_stale_root_config` |
  | M5: rejected outputs dropped silently | `_rejected_output` |
  | M6: `--check` ignores its findings | `_stale_input`, `_stale_missing_orphan`, `_setup_check` |

  The first M3 form did not compile, so I replaced it with M3b. The scratch copy was identical to the clean `tool/gen` afterwards.
- **CI:** `tool/ci/ci.sh`, run locally with my output base, passes all 11 gates (`item8_ci_local.txt`). No gate log names `tool/gen.sh`, build_runner, gen-l10n or a codegen mnemonic, and the mtimes of the generator work directories (`.dart_tool/mc_gen`) are unchanged across the run. mcgen's tests run `mcgen gen` only in temporary roots without `tool/gen.sh` (`_codegen` is a no-op there), so CI runs no generator.

## Defects, by severity
1. **D1 (high: destroys hand-written code).** `provablyGenerated` (`tool/gen/lib/src/workspace.dart`, the `lib/src/l10n` branch) accepts any `<stem>_*.dart`, where `stem` comes from `output-localization-file`. A hand-written extension file named after the package's l10n file is therefore "provably generated":
   - `--check` reports it as `ORPHAN` and advises regenerating;
   - `tool/gen.sh <pkg>` or `--all` deletes it with exit 0.

   **Repro:** in `feature/store/store_home`, add `lib/src/l10n/store_home_l10n_ext.dart` containing `void f() {}`, then run `tool/gen.sh feature/store/store_home`. The output is `removed 1` and the file is gone. **Fix:** accept only `<stem>.dart` and `<stem>_<locale>.dart` for the locales of the package's ARB files. Add this shape to `T-0086-AC1_unowned`.
2. **D2 (low, design note).** Any file whose first bytes are `// GENERATED CODE - DO NOT MODIFY BY HAND` is deleted by write mode when no generator produces it. That includes a hand-edited copy of a generated file, or a stray copy left by another tool. **Repro:** item 5, shape 6. This is acceptable as the documented proof, but `--check`'s "Run tool/gen.sh" advice should name the files that run will delete.
3. **D3 (low now, grows with the tree).** `levels()` runs only over the packages with generator work, so a transitive edge through a package with none is lost. If x depends on y, and y depends on z, and y generates nothing, then x and z run in the same level. x's generators then read z's old committed outputs, so a write run need not be idempotent, and `--check` compares against a stale view.
   - **Repro:** `scripts/levels_demo.dart` prints `[[c],[b],[a]]` for all three packages, but `[[a, c]]` once b is filtered out, as `_generate` does.
   - **Today:** one real pair, `spike/bdd_sample` → (non-generating) → `mc_l10n_core`, is harmless (`scripts/levels_repo.dart`).
   - **Fix:** compute depths on the whole workspace graph, then filter. Also count dev dependencies, because `test/` codegen exists (`holder_state.freezed.dart`).
4. **D4 (low, evidence accuracy).** F-0086 §2 and AC4 read as if B1 to B4 are identical at the handoff. At `75ee6307`, 57 kernels, the sim `.ipa` and `mini_client_app.dill`, and 46 `test.xml` files differ from main because of the deliberate `paged_state` change. The proof holds only for the commit with the Bazel bytes.

   Separately, 41 `summary.proj/analysis_options.yaml` differences are not in the explained classes, and 2 summaries and 4 format manifests under `spike/` are not counted. **Repro:** `item3_o4_head_vs_main.txt` and `item3_o4_head_bazel_paged_state_vs_main.txt`.
5. **D5 (low, process).** `tool/gen.sh --check <pkg>` compares only the named packages. An edit to a dependency that changes a dependent's generated code is reported only when the dependent is named or `--all` is used (item 4). The merge gate uses `--all`, but the engineer DoD wording should require `--all` too, not the package being edited.

## Growth risks (78 packages to a few hundred)
- **Ordering:** D3 grows with every package that generates nothing but sits between two that do (DS kits, interfaces).
- **Parallel runs:**
  - Write mode keeps its overlays in `.dart_tool/mc_gen/<package name>` of the checkout. Two write runs in the same checkout (two agents, or `mcgen gen` alongside `tool/gen.sh`) share those directories and can clobber each other. I read this in the code but did not probe it.
  - `--check` works in its own temp tree, so it is safe to run in parallel.
  - The build-script cache is shared, and its copy is renamed into place atomically.
- **Clean clone:**
  - `tool/gen.sh` runs `pub get --offline` and stops with a clear message when the pub cache is cold.
  - `mcgen` does not resolve itself: `fvm dart run tool/mcgen/bin/mcgen.dart` without `tool/mcgen/.dart_tool` fails with `Method not found: 'runMcgen'`. This predates T-0086, but `mcgen gen` is now the first step for every new module.
- **Cost:** every `--check --all` copies every member's `lib/` and `test/` (the Dart sources and `.feature` files under `test/`) and regenerates everything. That grows linearly with the tree and runs under every merge gate. One build_runner per package, `cores / 2` at a time, each with its own analyzer: watch memory.
- **The faked header and D1** both get likelier as hand-written helpers pile up next to generated code in `lib/src/l10n/`.

## Not checked
- B2 (the device `App.framework`); its one reported difference (`flutter_inputs`) is unverified.
- A cold-cache build: both sides used the shared disk cache with full downloads, so cache hits stand in for re-execution. Every test ran uncached on the branch.
- Parallel write-mode runs, and a clone with an empty pub cache (both read in the code only).
- The other six archetype probes (only form/wizard was run); the wire and group probes; Android.
- `tool/loc` counts and the format-gate policy, beyond `ci.sh` gate 5 passing.

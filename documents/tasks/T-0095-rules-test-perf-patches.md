# T-0095: Rules-side test performance: patches and upstream reports

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015 **exception (rules patch)**: `/code-review`, one fix round, a narrow Verifier per patch, the TL merge gates, a green CI run, and a timed A/B before a patch stays in the queue |
| Branch | `fleet/T-0095-rules-test-perf-patches` |
| Created | 2026-12-09 |
| Depends on | T-0093 (the pins it patches: `rules_dart-v0.44.0`, `rules_flutter-v0.49.0`), T-0094 step 1 (the evidence), T-0090 (`rules_fork.sh` for the monorepo layout) |
| Related | `documents/evidence/T-0094/step1-*.md`; plan 06 §2.2 (what the update changed for tests); `third_party/rules_patches/README.md`; `documents/upstream/README.md`; F-0093 and U-0006; Q-013 |

## PO request (2026-12-09)
"Have you found any performance issues so far? Patches and reporting upstream issues are appreciated and needed."

## Goal
For each rules-side cost that T-0094 found in `bazel test`, either a patch in our queue with its upstream pull-request draft, or an upstream issue draft with a standalone reproduction. Every draft is ready to file: nothing is filed from this task (Q-013: the PO decides who files).

## The candidates, in order
1. **Per-test `FlutterAssets` and `FlutterExtractLibraryTags`** (`rules_flutter`). 343 actions each in `test //...`, with two distinct asset bundles and one distinct tags output; `FlutterAssets` is the second-largest user of spawn time after the test runs. **Patch:** one asset bundle per distinct asset set and one library-tags action per configuration, shared by the tests that need them. Tests that load no assets should not get a bundle at all, if the rules can know.
2. **Analyzer summaries nothing reads** (`rules_dart`). After T-0094 OPT 1, a test build still runs 285 `DartAnalyzerSummary` actions that no compile, link, import check or test consumes. Find what requests them (an output group, an aspect attached by the test rule or by `.bazelrc`, a dependency of the test macro). If our `.bazelrc` or macros cause it, fix it repo-side and say so; if the rules request them unconditionally, **patch** so they are built only when analysis is asked for.
3. **Every test link stages the whole SDK** (`rules_dart`): the same 16 SDK files, 232 MiB, as inputs of each of the 500 `DartKernelLink` actions, against 5 to 14 MiB of module inputs. Establish what the link reads; a **patch** if the unread files can be dropped or replaced by one shared platform dill; otherwise an issue with the numbers.
4. **Libraries compiled twice across the two test configurations** (71 at v0.44.0; pure-Dart tests against Flutter tests). Upstream has the groundwork (plan 06 §2.2 T3) without the `dart_test` wiring. An **issue** with the list and the counts; a patch only if the wiring is small.
5. **A package's `test/` files are inputs of every test in the package**, and its `pubspec.yaml` too (a `.feature` edit re-runs 7 tests where 1 can observe it). An **issue** asking for a way to narrow test data; note what a repo-side layout change could do instead.
6. **The app and the tests share no compiled library** (167 recompiles in a combined build; `-c dbg` and the app variant against `fastbuild`). Measure what differs between the two configurations' compile actions; an **issue**, or a `.bazelrc` alignment if the difference is ours.
7. **Already drafted, keep current:** U-0006 (macOS: the default Dart 3.14.2 and the prebuilt tools are killed with exit 137, so tools are built from source), U-0001 (codegen re-runs on body-only edits), the asset-loss and l10n opt-out candidates. Give the last two their own draft folders and numbers.

## Rules for a patch
- One fork commit per patch, exported with `tool/rules_fork.sh` into the queue, listed in `MODULE.bazel`; exactly one upstream PR draft per patch (`documents/upstream/U-NNNN-*/` with the patch, the PR text, and a standalone `repro/run.sh` pinned to the upstream tags that shows the cost before and the saving after).
- **Correctness before speed (plan 04 KD-1):**
  - the JUnit case set is unchanged (`tool/perf/junit_cases.py`, every testlogs directory), every test passes, no golden changes;
  - first-party test outputs are unaffected where the patch claims so (state exactly which outputs may differ and why);
  - the fork's own tests for the touched rules pass, with a new fork test for the shared action;
  - an adversarial case per patch: two tests with **different** asset sets still get different bundles; a test whose assets change re-runs; a test that needs a summary still gets it.
- **Counts now, timings later:** actions per mnemonic for a clean `test //...` and for edits E01, E03 and E11, before and after. The TL takes the timed A/B (`tool/perf/run_matrix.py ab`) in a quiet window on AC; a patch that does not pay for itself there is dropped from the queue and kept as a draft.
- The queue is empty today; keeping it small is a goal. Prefer a narrow change upstream is likely to take over a clever one.

## Acceptance criteria
- **T-0095-AC1:** candidates 1 and 2: root cause in the rules' source (file and lines at the pinned version), then a patch or a repo-side fix, with the correctness evidence and the before/after counts. Checks named `T-0095-AC1_*`.
- **T-0095-AC2:** candidate 3: what the link reads, and a patch or an issue.
- **T-0095-AC3:** candidates 4, 5 and 6: issue drafts with standalone reproductions and numbers.
- **T-0095-AC4:** every draft folder is ready to file (issue or PR text, repro, patch where there is one), with no personal paths, hostnames or emails; the upstream index lists them.
- **T-0095-AC5:** the gates pass (`tool/checks/tl_merge_gates.sh`, the whole `tool/ci/ci.sh` locally, `rules_fork.sh check` with the new queue); a finding records what was patched, what was reported and what each is worth in counts.

## Log
- 2026-12-09: Created and dispatched (TL), on the PO's request for patches and upstream reports.
- 2026-12-09 (Engineer): branch from `origin/fleet/T-0093-rules-bump-latest` + `--no-ff` merge of `origin/main` (`e48625ee`; `.bazelrc` merged cleanly, both sides kept). Every count below is on `rules_dart-v0.44.0` / `rules_flutter-v0.49.0`, counts only, one variant per edit, no disk cache, on a loaded shared machine. Driver: export the commit into a private tree, run a clean `test //...` (B3 flags) with a JSON exec log, the JUnit case set (`junit_cases.py collect`), then E01, E03 and E11 (apply, build, revert, rebuild).
- **Baseline at `e48625ee`:** 3,878 spawns: `TestRunner` 500, `DartKernel` 819, `DartImportCheck` 676, `DartKernelLink` 506, `FlutterAssets` 343, `FlutterExtractLibraryTags` 343, `DartOutlineStable` 308, `DartAnalyzerSummary` 281 (+4 SDK), `Genrule` 86, tools 13. 500 of 500 tests pass, 5,592 JUnit cases. `FlutterAssets` has **2** distinct trees (181 + 162) and `FlutterExtractLibraryTags` **1** distinct output, as on the old pins. By summed spawn time (relative only): `TestRunner` 67 %, `FlutterAssets` 12 %, `DartKernel` 7 %, `DartAnalyzerSummary` 6 %, `FlutterExtractLibraryTags` 1 %. E01: 50 spawns (20 tests). E03: 660 (323 tests). E11: 393 (`FlutterAssets` 219, 174 tests).
  - **Not ours, seen once:** in the rebuild after reverting E03, `//feature/discovery/discovery_search:bdd_test` failed one case ("The searches that found something are remembered…", `discovery_search.history` not found) on the unpatched tree. The clean build and the E11 build passed it. Not retried and not root-caused here; for the TL (a load-sensitive product test).
- **Candidate 1, root cause** (`rules_flutter-v0.49.0`):
  - `flutter/private/flutter_test.bzl` `_flutter_test_assets` (lines 227–242 at the pin) calls `flutter_bundle(..., target_platform = "tester", mode = "debug")` for every test. `flutter_bundle.bzl` `_common_args` (229–299) puts the target's `--label` and `--project` on the command line, and `_bundle_pubspec` (218–224) writes a per-target `<name>_bundle/pubspec.yaml` (`name: <package_name>`) when the test has no `pubspec`. The output is per target (`common.bzl` `declare_flutter_assets_dir`, 542–556). So no two tests share an action or an output, and no cache can deduplicate them.
  - **Why the bytes are equal:** all 343 of our tests are pubspec-less. A synthesized root has no `dependencies`, so the tool's package graph reaches no package and bundles no package asset or font. Every tree is the 2 framework shaders, an empty `AssetManifest.bin` and `FontManifest.json`, and `NOTICES.Z`. Only `NOTICES` differs: the 162 tests whose closure reaches `mocktail` get its name. Each action stages 814 to 1,004 inputs: pub `lib/` resources, pubspecs, licences, `mc_fixtures_media`'s images.
  - **Why it was written so:** the rule mirrors `flutter test`, which bundles per project. That is right for a test with a pubspec of its own.
  - **`FlutterExtractLibraryTags`** (`common.bzl` 89–118) reads only the test's own entry file, so its outputs cannot be shared. Moving the scan into the runner (as `dart_test`'s runner reads its test file) would make `main` an input of the test action, and a comment-only edit of a test file would then re-run the test instead of stopping at an unchanged JSON. At 1 % of spawn time: **not patched**, written up in U-0007's "not in this change".
- **Patch 1** (fork commit `aaa14258` → `third_party/rules_patches/ai_rules_flutter/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch`, listed in `MODULE.bazel`; `rules_fork.sh check` passes):
  - a new rule `flutter_test_assets` (the tester's debug bundle, once);
  - a new label flag `//flutter:test_assets` (default `//flutter/private:no_test_assets`: no tree, nothing changes);
  - `flutter_test` uses the flag's tree when its own would hold nothing of its own (no `pubspec`, `pubspec_srcs`, `asset_transformers`, `build_name`, `build_number`, native-assets manifest), and registers no `FlutterAssets`;
  - README section; fork test `//flutter/tests:test_assets_flag_test` (4 analysis tests, including the adversarial case: a test whose pubspec names an asset keeps its own bundle under the flag).
  - **Fork tests:** the new suite and `flutter_prebuilt_test` pass, and `//flutter/tests:all` passes (1,244 pass, 21 skipped), run in the fork with Dart 3.13.5 and `RULES_DART_TOOLS=source` set locally (U-0006; not in the patch). buildifier `-lint=warn` is clean on every touched Starlark file.
  - **Repo-side wiring, proposed for the TL** (a root BUILD target and a `.bazelrc` line; not committed by me): `flutter_test_assets(name = "test_assets", testonly = True, deps = ["@pub_deps//:flutter_test", "@pub_deps//:mocktail"])` in `//:BUILD.bazel` and `common --@rules_flutter//flutter:test_assets=//:test_assets`. With the patch and without the wiring, `aquery` still shows 343 `FlutterAssets` and 343 `FlutterExtractLibraryTags`: the default is unchanged.
  - Upstream draft: `documents/upstream/U-0007-per-test-asset-bundles/` (issue, PR text, patch copy, `repro/run.sh` on the release tags: 1/2/4/8 bundles for 1/2/4/8 tests before, 1 after, 8 of 8 tests pass both ways).
- 2026-12-09 (Engineer, TL decision): **the repo-side wiring is committed** on its own: a root `//:test_assets` (`flutter_test_assets` over `flutter_test` and `mocktail`) and `common --@rules_flutter//flutter:test_assets=//:test_assets` in `.bazelrc`. Both carry a comment that names queue patch `ai_rules_flutter/0001` and U-0007. `aquery` on HEAD: 1 `FlutterAssets` in `deps(tests(//...))`.
  - **If the patch leaves the queue while the line stays,** every command fails at option loading: `Error loading option @rules_flutter//flutter:test_assets: no such target '@@ai_rules_flutter+//flutter:test_assets'`. Checked on a private copy of `e48625ee` (no patch) with this `.bazelrc`. The root BUILD's `load` of `flutter_test_assets` fails as well, so no extra check is needed in `rules_fork.sh` or CI.
- 2026-12-09 (Engineer): **finding draft F-0095** (`discovery_search:bdd_test`, one failed case after the E03 revert, not root-caused, not retried), with the failure output in `documents/evidence/T-0095/F-0095-discovery-search-failure.log`. Root cause is for the TL to dispatch.
- **Candidate 3 (T-0095-AC2): what a link reads.**
  - Every `DartKernelLink` declares the exec SDK's `runtime_files` as inputs and tools: 16 files, 231.7 MiB per link, 114.5 GiB over the 506 links of a clean `test //...`.
  - **Root cause** (`rules_dart-v0.44.0` `dart/private/dart_kernel.bzl` `kernel_link_action`, the `exec_sdk != None` branch): `transitive_inputs = [dep_kmods, exec_sdk.runtime_files]` and `link_tool_depsets = [exec_sdk.runtime_files]`. That was needed while `kernel_link` was a kernel run by `dart`. `1ed775a5` (2026-11-10) made it an AOT snapshot run by `dartaotruntime`, which `aot_tool_launch` already declares, and left the two lines.
  - **Proof the link reads nothing else:** with the narrow fix (runtime files only when the executable is `dart`) in a `rules_dart` fork, every link of a clean `test //...` was forced into the sandbox (`--strategy=DartKernelLink=sandboxed`). 506 links ran sandboxed with 1 SDK file each (4.6 MiB, 2.3 GiB in all), 500 of 500 tests passed, and the JUnit case set was identical (5,592). Counts: `documents/evidence/T-0095/counts/c3-sandboxed-links-clean.json`.
  - **Cost:** locally the links run as persistent workers, whose tool files are not staged per request, and links are 0.3 % of summed spawn time. The saving is per sandboxed link (CI's `--worker_sandboxing`, or any strategy without workers: 15 fewer symlinks per link) and per remote-executed link (a 227 MiB smaller input root). **Not queued** (the TL's call: an issue draft with a proposed fix): `documents/upstream/U-0009-link-stages-dart-vm/` (issue, fork patch `314583ef` with the new test `//dart/tests:aot_tools_test_link_stages_no_vm`, which fails on the release, and a repro: 16 → 1 SDK files per link, the binaries run the same with sandboxed links).
- **Candidate 2: summaries in the aspect's `default` group** (solved on our side by T-0094 OPT 1b; TL: draft only).
  - Re-checked at `rules_dart-v0.44.0`: `dart/private/dart_analyze_aspect.bzl` line 813 `default_outputs = closure_summary_outputs(target, ctx)`, line 822 `OutputGroupInfo(default = default_outputs)`, line 898 `default = default_outputs`. Added in `bef9f255` (2026-10-17) without a stated reason.
  - Draft `documents/upstream/U-0008-analyze-aspect-default-output-group/`:
    - the repro: the aspect attached with no output group builds 8 summaries and the SDK summary (51 spawns against 40 without the aspect); with the patch it builds 0 (40), and `--output_groups=+dart_analyze` is unchanged (60);
    - a fork patch `6438acd8`, which renames the group to `dart_analyzer_summaries`, with the new test `//dart/tests:analyze_summary_group_test`, which fails on the release;
    - the workaround to cite: attach the aspect under a lint config only.
  - `//dart/tests:all` passes with both `rules_dart` fork commits (473).
  - Neither patch is in our queue; the fork's commits stay off `rules_fork.sh export`.
- 2026-12-09 (Engineer): **issue drafts for candidates 4 to 6 and the two older candidates (T-0095-AC3).** Each has a standalone `repro/run.sh` on the release tags, and each was run here.
  - **U-0011, candidate 4: libraries compiled once per test kind.**
    - **Second configuration:** `rules_dart` `dart_test.bzl` `_test_vm_transition` (476–482; `cfg` at 536) sets `//dart/private:vm_product=False` on every `dart_test`, which gives the `-ST-5d9b44f4dbf9` configuration. `flutter_test` stays in the top-level configuration.
    - **What differs in the compile:** target `vm` against `flutter`; the platform dill (VM against Flutter's patched one); the URI scheme and roots; `-Ddart.vm.product=false` and the sanitizer defines; `--check-imports` on the VM side.
    - **Outputs:** not byte-identical. 46 of 52 pairs match in their string tables once the scheme is normalised; 6 pub packages differ further.
    - **Merging:** path mapping or configuration trimming cannot merge them (different commands and inputs). Sharing needs one platform and one scheme, which is upstream's design question.
    - **Count:** 55 labels (23 first-party) in our tooling, against the Verifier's 56.
    - **Workspace side:** nothing causes it on our side; running those pure-Dart tests on `flutter_tester` is not worth 55 compiles.
  - **U-0010, candidate 5: every `test/` fixture is data of every test of the package** (`project_test_files`, documented by upstream as intended). The repro: 3 tests re-run for an edit 1 can observe, and 1 with the workaround (a Bazel package around the fixtures).
    - **Note for T-0094:** the workaround in our BDD packages means a BUILD file in `test/feature/` and changes to `mc_bdd_tests`, `buildgen` and `tool/gen.sh`'s layout. It is worth it only if E13's timed re-runs matter.
  - **U-0012, candidate 6: the app and the tests share no module.**
    - **Why:** only a `-c dbg` app compiles modules (`flutter_kernel_module.bzl` 1136–1141), with its own stem `.app_debug[.tracked]` (1208), on purpose. It adds `--track-widget-creation` and `--output-env-record`, and the configuration differs (dbg against fastbuild). A `fastbuild` app compiles no module (whole-program). Everything else in the compile is the same.
    - **Workspace side:** nothing would make them share. The draft is a question to upstream.
  - **U-0004, silent asset loss:** the repro gives 1 asset bundled, then 0 without `mid`'s pubspec in `data`, with the build green and 0 warnings. Root cause: `flutter_assets_tool.dart` `_packageGraph` (line 535) gives a package without a pubspec input an empty dependency list.
  - **U-0005, no l10n opt-out:** the repro shows an implicit `_gen_l10n` and `_l10n`, 1 `FlutterGenL10n`, and the committed `app_localizations*.dart` dropped from `srcs`.
  - **The `mc_prelude` body edit (TL question):** [`documents/evidence/T-0095/body-edit-fanout.md`](../evidence/T-0095/body-edit-fanout.md). E03 re-runs 323 tests, and the import graph's ideal is 323. Each of those tests' linked kernel contains the changed code, so the test's input changes. Dynamic loading or a base dill would not change that, and nothing in the rules can cut it. The 331 links are 0.3 % of spawn time. Conclusion: reduce the fan-in in the workspace; T-0094 should not chase it in the rules.
- 2026-12-09 (Engineer): **merged `origin/main` `7b8921fb`** (`110be022`, no conflict). `.bazelrc` keeps OPT 1b's `build:lint --aspects`, T-0093's macOS line and the patch 1 flag line.
  - **Re-count:** a clean `test //...` gives 3,591 spawns with the wiring off and 3,249 with it on (`FlutterAssets` 343 → 1). E11 goes from 235 to **16** (219 bundles → 0, 16 test runs both ways). The JUnit case set is identical (5,592). Details: [patch1-counts.md](../evidence/T-0095/patch1-counts.md), last section.
  - **What the queue holds and why:** one patch, `ai_rules_flutter/0001` (U-0007).
    - It is there because the gain needs a rule and a flag that do not exist upstream.
    - It is a no-op without the two-line wiring (`//:test_assets`, the `.bazelrc` flag).
    - It stays only if the TL's timed A/B pays for it.
    - `ai_rules_dart/` is empty: U-0008 is covered by OPT 1b, and U-0009 saves little with persistent workers.
    - Updated the queue's `README.md` and the `MODULE.bazel` comment.
  - **"Empty queue" as a present-tense fact about `main`, for the TL to edit:**
    - `documents/STATUS.md` line 10 ("an empty patch queue");
    - `documents/adr/0020-rules-monorepo-release-pins.md` lines 45 and 52 ("The patch queue is empty", "The queue is empty, so a rules upgrade is a pin change...");
    - `documents/adr/0008-bazel-with-ai-rules.md` line 15 ("the queue is empty since T-0091").
    - Historical statements (plan 06 §3 "After the migration the queue is empty", the T-0024, T-0091 and T-0093 logs, and the `rules_fork.sh` tests of the empty-queue case) stay true as written.
    - `CLAUDE.md` does not say it.
  - **Filing pass (Q-013 answered: the TL files once the measurements are in).**
    - Every issue text is self-contained: no task, finding or draft numbers, no file names of ours, no product names; versions and steps are inline.
    - The patch author is now `Downstream Contributor <noreply@example.invalid>` (the earlier author line named this repository). The queue patch was re-exported from the re-authored fork commit, with code unchanged, and `rules_fork.sh check` passes.
    - The three PR patches are repository-relative. Each applies with `git am` to its tag in a fresh clone of upstream: U-0007 on `rules_flutter-v0.49.0`, U-0008 and U-0009 on `rules_dart-v0.44.0`. Their repros take them with `patch_strip = 2`; re-run, U-0008 and U-0009 give the same after-results.
    - U-0007 has a marked placeholder for the timed A/B.
- 2026-12-09 (Engineer): **gates on `65d1db4f`** (the merge with `origin/main` plus the filing pass), each on its own output base:
  - `tool/checks/tl_merge_gates.sh`: all 21 gates exit 0, 500 of 500 tests pass, 0 dirty files ([merge-gates-65d1db4f.txt](../evidence/T-0095/merge-gates-65d1db4f.txt));
  - `tool/ci/ci.sh`: 14 of 14 PASS ([ci-65d1db4f.md](../evidence/T-0095/ci-65d1db4f.md));
  - `rules_fork.sh check`: `ai_rules_flutter` 1 patch applies strictly on the pin; `ai_rules_dart` queue empty.
  - **Flake check:** the task adds no test target (`//:test_assets` is a build target), so there is nothing new to run 20 times. Every existing test ran with the shared tree in the gates and in the two clean counts.
  - **Repro re-run after the filing pass:** U-0007 with the repository-relative patch gives 1 bundle at every N and 8 of 8 tests pass. U-0006's new repro gives the defaults killed (the module compiler's worker gives no response), and Dart 3.13.5 builds.
  - `.bazelrc.user` is deleted; no Bazel server of this task is running.
- 2026-12-09 (Engineer): **review fix round** (TL `/code-review` on `7e2f7317`). No functional hunk of the queue patch changed.
  1. `.bazelrc` quotes the real error a flag line without the patch gives, and says it fails every command (`common`).
  2. **`tool/checks/T-0095-AC1_one_test_asset_tree.sh` (new).**
     - It asserts that `aquery 'mnemonic("FlutterAssets", deps(tests(//...)))'` holds exactly 1 action, owned by `//:test_assets`.
     - Negative control: the same aquery with `--@rules_flutter//flutter:test_assets=@rules_flutter//flutter/private:no_test_assets` must give one per `flutter_test` (343 today) and none for `//:test_assets`.
     - It takes about 3 s on a warm server, so it is in `tool/checks/tl_merge_gates.sh` (`one_test_asset_tree`, after `dart_matches_flutter`) and is CI gate 15 (`tool/ci/ci.sh`, `tool/README.md`).
  3. **NOTICES drift accepted in writing:** at `//:test_assets`, in U-0007's behaviour change, and in F-0096. To opt a test out, give it a `pubspec`.
  4. F-0095 no longer says a red gate on that test is not evidence against a rules patch.
  5. **Finding F-0096:** what was patched, what was reported and why, what each is worth in counts, the body-edit conclusion, and how to drop the patch.
  6. **U-0006 leads with what its repro prints:** the module compiler killed with the defaults; 3.13.5 alone builds. The fetch-time scanner failure seen here is under its own heading, with its steps.
     - A `flutter.pub` hub case added to the repro did not fail with 3.13.5 alone (a small hub over `path`), so it was not kept in the script, and the issue says the condition is not isolated.
     - Two runs in one directory: `documents/evidence/T-0095/repro-runs/U-0006-run{1,2}.txt`.
  7. **U-0007's repro counts the trees the tests ran with,** from the TestRunner inputs in the execution log after a `bazel clean`, instead of globbing `bazel-bin`. Its usage says `PATCH` takes the repository-relative patch of the report (`patch_strip = 2`), not the queue copy.
     - Run before, then twice with `PATCH`, in one directory: 8 bundles and 8 trees (1 distinct), then 1 bundle and 1 tree, twice; 8 of 8 tests pass each time (`repro-runs/U-0007-run{1,2,3}.txt`).
  8. **U-0010's `step()`** loses the dead assignment, and a second run removes the workaround's `BUILD.bazel` first. Two runs in one directory give 3 re-runs, then 1, both times (`repro-runs/U-0010-run{1,2}.txt`).
  - **AC2 to AC5 are evidence-only:**
    - **AC2** (what the link reads): the sandboxed-links run is a one-off measurement, not a property of our tree. U-0009 is not in our queue, so there is nothing to keep checking.
    - **AC3** (issue drafts): drafts with their repro outputs; nothing in our build changes.
    - **AC4** (drafts ready to file): text and patch hygiene, checked by the `git am` pass and the path, host and e-mail greps.
    - **AC5** (gates and finding): the gate runs themselves and F-0096.
- 2026-12-09 (Engineer): **the Verifier passed `7e2f7317`**: [verification-report.md](../evidence/T-0095/verifier/verification-report.md), cherry-picked (`7e2f7317..331733bb`, files under `documents/evidence/T-0095/verifier/` only). Its low findings, folded into this round:
  - **Rollback wording.** With the patch out of the queue and the flag line kept, `bazel query <one target>` still exits 0. Every build, test and cquery fails at option loading, and so does any query that loads the root package (`query //...`). Corrected in `.bazelrc`, F-0096 and U-0007's README. The two earlier log lines here that say "every command" are superseded by this one.
  - **Flag off and cache keys** (in F-0096 and U-0007's `pr.md`). The 343 `RepoMappingManifest` actions get new action keys while their files stay byte-identical. The likely reason is the new implicit `_test_assets` dependency of every `flutter_test`, unconfirmed in Bazel's source. The upgrade re-runs those internal writes once, and no test.
  - **Hygiene of `documents/upstream/`.**
    - The repository's name is gone from the cover sheets, evidence files and old repros: replaced by "downstream", and the app's file names by descriptions.
    - The patches of U-0001, U-0003, U-D-retrofit, U-D-injectable and U-D-bdd carry `Downstream Contributor <noreply@example.invalid>`, headers only, and U-D-retrofit's `Co-Authored-By` address is removed.
    - They still apply with `git am` on a fresh clone at `e7163aab` (v0.28.3, re-rooted under `rules_dart/`): U-D-retrofit, U-D-injectable, U-D-bdd, then U-0001 in that order, and U-0003 alone.
- 2026-12-09 (Engineer): **gates on `71cd04c2`** (the fix round plus the Verifier's commits): `tl_merge_gates.sh` 22 of 22 exit 0 (the new `one_test_asset_tree` included), 0 dirty files, 500 of 500 tests pass (all cached from the disk cache; no test input changed in this round) ([merge-gates-71cd04c2.txt](../evidence/T-0095/merge-gates-71cd04c2.txt)); `ci.sh` 15 of 15 PASS ([ci-71cd04c2.md](../evidence/T-0095/ci-71cd04c2.md)). `.bazelrc.user` absent; no server of this task running.

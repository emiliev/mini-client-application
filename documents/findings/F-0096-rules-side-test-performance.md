# F-0096: rules-side test performance: one queue patch, three patched drafts, six reports

- **Date:** 2026-12-09
- **Author:** crew: Engineer (T-0095)
- **Type:** Benchmark, Library behaviour
- **Related:** T-0095, T-0094 (step 1, OPT 1b, OPT 2), T-0093, ADR-0020, upstream drafts U-0004 to U-0012

## Summary
- **Patched, in our queue: per-test asset bundles** (`ai_rules_flutter/0001`, U-0007).
  - Every `flutter_test` ran its own `FlutterAssets`, and the 343 trees had 2 distinct contents. The patch adds a rule, `flutter_test_assets`, and a flag, `--@rules_flutter//flutter:test_assets`. Our wiring is `//:test_assets` plus one `.bazelrc` line.
  - On `main` with T-0094 OPT 1b and OPT 2 (merge `110be022`): a clean `test //...` goes from 3,591 to 3,249 spawns, and E11 (an asset edit) from 235 to 16. Same JUnit cases (5,592), all pass.
  - The queue holds this one patch because the gain needs a rule and a flag upstream does not have. It stays only if the TL's timed A/B pays for it.
- **Patched in a draft only, not queued:**
  - **U-0008, the analyze aspect's `default` output group** builds analyzer summaries whenever the aspect is attached: 285 spawns of a clean `test //...`, read by nothing. Our side already avoids it: T-0094 OPT 1b attaches the aspect under `build:lint` only.
  - **U-0009, every `DartKernelLink` declares the Dart VM and SDK snapshots** (16 files, 232 MiB per link, 114.5 GiB over 506 links) that the AOT `kernel_link` never reads. With persistent workers that costs little (links are 0.3 % of spawn time); it matters for sandboxed links and remote execution.
- **Reported only, no patch:**
  - **U-0004, silent asset loss** without a library's own `pubspec.yaml` in `data` (S1; our CI gate 12 guards it).
  - **U-0005, no opt-out from gen-l10n** (our gate 13 guards it).
  - **U-0006, macOS `dartaotruntime` exit 137** (T-0093's workaround).
  - **U-0010, every `test/` fixture is data of every test of the package:** E13 re-runs 7 tests where 1 can observe the change.
  - **U-0011, a pure-Dart library compiled once per test kind:** 55 of 819 module compiles, and 2 compiles per body edit in a shared library.
  - **U-0012, the debug app and the tests share no module:** works as designed; a question to upstream.
- **Not patched: `FlutterExtractLibraryTags`** (343 actions, 1 % of spawn time). Its input is each test's own entry file, and moving the scan into the runner would make a comment-only test edit re-run the test.
- **A body edit in a core library re-runs every test that imports it, and nothing in the rules can cut that.** E03 (`mc_prelude`) re-runs 323 tests, exactly the import graph's ideal. Each of those tests' linked kernel contains the changed code. Neither dynamic loading nor a base dill would change it. The lever is the workspace's fan-in.

## Evidence
- Counts and correctness: `documents/evidence/T-0095/patch1-counts.md`, `counts/`; gates: `merge-gates-65d1db4f.txt`, `ci-65d1db4f.md`.
- The fan-out argument: `documents/evidence/T-0095/body-edit-fanout.md`.
- Each draft has a standalone `repro/run.sh` on the release tags (`rules_dart-v0.44.0`, `rules_flutter-v0.49.0`), run here before and, where there is a patch, after.
- Named check: `tool/checks/T-0095-AC1_one_test_asset_tree.sh` (TL merge gate, CI gate 15). It requires exactly 1 `FlutterAssets` in `deps(tests(//...))`, owned by `//:test_assets`; its negative control (the flag at its default) gives 343.

## What each is worth, in counts (clean `bazel test //...`, 500 tests)
| Item | Spawns it removes or adds | Where |
|---|---|---|
| U-0007 shared asset tree | −342 (`FlutterAssets` 343 → 1); E11 −219 | in our queue |
| U-0008 summaries in `default` | −285 when the aspect is attached at all | OPT 1b already |
| U-0009 link inputs | 0 spawns; −15 sandbox links and −227 MiB of declared input per link | draft |
| U-0011 compiled per test kind | 55 module compiles; +1 compile per body edit in a shared library | report |
| U-0010 `test/` fixtures as data | E13: 7 test runs where 1 is needed | report |
| `FlutterExtractLibraryTags` | 343 small spawns | left alone |

## Accepted behaviour change: the shared tree's `NOTICES`
- Every test that uses `//:test_assets` sees that tree's `NOTICES.Z` (the licences of `flutter_test`, `mocktail` and `@pub_deps//packages:main`), not one built from its own closure.
- Today that adds one name (`mocktail`) for 181 tests, and no test reads `NOTICES`.
- A test that later reads `LicenseRegistry` or opens `showLicensePage`, or a new licensed dev dependency, would see the shared tree's notices.
- **To opt a test out,** give it a `pubspec`: a test with one bundles its own tree.
- The TL accepted this (T-0095); it is written at the target and in U-0007.

## With the flag off, is the patch a no-op for cache keys? Almost
The Verifier compared the patched rules with the flag at its default against the unpatched rules. Every spawn, output and test is the same, with one exception: the 343 `RepoMappingManifest` write actions, one per Flutter test, get different action keys. The `.repo_mapping` files they write are byte-identical.
- **The likely reason (not confirmed in Bazel's source):** every `flutter_test` gains an implicit dependency, the `_test_assets` attribute. It points at the label flag `@rules_flutter//flutter:test_assets` and its default `//flutter/private:no_test_assets`. Our reading is that the manifest action's key covers the target's dependency closure, not only the bytes it writes.
- **The cost:** upgrading to the patched rules re-runs those 343 internal file writes once. They are not spawns, and the tests do not re-run, because the files they read are the same bytes.

## How to drop the patch
Remove, in one commit:
1. the queue file `third_party/rules_patches/ai_rules_flutter/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch` and its line in `MODULE.bazel`'s `patches`;
2. `//:test_assets` (and its `load`) in the root `BUILD.bazel`;
3. the `--@rules_flutter//flutter:test_assets` line in `.bazelrc`;
4. the check `tool/checks/T-0095-AC1_one_test_asset_tree.sh`, its line in `tool/checks/tl_merge_gates.sh`, CI gate 15 in `tool/ci/ci.sh`, and its row in `tool/README.md`.

Leaving step 3 without step 1 makes every build, test and cquery fail at option loading, and any query that loads the root package (a query of one other target still passes) ("no such target `@@ai_rules_flutter+//flutter:test_assets`"). Then run `tool/rules_fork.sh check` (an empty queue) and the merge gates.

## Implications / actions
- The TL times U-0007 (clean `test //...` and E11, with and without the wiring; E01 and E03 as controls), fills the placeholder in its `issue.md`, then files the drafts (Q-013).
- For T-0094: fewer test re-runs after edits have to come from the workspace (test utilities, step library, barrels, `test/feature/` layout), not from the rules.

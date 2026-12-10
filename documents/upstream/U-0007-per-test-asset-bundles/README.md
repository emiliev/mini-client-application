# U-0007: every `flutter_test` bundles its own asset tree

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/193 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script and patch).

- **Title:** Every `flutter_test` bundles its own `flutter_assets/`, the same bytes for each test without a pubspec
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** yes. `patch/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch` applies with `git am` to `rules_flutter-v0.49.0` (checked on a fresh clone, T-0095); its author line is neutral (`Downstream Contributor <noreply@example.invalid>`). Open the issue first, then the PR from that commit, with the body in `pr.md`.
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).
- **Before filing:** fill the marked timed A/B placeholder in `issue.md` (the TL, after the window).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_flutter` |
| Base | `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), with `rules_dart-v0.44.0` |
| Kind / severity | perf / S3 (343 actions with 2 distinct outputs; about 12 % of a clean test build's summed spawn time) |
| Found by | T-0094 step 1 (kernel anatomy); root cause and patch T-0095 |
| Patch | [`patch/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch`](patch/): the commit of queue patch `third_party/rules_patches/ai_rules_flutter/0001-…` (T-0095), exported relative to the repository root for `git am` (the queue copy is relative to `rules_flutter/` for Bazel). Neutral author |
| Status | **PR draft**: root cause in the source, standalone repro on the release tags (before and after), fork tests, downstream counts. Timed A/B pending (TL). Nothing is filed (Q-013) |

Files:
- [`issue.md`](issue.md): the issue, with the analysis;
- [`pr.md`](pr.md): the PR text;
- [`evidence.md`](evidence.md): the the downstream repository counts and the repro output;
- [`repro/run.sh`](repro/run.sh): the standalone workspace (`PATCH=` for the after case).

**Our side.** The patch changes nothing until a repository sets the flag. the downstream repository sets it (commit `2273a8bf`, T-0095):
- a root `flutter_test_assets(name = "test_assets", testonly = True, deps = ["@pub_deps//:flutter_test", "@pub_deps//:mocktail"])`;
- `common --@rules_flutter//flutter:test_assets=//:test_assets` in `.bazelrc`.

Both lines name the queue patch. Without the patch, every build, test and cquery fails at option loading, and any query that loads the root package (no such target `@rules_flutter//flutter:test_assets`).

With these `deps`, the shared tree is byte-identical to the tree 162 of our tests bundled before. The other 181 get one more name (`mocktail`) in `NOTICES.Z`; none of our tests reads `NOTICES` (TL: accepted).

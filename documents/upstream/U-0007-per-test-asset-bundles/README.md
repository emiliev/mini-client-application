# U-0007: every `flutter_test` bundles its own asset tree

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_flutter` |
| Base | `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), with `rules_dart-v0.44.0` |
| Kind / severity | perf / S3 (343 actions with 2 distinct outputs; about 12 % of a clean test build's summed spawn time) |
| Found by | T-0094 step 1 (kernel anatomy); root cause and patch T-0095 |
| Patch | [`patch/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch`](patch/), a copy of `third_party/rules_patches/ai_rules_flutter/0001-…` (queue patch 1, T-0095); neutral author |
| Status | **PR draft**: root cause in the source, standalone repro on the release tags (before and after), fork tests, counts on mini-client. Timed A/B pending (TL). Nothing is filed (Q-013) |

Files:
- [`issue.md`](issue.md): the issue, with the analysis;
- [`pr.md`](pr.md): the PR text;
- [`evidence.md`](evidence.md): the mini-client counts and the repro output;
- [`repro/run.sh`](repro/run.sh): the standalone workspace (`PATCH=` for the after case).

**Our side.** The patch changes nothing until a repository sets the flag. mini-client sets it (commit `2273a8bf`, T-0095):
- a root `flutter_test_assets(name = "test_assets", testonly = True, deps = ["@pub_deps//:flutter_test", "@pub_deps//:mocktail"])`;
- `common --@rules_flutter//flutter:test_assets=//:test_assets` in `.bazelrc`.

Both lines name the queue patch. Without the patch, every command fails at option loading (no such target `@rules_flutter//flutter:test_assets`).

With these `deps`, the shared tree is byte-identical to the tree 162 of our tests bundled before. The other 181 get one more name (`mocktail`) in `NOTICES.Z`; none of our tests reads `NOTICES` (TL: accepted).

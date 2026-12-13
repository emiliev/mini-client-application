# Rules patch queue (plan 03 KD2, T-0024)

Patches against our two pinned rule sets, applied by the override's `patches = [...]` (with `patch_strip = 1`) in `MODULE.bazel`.

**Current state (T-0091, ADR-0020):**
- Both modules are pinned with `archive_override` to the `rules_dart-v0.44.0` and `rules_flutter-v0.49.0` release archives (T-0093; T-0091 pinned 0.38.0 / 0.42.0) of the `Mivr/ai_rules_dart` monorepo. Each override carries a `# rules_fork:` comment.
- **The queue holds five patches** (T-0095, T-0097):
  - `ai_rules_flutter/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch`: the rule `flutter_test_assets` and the flag `--@rules_flutter//flutter:test_assets`. A `flutter_test` that bundles nothing of its own (no pubspec) then runs with one shared asset tree instead of its own `FlutterAssets` action: 343 → 1 in a clean `test //...`. It is used by `//:test_assets` (root `BUILD.bazel`) and one `.bazelrc` line; drop all three together. Upstream draft `documents/upstream/U-0007-per-test-asset-bundles/`. It stays only if the TL's timed A/B shows the gain.
  - `ai_rules_dart/0001-perf-analyze-opt-in-summaries-for-a-package-split-ac.patch` (T-0097 step 3): upstream's own fix of our #237 (U-0014), their PR #242, commit `817cfdfc` on `main` (unreleased), backported with upstream's message and author. **Only the three files the release archive ships** (`dart/BUILD.bazel`, `dart/private/dart_analyzer_summary.bzl`, `docs/ARCHITECTURE.md`): the `rules_dart-v0.44.0` archive has no `ai-docs/` and no `dart/tests/`, so upstream's test fixtures and analysis tests and its `ai-docs` note cannot be applied by Bazel (a patch that touches them fails the fetch: "Cannot find file to patch"). They stay in the fork (branch `fork-full` of the fork dir) and are run there (T-0097 task log).
  - `ai_rules_dart/0002-…` (upstream #291, `ee5a95f3`: a target that depends on two siblings of a split package, one holding the other, gets a summary), `0003-…` and `0004-…` (upstream #295, `b54f2a49` and `193d770f`: a target on a diamond of siblings, `{a, x}` and `{a, y}` over a shared `a`, gets one too; `0004` documents a parameter). Our own follow-up #283 (U-0015) and upstream's diamond issue #292 led to them. Same rules as `0001`: upstream's message and author, trimmed to the files the release archive ships (upstream's fixtures, `ai-docs` and `tools/inventory` changes stay in the fork). **All four leave at the next bump**, with the `.bazelrc` flag line. The upstream commit also carried unrelated changes outside `rules_dart/`, reverted upstream by `57a5c090`; they are not taken either. It adds the opt-in flag `--@rules_dart//dart:analyzer_split_summaries`, set by one `.bazelrc` line, so the tests that reach the split `mc_test_utils` / `mc_test_steps` targets are analysed against summaries again (F-0100). **Temporary: it leaves at the next bump** (the release that contains #242), with its `.bazelrc` line; the timed window 7 decides whether it stays until then. U-0008 and U-0009 still have `rules_dart` patches in their draft folders, deliberately not queued.
  - The old `0001` to `0003` left with ADR-0019; their patches are in `documents/upstream/U-D-*`. `0004` is fixed upstream by `529a3827`; it is kept in `documents/upstream/U-0003-per-target-symlink-staging/patch/`.
- A new patch is relative to the module directory, `rules_dart/` or `rules_flutter/` (see "To move the pin" below).

- `ai_rules_dart/` and `ai_rules_flutter/` hold `NNNN-<slug>.patch`, one file per commit, in `git format-patch` form. Each patch is exactly one upstream PR draft in `documents/upstream/` (D12).
- Never hand-edit a patch. Change the fork commit and re-export.
- The `BUILD.bazel` in each directory exports the patch files so `MODULE.bazel` can name them as labels.

## Workflow

```sh
tool/rules_fork.sh checkout ai_rules_dart   # clone the pin, apply the queue, write .bazelrc.user
# edit and commit in the fork dir (printed by checkout); builds now use the fork via --override_module
tool/rules_fork.sh export ai_rules_dart     # rewrite the queue from the fork's commits (pin..HEAD)
# paste the printed `patches = [...]` into the git_override, delete the fork dir or .bazelrc.user, build
tool/rules_fork.sh status
```

`MC_FORK_DIR` moves the fork dirs (default `~/.cache/mc-bazel/forks/<worktree>/`). They are outside the repo on purpose: a Bazel package inside it would be picked up by `//...`.

## Rules

- `.bazelrc.user` is git-ignored. The committed `MODULE.bazel` must build `//...` without it, so delete the file (or the line) before you hand off.
- Text patches only. `export` refuses a binary change and names the file.
- Bazel's patcher is lenient and can silently drop a stale hunk (F-0022). `check` and `checkout` replay the queue with `git am`, which is strict.
- Run `tool/rules_fork.sh check` before merging any queue change (strict `git am` replay on the pin; names the first bad patch).
- **To move the pin** (T-0090). Both forms work, and both modules can come from one repository (`Mivr/ai_rules_dart` holds `rules_dart/` and `rules_flutter/`, plan 06):
  - **`git_override`**: change `commit` (and `remote`); for a module in a subdirectory, set `strip_prefix = "rules_dart"` (or `"rules_flutter"`). The tool reads the subdirectory from `strip_prefix`.
  - **`archive_override`** (a release archive, as in upstream's release notes): `urls`, `integrity` and `strip_prefix` (the archive's top directory, e.g. `rules_dart-0.36.0`). An archive names no repository, so add **exactly one** comment line inside the block, which the tool needs for `check`, `checkout` and `export`:

    ```starlark
    archive_override(
        module_name = "ai_rules_dart",
        # rules_fork: remote=https://github.com/Mivr/ai_rules_dart.git commit=<40-hex sha of the tag> subdir=rules_dart
        urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.36.0/rules_dart-v0.36.0.tar.gz"],
        integrity = "sha256-…",
        strip_prefix = "rules_dart-0.36.0",
        patch_strip = 1,
        patches = [],
    )
    ```

    - `commit` must be the commit the archive was cut from (the tag's commit). `check` enforces this: the first url must be a release download (`…/releases/download/<tag>/…`), and `<tag>` must resolve to `commit` in the pin clone. When the clone lacks the tag, the tool fetches it once from `remote`. A bumped url with a stale comment fails, naming the tag and both commits. Bazel itself ties `integrity` to the url.
    - `subdir` is optional; without it the module is the repository root.
    - Values hold no spaces. For a subdirectory with a space, use `git_override(strip_prefix = …)`, which handles it.
    - Without the comment, or with a url that names no tag, `check` fails and prints what it needs, even with an empty queue.
  - **What `check` does with an empty queue** (the planned state after T-0091): it validates the pin's format, and it never fetches. If a fork dir or the pin cache already has the commit, it also verifies that the commit and the subdirectory exist and that the url tag is the commit. Its second output line says which of these it verified. It proves nothing about patches, because there are none.
  - **Moving a pin to another repository** (for example `ai_rules_flutter` from `Mivr/ai_rules_flutter` to `Mivr/ai_rules_dart`): the pin cache is repointed to the remote `MODULE.bazel` names now, and the commit is fetched from there. A fork dir is used only if it already has the commit; otherwise run `checkout` again.
  - Then `checkout` (it fails naming the first patch that no longer applies), fix in the fork, `export`, and `check`.
  - **With a subdirectory**, the fork dir is the whole repository, and `.bazelrc.user` points at `<fork>/<subdir>`. Queue patches stay **relative to the module directory**: Bazel applies them after `strip_prefix`. `check` and `checkout` re-root them with `git am --directory=<subdir>`, and `export` writes them with `format-patch --relative=<subdir>`. `export` refuses a fork commit that touches files outside the subdirectory, naming them.
  - `status` prints a `form:` line (override form, remote, module subdir) only for an `archive_override` or a subdirectory. A plain `git_override` reports exactly what it did before T-0090.
  - Tests: `tool/test/rules_fork_test.sh` (T-0024) and `tool/test/rules_fork_monorepo_test.sh` (T-0090). Both are local, and each runs a few real Bazel builds.
- **No fork `MODULE.bazel.lock` in queue patches** (TL decision, 2026-11-24). Our builds never read a dependency's lockfile, and a lock hunk goes stale silently when patches stack (the T-0029 Verifier showed a wrong hash surviving `check`). Run fork-side tests with `--lockfile_mode=update`; an upstream PR draft regenerates the fork lock for that PR only.
- When patches touch the same file (for example `dart/ext/pubspec.yaml`, `pubspec.lock`, `docs/ext.md`), the later task rebases its fork commit onto the merged queue, **re-resolves** `dart/ext/pubspec.lock` (never hand-merge it), re-exports, and runs `check`.

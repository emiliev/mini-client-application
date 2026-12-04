# T-0090: `tool/rules_fork.sh` for the monorepo layout and `archive_override` (plan 06, step M1)

| Field | Value |
|---|---|
| Status | Done (merged 2026-12-04 `8042cf16`) |
| Owner | crew: Engineer (Opus, reusing the T-0088 engineer) |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates |
| Branch | `fleet/T-0090-rules-fork-new-layout` |
| Created | 2026-12-04 |
| Depends on | T-0088 (plan 06) |
| Related | plan 06 §5 (M1), ADR-0020; `third_party/rules_patches/README.md`; `tool/checks/tl_merge_gates.sh` (it runs `rules_fork.sh check`) |

## PO decision (2026-12-04)
"Complete wave 5, then bump rules to latest available version. Then stop and start working on the profiling." This task is the small step that has to land before the pins can move.

## Goal
`tool/rules_fork.sh` works on today's `main` and on the tree after the migration. After the migration both modules come from one repository (`Mivr/ai_rules_dart`, subdirectories `rules_dart/` and `rules_flutter/`), are pinned with `archive_override` (or `git_override` with `strip_prefix`), and the patch queue is empty. `check` is a merge gate, so it must not break when the pins move.

## Scope
- **In:**
  - `pin_field`, or its replacement, reads both forms: `git_override(commit, remote, strip_prefix?)` and `archive_override(urls, integrity, strip_prefix)`. For `archive_override`, the fork remote and commit come from a structured comment next to the override; define the format and document it.
  - `checkout` and `check` apply queue patches inside the module's subdirectory (`git am --directory=<strip_prefix>`).
  - `check` passes with an empty queue and with either override form; `status` reports the pin, the form, the queue and whether the patches match.
  - `export` writes patches relative to the module subdirectory.
  - Tests in `tool/test/` (shell), with names carrying `T-0090-AC1` to `-AC3`, on fixture repositories; no network.
  - `third_party/rules_patches/README.md`: the "To move the pin" section for both forms.
- **Out:** moving the pins (T-0091), `MODULE.bazel` changes.

## Acceptance criteria
- **T-0090-AC1:** on `origin/main` as it is (one `git_override` per module, one queued patch), `check`, `status` and `checkout` behave exactly as before.
- **T-0090-AC2:** on a fixture with `archive_override` and `strip_prefix`, and on one with `git_override(strip_prefix)`: `check` passes with an empty queue, and a fixture patch that touches the subdirectory applies strictly; a patch that does not apply fails naming it.
- **T-0090-AC3:** `export` round-trips a fork commit in a subdirectory into a patch that `check` accepts.
- **T-0090-AC4:** the gates pass (`tool/checks/tl_merge_gates.sh`; the existing `tool/test` scripts); the README section is updated.

## Log
- 2026-12-04: Created and dispatched (TL).
- 2026-12-04 (Engineer, paused by the PO):
  - **AC1 baseline captured on `origin/main` `d2b2606e`** (scratch, `/tmp/mc-T-0090-eng/before/`, to be copied into `documents/evidence/T-0090/`):
    - `check`: 1 patch strict on `e7163aab`; flutter queue empty;
    - `status`;
    - `checkout ai_rules_dart`: 1 patch applied, fork tree `bd837674…`, `.bazelrc.user` written and then deleted.
  - **WIP, committed untested** (`bash -n` only): `tool/rules_fork.sh` gets:
    - `override_block` and `load_pin`, which read `git_override(commit, remote, strip_prefix?)` and `archive_override(...)` with one in-block comment, `# rules_fork: remote=<url> commit=<40-hex> subdir=<dir>`;
    - `git am --directory=<subdir>` in `checkout` and `check`;
    - the override pointing at `<fork>/<subdir>`;
    - `export` with `format-patch --relative=<subdir>`, refusing changes outside the subdir;
    - `status` printing a `form:` line only for the new layouts, so `main`'s output stays byte-identical.
  - **Next step:**
    1. Run `tool/test/rules_fork_test.sh` (the T-0024 suite) to confirm AC1, and re-run `check`, `status` and `checkout` on `main` and diff them against the baseline.
    2. Add the T-0090-AC2 and AC3 fixture tests to `tool/test/rules_fork_test.sh`: a monorepo fixture with `rules_x/`, in `git_override(strip_prefix)` and `archive_override` (a `file://` tarball) forms; an empty-queue check, a good patch, a bad patch named, an export round trip; plus one Bazel build per form proving the patches apply after `strip_prefix`.
    3. Update the README section "To move the pin", run `tool/checks/tl_merge_gates.sh`, and hand off.
  - No Bazel server was started for T-0090. No newer upstream tags were inspected yet for T-0091 (the TL names `rules_dart-v0.38.0` / `rules_flutter-v0.42.0`; not checked).
- 2026-12-04, later (Engineer, resumed):
  - The T-0024 suite found one behaviour change: `status` died for a module with no override, where it used to print an empty pin. Fixed; `status` now reports the empty pin as before.
  - **AC1:** `check`, `status`, `checkout`, the written `.bazelrc.user`, the fork's commit list and its tree are byte-identical to the baseline.
  - Added `tool/test/rules_fork_monorepo_test.sh` (20 cases, both forms, 2 real Bazel builds).
  - Updated the README section.
  - Ran `tool/checks/tl_merge_gates.sh` after merging `origin/main` `01dd54eb`: all gates pass.
  - Real-world check: the new `rules_fork.sh` against a scratch copy of the tree with both modules on `archive_override` (rules_dart-v0.38.0 / rules_flutter-v0.42.0) re-roots `0004` under `rules_dart/` and names it as not applying. With the queue empty, `check` and `status` pass.

## Outcome
- **Status:** Done, handed off for TL review.
- **Changes:**
  - `tool/rules_fork.sh`:
    - `override_block` and `load_pin` replace `pin_field` and read both override forms;
    - archive pins carry one in-block comment, `# rules_fork: remote=<url> commit=<40-hex> subdir=<dir>`;
    - `git am --directory` in `checkout` and `check`;
    - the override path is `<fork>/<subdir>`;
    - `export` uses `--relative=<subdir>` and refuses changes outside the subdir;
    - `status` prints a `form:` line only for the new layouts.
  - `tool/test/rules_fork_monorepo_test.sh` (new).
  - `third_party/rules_patches/README.md`, "To move the pin".
- **Tests:** the existing T-0024 suite is unchanged and passes 21/21; none was deleted, skipped or weakened.

| AC | Evidence |
|---|---|
| T-0090-AC1 | `documents/evidence/T-0090/T-0090-AC1_compare.txt` (6 outputs IDENTICAL; `before/` and `after/`); `T-0024-suite.txt` (21 passed) |
| T-0090-AC2 | `tool/test/rules_fork_monorepo_test.sh`: `T-0090-AC2_{G,A}_check_passes_with_empty_queue`, `_status_reports_form_and_subdir`, `_bazel_applies_patch_after_strip_prefix`, `_check_rejects_bad_patch_naming_it`, `T-0090-AC2_archive_override_without_comment_fails_with_format`, `T-0090-AC2_missing_subdir_fails_naming_it`; log `T-0090-AC2-AC3_monorepo_suite.txt` (20 passed); real pins: `T-0090-AC2_real_new_pins_check.txt` |
| T-0090-AC3 | the same suite: `T-0090-AC3_{G,A}_checkout_overrides_module_subdir`, `_export_writes_module_relative_patch`, `_check_accepts_exported_patch`, `_checkout_replays_queue_into_subdir`, `_export_refuses_change_outside_subdir` |
| T-0090-AC4 | `documents/evidence/T-0090/gates/summary.txt` (all gates EXIT 0, 429 tests, dirty files 0); README section updated |

- **Scope added by the TL in review:** `tool/README.md`, the `rules_fork.sh` section (done in the fix round).

### Fix round (TL `/code-review`, 2026-12-04)
| # | Finding | Fix | Test (`tool/test/rules_fork_monorepo_test.sh`) |
|---|---|---|---|
| 1 | A pin cache keeps the `origin` it was cloned from, so a pin moved to another repository fails "cannot fetch pin" | `pin_clone` repoints the cache's `origin` to the remote `MODULE.bazel` names now and fetches from that remote; a fork dir is used only if it already has the commit | `T-0090-AC2_check_repoints_stale_pin_cache_to_new_remote` |
| 2 | With `archive_override`, nothing tied the comment's `commit` to `urls`/`integrity` | **Chosen:** the first url must be a release download (`…/releases/download/<tag>/…`), and `<tag>` must resolve to `commit` in the pin clone. **Cost:** no network when the clone has the tag; one `git fetch <remote> tag <tag>` otherwise (never for an empty queue, which reports "not verified" instead). **Not covered:** a tag force-moved upstream after the archive was cut. The archive bytes are not compared with the tree, because Bazel ties `integrity` to the url and release archives omit test directories, so a tree comparison would need an exclusion list | `T-0090-AC2_archive_bumped_url_with_stale_comment_fails_naming_both`, `_archive_url_tag_matching_comment_passes`, `_empty_queue_check_catches_stale_comment_offline`, `_archive_url_without_tag_is_refused` |
| 3 | A move from outside the subdir into it exported a partial patch | `git log --no-renames` | `T-0090-AC3_export_refuses_move_from_outside_into_subdir` |
| 4 | Non-ASCII paths inside the subdir were refused (C-quoted) | `git log -z`, NUL-split | `T-0090-AC3_export_accepts_non_ascii_name_in_subdir` |
| 5 | An empty-queue `check` validated nothing | Validates the format; offline, with a local clone, checks that the commit and subdir exist and that the url tag is the commit; never fetches; a second line says what was verified | `T-0090-AC2_empty_queue_check_verifies_pin_in_local_clone`, `_says_tag_not_verified_offline`, `_fails_on_missing_subdir`, `_says_not_verified_and_never_fetches` |
| 6 | A subdir with a space broke `git am`; `for kv in $meta` split and globbed | `AM_ARGS` array, quoted; `read -r -a` for the comment (values hold no spaces, as documented; use `git_override` for such a subdir) | `T-0090-AC2_subdir_with_space_checkout_and_check` |
| 7 | The subdir prefix was matched as a regex | Fixed-string prefix test | `T-0090-AC3_export_subdir_prefix_is_a_fixed_string` (subdir `r.x y`, sibling `rAx y/`) |
| 8 | The export hint was hard-coded to `git_override` | Prints the form in use | `T-0090-AC3_{G,A}_export_hint_names_the_override_form` |
| 9 | Hand-off date | 2026-12-04 | — |
| 10 | `tool/README.md` | Updated | — |

- **AC1 after the fix round** (`T-0090-AC1_compare.txt`): `status`, `checkout`, `.bazelrc.user`, the fork's commits and its tree are IDENTICAL. `check` adds one line under the empty `ai_rules_flutter` queue, "(pin format valid; commit not verified: no local clone has pin 876e263d65ca)", which is finding 5's requested report; the first line is verbatim.
- **Suites:** monorepo 35/35, T-0024 21/21.

## Merge (TL)
- 2026-12-04: `/code-review` (medium) on `origin/main...66565284` found 4 important issues:
  - the pin cache kept fetching from the remote it was first cloned from, which the migration's repository move would break;
  - with `archive_override`, nothing tied the hand-written commit to the archive;
  - `export` wrote a partial patch for a file moved into the subdirectory;
  - `export` refused non-ASCII paths.

  One fix round (`d95b08b5`) fixed these and six smaller items; the monorepo suite went from 20 to 35 cases.
- One deliberate change to today's output: `check` prints a second line under an empty queue, saying what it verified.
- Known limit, stated by the engineer: a release tag that upstream force-moves after cutting the archive is not caught.
- Integrity checks passed: only `tool/rules_fork.sh`, `tool/test/`, the two READMEs and documents changed; `MODULE.bazel`, the lockfiles and the queue are untouched.
- The TL merged `--no-ff` (`8042cf16`, on top of T-0092). On the merge result: `rules_fork_test.sh` 21/21, `rules_fork_monorepo_test.sh` 35/35, and `tool/checks/tl_merge_gates.sh` passed every gate (429/429, tree clean).
- The engineer's read-only preparation for T-0091 is recorded in its handoff: the target is confirmed as `rules_dart-v0.38.0` (`54e90085`) and `rules_flutter-v0.42.0` (`9330ed6e`), with 13 non-breaking upstream commits since plan 06. A scratch spike on `01dd54eb` builds all 706 targets, passes lint, and passes 363 of 429 tests (66 fail on package-relative paths; 64 are one `mcgen` template). All goldens pass unchanged, the simulator app builds, and one new finding stands out: a library must list its `pubspec.yaml` in `data`, or its assets are dropped from the app bundle.

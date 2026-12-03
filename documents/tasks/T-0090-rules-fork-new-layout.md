# T-0090: `tool/rules_fork.sh` for the monorepo layout and `archive_override` (plan 06, step M1)

| Field | Value |
|---|---|
| Status | In Progress |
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

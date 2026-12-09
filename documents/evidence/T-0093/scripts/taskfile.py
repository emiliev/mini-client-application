"""T-0093: task file Log and Outcome (run from the repo root)."""
p = 'documents/tasks/T-0093-rules-bump-latest.md'
s = open(p).read()
s = s.replace('| Status | In Progress |', '| Status | READY: handed off for TL review, a narrow Verifier and the CI run (2026-12-09) |')
s = s.rstrip('\n') + '''
- 2026-12-09 (Engineer):
  - **Before:** collected on a clone of `8da1b00d`: 500 targets, 5,593 JUnit cases from every testlogs directory, the bundles for dev, e2e and perf, action counts, the kernel anatomy.
  - **Pins moved;** the lock didn't change (archive overrides are not recorded in it).
  - **First failure: every pub fetch failed** in the pub archive scanner, with exit 137. The cause: Dart 3.14.2's `dartaotruntime` on macOS arm64 is SIGKILLed by the rules' ELF AOT snapshots, and 3.14.2 is rules_dart's new default SDK. The prebuilt macOS scanner is used whatever the SDK.
  - **Fix: two settings**, `dart.toolchain(dart_version = "3.13.5")` and `--repo_env=RULES_DART_TOOLS=source` (F-0093, U-0006). After that, `test //...` passed 500 of 500 with no change to any BUILD file, template or test.
  - Gate 13's lists re-derived from the target's source: unchanged.
  - **Upstream re-tests:** U-0001 is still open at v0.44.0, and both candidates still hold at v0.49.0.
  - **Gates:** all TL merge gates pass, and the local `ci.sh` passes 13/13. e2e passes 24/24; the Bazel-built app boots on `mc-T-0093-engineer` (created and deleted by the task).

## Outcome
- **Changes:**
  - `MODULE.bazel`: the pins, plus the 3.13.5 SDK request.
  - `.bazelrc`: `RULES_DART_TOOLS=source`, the preset comment, a `DartKernelBig` cap in `budget16`.
  - `tool/checks/lib/no_generator_in_build.py`: comment only.
  - The patch-queue README.
  - The U-0001 repro ported (`repro/run_v044.sh`).
  - Docs: plan 06 §2.1 (rows 26 to 33) and §2.2 (T1 to T12); F-0093; draft U-0006; the upstream index; ADR-0020.
  - **No BUILD file, macro, `buildgen` template, brick, test or generated file changed.** The queue stays empty.

| AC | Evidence (`documents/evidence/T-0093/`) |
|---|---|
| T-0093-AC1 | Log above (`target.txt`, `releases.txt`); plan 06 §2.1 (every commit read: `delta.txt`, `bodies.txt`, `test-paths.txt`; both breaking commits are row 28) and the separate test list §2.2 |
| T-0093-AC2 | `T-0093-AC2_rules_fork.txt`: `check` and `status` pass on the new pins with an empty queue. With a clone of the monorepo, the commit and subdir are present and each URL's tag is its commit. No `.bazelrc.user` |
| T-0093-AC3 (a) | `T-0093-AC3_gates_a_c_compare.txt`: 500 test targets and 5,593 JUnit cases (every testlogs directory: 343 + 157) IDENTICAL to `8da1b00d`'s; 0 not ok |
| T-0093-AC3 (b) | `T-0093-AC3_gate_b_goldens.txt`: 0 golden or PNG files changed outside `documents/`; 18 golden targets pass |
| T-0093-AC3 (c) | `T-0093-AC3_gates_a_c_compare.txt`, `stock/`: for dev, e2e and perf, the decoded `AssetManifest` (77 keys) and the `FontManifest` are IDENTICAL to stock `fvm flutter build bundle`'s and to `8da1b00d`'s; `app_config.json` and the 87 bundled files are identical |
| T-0093-AC3 (d) | `gates/gen_check_all.log` (`tool/gen.sh --check --all` passes); `T-0093-AC3_gate_d_no_generator.md` (gate 13: no `l10n.yaml`, no generator target or action); `T-0093-AC3_gate13_derivation.txt` (the lists re-derived at the target) |
| T-0093-AC3 (e) | `gates/`: `mcgen_gates`, `wire`, `buildgen`, `checkall`, `lintall`, `fixtures`, `gencheck`, `pubspec_data` and `no_generator` exit 0; `ci-local/` 13/13 |
| T-0093-AC4 | `e2e/e2e-summary.md` (24/24 PASS on a private `mc-T-0093-engineer-<pid>`, deleted); `boot/boot.txt` and `boot/boot-dev.png` (the `--config=sim` app on `mc-T-0093-engineer` runs after 12 s and shows home with Inter and `env=dev`; deleted); `e2e/simctl-diff.txt` (IDENTICAL) |
| T-0093-AC5 | Pending: the TL pushes the branch for the CI run |
| T-0093-AC6 | ADR-0020's target line; plan 06 §2.1 and §2.2; F-0093; U-0006; the upstream index (U-0001 still open at v0.44.0, `upstream/u0001_run_v044.txt`; both candidates still hold, `upstream/candidates_at_target.txt`); `T-0093-AC6_action_counts.md` (before and after) |

- **Action counts** (aquery, configured graph; `T-0093-AC6_action_counts.md`):
  - `test //...`: 11,804 → 12,238. The change is +421 `DartOutlineStable` (new); `DartKernel` 934 → 937, `DartKernelLink` 504 → 506.
  - The app build: 1,657 → 1,971. That is +302 `DartOutlineStable`; `DartKernel` 315 → 317.
  - The same 71 first-party libraries compile in both test configurations, before and after.
- **For T-0094:** plan 06 §2.2 is the list of test-related changes, with their knobs. The per-action kernel list is `after/kernel-actions.part-*` (mnemonic, configuration, label).
- **Pending items for the TL:**
  - (1) Drop the two macOS settings when a release ships Mach-O snapshots (F-0093 says how to check).
  - (2) U-0006 to file with the others once Q-013 allows.
  - (3) `rules_dart-v0.44.0`'s `dart/dev.bazelrc` and closed outlines are T-0094's to try (plan 06 §2.2 T5 and T10).
'''
open(p, 'w').write(s)
print('ok')

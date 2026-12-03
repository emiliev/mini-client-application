# T-0085: Optimise: codegen and kernel worker memory (F-0082 H2, H8, H9; U-0002; X-08, X-09)

| Field | Value |
|---|---|
| Status | Superseded by [ADR-0019](../adr/0019-committed-generated-code.md) (2026-12-03); parked |
| Owner | crew: Engineer (Sonnet, worktree) |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates. If a rules patch results, the rules-patch exception applies (narrow Verifier) |
| Branch | `fleet/T-0085-codegen-worker-memory` |
| Created | 2026-11-28 |
| Depends on | T-0082 (harness, F-0082, the U-0002 draft) |
| Related | plan 04 KD-1, §4.2, §7.2 (`budget16`), §9.2 (X-08, X-09); `.bazelrc` |

## PO decision (2026-11-28)
Feature work stays paused. First confirm the root causes behind F-0082, then fix them.

## Problem (F-0082 H2, H8, H9)
- Seven builder shims are seven worker keys × the default 4 instances, so 21 to 26 `DartCodegen` workers stay resident and hold 8.2 to 9.9 GiB. That is about 60 % of the B1 clean peak (13.6 GiB). The workers stay after the build.
- `DartKernel` multiplex workers reach 1.4 to 2.1 GiB each; `kernel_worker` totals 5.7 to 6.9 GiB in B3 and B4.
- Whole-repo peaks are 21 to 22 GiB against a target of 8 GiB.
- The shims run as JIT kernel snapshots, so the first three incremental builds are about 25 % slower (H8).

## Scope
- **In:**
  1. **Confirm the root cause.** Use `aquery` and the BEP worker metrics, and read the rules source (`tool/rules_fork.sh checkout ai_rules_dart`, read only at first).
     - What makes a worker key: executable, mnemonic, flags, `requires-worker-protocol`?
     - Which shims are singleplex and which are multiplex, and why?
     - How much memory does one worker hold idle against peak, per shim?
     - What sizes the `DartKernel` children pool (`kernel_module.dart`, `Platform.numberOfProcessors`)?
     - Do workers shrink or quit after a build?

     Write it up.
  2. **Flag-level fixes first** (repo-side, `.bazelrc`). Sweep:
     - `--worker_max_instances=DartCodegen=1/2/4`, and the same for the other codegen mnemonics;
     - `--worker_max_multiplex_instances=DartKernel=2/4/8`;
     - `--experimental_total_worker_memory_limit_mb`;
     - `--experimental_shrink_worker_pool`;
     - `--worker_quit_after_build`.

     Check each flag's exact spelling on Bazel 9.3 with `tool/perf/bench.py flags`.
     - For each arm, record the peak Σ footprint per class and the number of resident workers, on B1 clean, B3 clean and B1 E03.
     - Propose the default for `.bazelrc` (arm D) and for `--config=budget16`.
  3. **Rules-level options.** Write the design, and prototype only the cheapest:
     - one multi-builder shim (one worker key);
     - multiplexing the codegen shims;
     - AOT-compiled shims (H8, lower RSS and no warm-up);
     - sizing the kernel children pool from a flag.

     For each, give expected memory, risk and patch size. If one is small and safe, implement it as a fork commit exported as a queue patch (`0006`, or the next free number at merge) and update U-0002 with a standalone repro. Otherwise leave the recommendation for a follow-up task.
  4. **Correctness (KD-1):** every arm you propose keeps first-party outputs byte-identical (O4 against `origin/main`), and `test --lockfile_mode=error //...` passes 247/247.
- **Measurement rules.**
  - Memory peaks and counts may be measured **now, on battery**, as "provisional". Other crew are building on this machine, so use the sampler on your own Bazel tree only, and keep `--jobs` at the default.
  - **Wall-time comparisons are not valid now.** They need AC power and a TL-confirmed exclusive window; ask the TL when everything else is done. Use the `ab` mode T-0083 adds to `run_matrix.py`. Do not edit `run_matrix.py` yourself: put helpers in a new file under `tool/perf/`.
- **Out:** codegen inputs (T-0083), symlink staging (T-0084), the AOT memory cards (X-01 to X-04), the Bazel JVM heap (X-11).

## Acceptance criteria
- **T-0085-AC1:** the root cause is written up: the worker keys, the pool sizes, and idle and peak memory per shim.
- **T-0085-AC2:** the sweep table: arm × (B1 clean, B3 clean, B1 E03) → peak Σ footprint, per-class peaks, worker count. Provisional values are marked.
- **T-0085-AC3:** proposed `.bazelrc` changes for arm D and `budget16`, with byte identity and 247/247 under them. Target: whole-repo peak ≤ 12 GiB on arm D and ≤ 8 GiB on `budget16`, or the reason it can't be reached by flags.
- **T-0085-AC4:** the rules-level design with a recommendation; a patch plus an updated U-0002 if one was made.
- **T-0085-AC5:** the wall-time cost of the proposed defaults (once the TL opens a window). Until then it is marked PENDING (AC).
- **T-0085-AC6:** the gates pass; a finding `F-0085-*.md` is written.

## Log
- 2026-11-28: Created and dispatched (TL).
- 2026-12-03 (TL): **Superseded.** The PO decided to commit generated code (ADR-0019), so Bazel will run no codegen workers and H2 and H8 no longer apply to our build. The engineer was stopped twice by usage limits and had two commits on the branch (`worker_sweep.py`, a memory-only sweep helper, and a generated-code byte-identity check) plus an uncommitted `.bazelrc` change and an `aot-shims.patch` draft in its worktree. The branch is kept, unmerged. What remains relevant, the `DartKernel` worker memory (H9) and the worker-cap flags, moves to profiling campaign 2, which re-measures memory after T-0086. U-0002 stays an upstream draft with the F-0082 evidence.

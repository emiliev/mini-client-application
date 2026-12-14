# U-0001: `dart_codegen` re-runs on body edits anywhere in its closure

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart |
| Base | `e7163aab8f9171f54693cd1b99feb7d3cee9602d` (v0.28.3) |
| Kind / severity | perf / S3 (an opportunity well above 20 % on core-body edits) |
| Found by | T-0082 (K3.1 B1 E03, K4 precision), plan 04 X-10 |
| Proposed fix | [`patch/0001-perf-codegen-report-unread-dependency-sources-as-unused-inputs.patch`](patch/0001-perf-codegen-report-unread-dependency-sources-as-unused-inputs.patch) (T-0083; `git am` on the base after our queue's ext patches; the author is neutralised) |
| Status | **patched and validated for correctness; not in our queue.** ADR-0019 removed codegen from our Bazel build before the timing A/B, so the patch changes nothing for us. Not filed in this form (D12, Q-013); see "Filed" below |
| Against rules_dart-v0.38.0 (T-0091) | **Still open, in a new and wider form.** `dart_codegen` and the shims (and so this patch's target) are gone; codegen is `dart_build_runner`, one stock build_runner action per package (mnemonic `DartBuildRunner`). [`repro/run_v038.sh`](repro/run_v038.sh) ports the repro: three body-only edits in a pure-Dart `core` each re-run **both** generator actions, the Flutter-closure model **and the pure-Dart control** (`{'//model_pure:gen': 1, '//model_ui:gen': 1}` per edit, [`evidence-v038.txt`](evidence-v038.txt)). The old shim spared the control through analyzer summaries. The persistent worker may rebuild little inside the action, but the spawn runs every time. A new draft against `dart_build_runner` would be needed; our build runs no generator (ADR-0019), so this stays upstream-only material |
| Filed | **2026-12-14 as [#343](https://github.com/SimpleSoftwareOrg/ai_rules_dart/issues/343)**, in the `dart_build_runner` form of `rules_dart-v0.44.0` ([`filed.md`](filed.md), [`repro/run_v044_filed.sh`](repro/run_v044_filed.sh): the v0.44 repro without our ids, re-run by the TL that day). `issue.md`, `pr.md` and `patch/` describe the former `dart_codegen` and were not sent; the issue names their design as one of three directions |
| Against rules_dart-v0.44.0 (T-0093) | **Still open, unchanged.** [`repro/run_v044.sh`](repro/run_v044.sh): every body-only edit in `core` re-runs both `DartBuildRunner` actions (`documents/evidence/T-0093/upstream/u0001_run_v044.txt`). The repro needs the two U-0006 settings on macOS |

**What the patch does.**
- The builder shim records every file the analyzer and the Builders open (`dart/ext/lib/input_recorder.dart`: an `IOOverrides` zone over `File` and `Directory`, listings included).
- It writes the dependency sources it never opened to the action's `unused_inputs_list`.
- `dart_codegen` offers only dependency sources for pruning (`--dep` files, `asset_deps`, `library_dep_srcs`), behind `//dart:codegen_prune_unused_inputs` (default on), for builder-shim generators. The input, its parts, the package config, summaries, data and tools stay in the cache key.

**What is proven** (downstream, 69 packages, Bazel 9.3.0; evidence in `documents/evidence/T-0083/` and F-0083):
- **Byte identity with and without the patch:** B1 (2,582 build outputs), B2 (1,074), B3 (16,450, run as `test`) and B4 (17,355) are identical. The only differences are the codegen params files, by exactly the two new flags.
- **Adversarial edits, 7/7 pass:** each must change a dependent's generated output, and the expected generator re-ran, the named outputs changed, and incremental == clean. The edits are:
  - a body-only control;
  - an enum value in another package (summary, Flutter-closure json, go_router);
  - a route path;
  - a same-package enum;
  - a part file;
  - `@freezed` removed from an embedded class;
  - an injectable constructor.
- **Rebuilt sets** (B1 and B3, E01, E03, E07, E09): codegen re-runs on a core body edit go from 108 to 21 (exactly the Flutter-closure actions), and E01 from 12 to 4. Recall is unchanged.
- **Tests:** 247/247 uncached; the fork's `unused_inputs_test`, `builder_shim_test` and codegen analysis tests pass.

**Not finished:**
- the same-machine ABBA timing A/B (no AC power or exclusive window before ADR-0019);
- a fork-side end-to-end Bazel test of the cut-off;
- summary pruning;
- the Flutter-closure (H4) part.

Files:
- [`issue.md`](issue.md);
- [`pr.md`](pr.md);
- [`evidence.md`](evidence.md);
- [`repro/run.sh`](repro/run.sh) (`RULES_DART=<checkout>` runs it against a patched checkout).

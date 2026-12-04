# U-0003: per-target, per-file staging symlinks

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart |
| Base | `e7163aab8f9171f54693cd1b99feb7d3cee9602d` (v0.28.3) |
| Kind / severity | perf / S3 (action graph and server heap grow as analysed targets × closure files) |
| Found by | T-0082 (K2.1, K9), plan 04 X-13; root cause and fix T-0084 |
| Patch | `third_party/rules_patches/ai_rules_dart/0004-perf-analyze-stage-each-external-package-once-shared.patch` (applies to the bare upstream pin, without our 0001 to 0003; checked by `repro/run.sh` with `PATCH=`) |
| Status | **PR draft**: root cause confirmed in source, standalone repro against the upstream pins (before and after), fork tests, byte identity and same diagnostics in the consuming repo. Timed A/B PENDING (AC). Nothing is filed (D12, Q-013) |
| Against rules_dart-v0.38.0 (T-0091) | **Fixed upstream** by `529a3827` ("lay out the dart_analyze aspect's projects at execution", 2026-11-23, before our patch): a project is a manifest that the runner lays out inside the action, so no per-file `extpkgs` links are registered. Queue patch `0004` no longer applies there and left the queue in T-0091; it is kept for the record in [`patch/`](patch/), author neutralised. On mini-client, `Symlink` actions go from 126,979 to 292 (B4) and from 100,139 to 292 (B3) (`documents/evidence/T-0091/T-0091-AC6_action_counts.md`) |

Files: [`issue.md`](issue.md) (issue and PR text), [`evidence.md`](evidence.md), [`repro/run.sh`](repro/run.sh).

Not in this PR: the same per-file staging in `dart_codegen`'s `pkg_roots` (`common.bzl` `synth_package_config`). That family is the one that is actually executed. A follow-up can reuse the shared copies this PR adds; the plan is in `issue.md`.

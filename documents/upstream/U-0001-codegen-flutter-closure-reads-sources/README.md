# U-0001: `dart_codegen` re-runs on body edits anywhere in its closure

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart |
| Base | `e7163aab8f9171f54693cd1b99feb7d3cee9602d` (v0.28.3) |
| Kind / severity | perf / S3 (an opportunity well above 20 % on core-body edits) |
| Found by | T-0082 (K3.1 B1 E03, K4 precision), plan 04 X-10 |
| Fixed by | T-0083: fork queue patch `third_party/rules_patches/ai_rules_dart/0004-perf-codegen-report-unread-dependency-sources-as-unu.patch` (it becomes `0005` once T-0084's patch merges first) |
| Status | **validated** (byte identity, adversarial O3 edits, tests); the timing A/B is pending an exclusive window. Nothing is filed (D12, Q-013) |

Files:
- [`issue.md`](issue.md): the issue text, data only;
- [`pr.md`](pr.md): the commit message and PR body;
- [`evidence.md`](evidence.md);
- [`repro/run.sh`](repro/run.sh): self-contained, pinned to the upstream tags. `RULES_DART=<checkout>` runs it against a patched checkout.

The patch is not copied here, because the queue file's `From:` header names a person. Send it with a neutral author (`git format-patch` from a fork commit that has no personal author).

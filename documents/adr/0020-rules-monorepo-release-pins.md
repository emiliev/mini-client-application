# ADR-0020: Pin the rules to their monorepo releases with `archive_override`, and empty the patch queue

- **Status:** Accepted (PO 2026-12-04; implemented by T-0091, merged `f35ec4eb`: `rules_dart-v0.38.0` at `54e90085` and `rules_flutter-v0.42.0` at `9330ed6e`, `archive_override`, empty patch queue; **moved by T-0093 on 2026-12-09, merged `b2dd012e`, to `rules_dart-v0.44.0` at `5bdd71e4` and `rules_flutter-v0.49.0` at `234c191a`**, with `dart_version = "3.13.5"` and `RULES_DART_TOOLS=source` on macOS, F-0093; **moved by T-0098 on 2026-12-19, merged `f257729a`, to `rules_dart-v1.1.0` at `bdb14f9e` and `rules_flutter-v1.1.0` at `f7406d15`**, from `SimpleSoftwareOrg/ai_rules_dart` (the repository moved), with an empty patch queue again, the release's prebuilt macOS tools (`RULES_DART_TOOLS=source` is gone) and the `dart_version` pin kept only for CI gate 14, F-0101)
- **Date:** 2026-12-03
- **Deciders:** Tech Lead (pins and mechanics); Product Owner (Q-015 "which version"; D1 if gen-l10n becomes an ADR-0019 exception)
- **Related:** [plan 06](../plan/06-rules-migration.md), T-0088, Q-015; supersedes the "Pins" and "Patches" bullets of [ADR-0008](0008-bazel-with-ai-rules.md) and plan 03 KD1, KD2 and KD7; [ADR-0019](0019-committed-generated-code.md) (T-0086); F-0082, F-0084, U-0003

## Context
- ADR-0008 pins `ai_rules_dart` v0.28.3 (`e7163aab`) and `ai_rules_flutter` v0.30.2 (`876e263d`) with `git_override(commit, patches)`, plus a four-patch queue.
- Since 2026-11-23 both modules live in one repository, `Mivr/ai_rules_dart`, under `rules_dart/` and `rules_flutter/`. Each has its own tag line, and `.github/release.json` names our pins as the baselines those lines continue.
- The newest releases are `rules_dart-v0.36.0` and `rules_flutter-v0.41.0`, both built from commit `e82c860a`. They are published with archives, and their notes give an `archive_override` snippet with `integrity`.
- The old `Mivr/ai_rules_flutter` repository stopped at v0.30.2.
- Upstream removed the per-builder codegen shims that patches `0001` to `0003` extend. It also removed the per-file `dart_analyze` staging that patch `0004` shares (`529a3827`). Neither kind of patch applies on the target, and neither is needed there (plan 06 §3).
- A spike on the target built 83 of the 123 top-level targets that analyse, ran 41 of 42 tests green, and built an iOS simulator `.ipa`. The failures it found have known fixes (plan 06 §4).

## Options considered
### Option A: `archive_override` of the two release archives (upstream's documented consumer form)
- Pros:
  - integrity-pinned;
  - small archives without upstream's e2e trees;
  - the form upstream's release rehearsal tests ("a consumer workspace on `archive_override` blocks pasted from the notes");
  - a release can later carry prebuilt tools for our platform (there are none for macOS today);
  - patches still possible (`patches`, `patch_strip`).
- Cons:
  - `tool/rules_fork.sh` reads only `git_override` today and must learn this form, plus the module subdirectory for `git am`;
  - an untagged commit cannot be pinned this way.

### Option B: `git_override(commit = e82c860a, strip_prefix = "rules_dart" | "rules_flutter")`
- Pros:
  - the smallest change to `rules_fork.sh` (only the subdirectory);
  - pins any commit, tagged or not (the spike used this form, and it works on Bazel 9.3.0).
- Cons:
  - clones the whole monorepo per module;
  - no integrity field (the commit is the pin);
  - never receives prebuilt tools.

### Option C: stay on v0.28.3 / v0.30.2
- Pros: no migration work now.
- Cons:
  - Our measurements, and any upstream report, would be about code upstream has already replaced: the codegen shims, analyze staging and the kernel path (U-0001 to U-0003).
  - The stress-test purpose of the repository (Q-006) argues against measuring stale rules.

## Decision
**Option A**, pinned to **`rules_dart-v0.38.0`** (commit `54e90085`) and **`rules_flutter-v0.42.0`** (commit `9330ed6e`), the latest releases when T-0091 started (plan 06 was drafted against 0.36.0 / 0.41.0; the 13 commits between them hold no breaking change). Both overrides carry the `# rules_fork: remote=… commit=… subdir=…` comment (T-0090), and `rules_fork.sh check` ties it to the url's release tag. The archive form worked; the `git_override(strip_prefix)` fallback was not needed. **Moved in T-0093 (2026-12-09) to `rules_dart-v0.44.0` (`5bdd71e4`) and `rules_flutter-v0.49.0` (`234c191a`)**, same form, with two settings these releases need on macOS: the default Dart SDK pinned to 3.13.5 and `--repo_env=RULES_DART_TOOLS=source` (F-0093, U-0006).
- The patch queue is empty: `0001` to `0003` leave with T-0086 (ADR-0019), and `0004` is obsolete upstream. _(Since 2026-12-09 the queue holds one patch again, `ai_rules_flutter/0001`, applied through `archive_override(patches = …)`: one shared test asset tree, T-0095, upstream draft U-0007, F-0096. It leaves when upstream takes the change or if the timed A/B does not pay for it. Since 2026-12-13 also `ai_rules_dart/0001` to `0004`, backports of upstream's own unreleased #242, #291 and #295 (analyzer summaries for split packages, T-0097): all five leave at the next bump, when the pins move to a release that contains them.)_
- The move happens after T-0086 and before the T-0087 generation waves, as one task with one revertable merge (plan 06 §5 M2, §6).
- Option B is the form for pinning an untagged commit, if Q-015 names one.
- `rules_fork.sh` learns both forms first (plan 06 M1), because `rules_fork.sh check` is a merge gate.

## Consequences
- **Positive:**
  - The queue is empty, so a rules upgrade is a pin change plus our own BUILD changes.
  - Upstream's codegen, staging and kernel paths become the ones we measure.
  - The lockfile shrinks from 26,268 to about 1,600 lines.
  - `cycle_breaks` goes.
- **Negative / trade-offs:**
  - The upgrade is breaking for our BUILD files (fonts and assets through pubspecs, gen-l10n through `l10n.yaml`, `pub.project`, tests running in their package directory; plan 06 §2).
  - Kernels and app binaries change bytes, so byte identity is not an oracle across the move.
  - There are no macOS prebuilt tools, so the exec-config tools still build from source on the Mac and on CI.
- **Follow-ups:**
  - D1: whether committed l10n output keeps an `l10n.yaml` (plan 06 §5.1). This must be settled while T-0086 is in flight.
  - The plan 06 task breakdown (§10).
  - M3: plan 03, ADR-0008 and the upstream drafts updated.
  - Campaign 2 runs on the new rules.

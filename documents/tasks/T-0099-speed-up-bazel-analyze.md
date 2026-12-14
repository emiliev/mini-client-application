# T-0099: Speed up the Bazel analyze command (investigation by three crew tracks)

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | Tech Lead (this file, the timed windows, the decisions); crew: three Engineers (Opus), one per track |
| Verification | ADR-0015 for anything proposed for `main`: `/code-review`, one fix round, the TL merge gates; a narrow Verifier for a rules patch |
| Branch | one per track (below) |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |
| Depends on | T-0097 (done) |
| Related | [F-0100](../findings/F-0100-bazel-analyzer-against-flutter-analyze.md), [T-0098](T-0098-rules-bump-and-second-profiling-round.md) (blocked on the upstream release), [ADR-0020](../adr/0020-rules-monorepo-release-pins.md), [upstream index](../upstream/README.md), F-0089, F-0097 |

## PO request (2026-12-14)
"Spawn the fleet to investigate analyze optimisations that could be done to the project, bazel rules or maybe come up with other idea that would speed up bazel analyze command. This is the goal now."

## The command and where it stands
"The analyze command" is what a developer runs instead of `flutter analyze`: `tool/analyze.sh` (`tool/bazelw build --config=analyze --keep_going` over the targets the change affects; `--all` for `//...`), and the same checks inside CI gate 3 and the merge gate (`--config=lint`, the checks plus everything `//...` builds). Measured so far (F-0100; quiet machine, mains power, Apple M4 Pro, 14 cores, 48 GiB):

| Case | Bazel, full lint build (window 7, summary fixes backported) | Stock `dart analyze` |
|---|---|---|
| Nothing changed, warm server | 0.6 s | 3.9 s |
| E01 leaf body edit | 0.9 s | 3.9 s |
| E02 leaf API edit | 2.0 s | 3.9 s |
| E03 core body edit (`mc_prelude`) | 15.7 s | 3.9 s |
| E04 core API edit | 36.2 s | 3.9 s |
| Everything, clean (no disk cache, new server) | 77.6 s | 17.5 s |
| Peak memory | 6.6 to 8.2 GiB; 2.7 to 6.0 GiB stays resident | 0.55 GiB after an edit; nothing stays |

Not measured yet: `tool/analyze.sh` end to end and arm A (`--config=analyze`) with the summary fixes; E07, E13, E30, E31 with them; any analyzer worker count other than Bazel's 4 with them (arm W, 14 workers, was 2.3 times slower when 268 analyses still ran from source).

## Goal
The Bazel analyze command at or below the stock analyzer's 3.9 s after **every** kind of edit, the clean check as close to its 17.5 s as the design allows, and less memory held. Every proposal comes with counts that show its mechanism, so the TL can time the best ones.

## The three tracks
| Track | Task | Question | Branch | Finding | Upstream draft ids |
|---|---|---|---|---|---|
| Rules | [T-0100](T-0100-analyze-speed-rules-side.md) | What can the rules and their analyzer tool do faster: upstream `main` as a preview, its opt-in flags, and what is still slow after them? | `fleet/T-0100-analyze-speed-rules` | F-0101 | U-0017 to U-0019 |
| Project | [T-0101](T-0101-analyze-speed-project-graph.md) | What in our own build graph and code makes an edit re-analyse more than it must, and what would each change buy? | `fleet/T-0101-analyze-speed-project` | F-0102 | none expected |
| Command | [T-0102](T-0102-analyze-speed-command-and-bazel.md) | Where does `tool/analyze.sh` spend its wall time outside the analyzer, which Bazel settings help, and what other designs are faster? | `fleet/T-0102-analyze-speed-command` | F-0103 | U-0020, U-0021 |

## Rules for all three tracks
1. **The deliverable is a ranked list of candidates in your finding**, each with: the mechanism in one paragraph; the evidence (spawn counts by mnemonic, analyses re-run, summed action time, a Bazel profile, a query: something a reader can reproduce with the command you give); the expected gain, **labelled measured or inferred**; the cost and the risk; whose it is (ours, upstream's, Bazel's); and the exact timed invocation for the TL.
2. **Nothing you time is a result.** Three agents share this Mac, and it may be on battery. Counts, action times summed from the execution log and profiles are evidence; wall times are indicative and are labelled so. The TL takes the timed windows (quiet machine, mains power) with your invocations.
3. **Power and load.** Before every series of Bazel builds run `pmset -g batt`. On battery below 40 %, build nothing: do the reading and the static analysis, and say so in the Log. Prefer `--config=analyze` to `--config=lint` (no kernels: about 5 GiB instead of 8.6 GiB) unless the question needs the kernels, and limit a build to `--jobs=6` so three agents fit.
4. **Own everything:** your worktree; your output bases (`/tmp/mc-ob-<task>-engineer*`); your scratch folder (`<session scratchpad>/<task>-engineer/`); a private clone for seeded or edited trees (the perf harness makes them). Every shell command starts with `cd <your worktree> || exit 1`. At hand-off: no Bazel server alive, output bases and clones removed, no tracked file dirty.
5. **Prototypes are welcome when they are cheap** (each one its own commit on your branch, so it can be merged or dropped alone, with counts before and after). Do not start a large restructuring: describe it, size it, and leave the decision to the TL.
6. **Correctness comes first.** A candidate that changes what is checked (fewer files, fewer rules, a narrower set of targets) says so in its first line; it is reported, never applied. The parity check (`tool/checks/T-0097-AC2_analyzer_parity.sh`) and the seeds control (`tool/checks/T-0097-S3_split_summaries_seeds.sh`) must keep their verdicts for anything proposed for `main`. No test deleted, skipped or weakened; no `// ignore:`.
7. **Upstream:** read only. Never post to GitHub. A rules-side or Bazel-side idea becomes a draft under `documents/upstream/U-XXXX-<slug>/` with the ids above: self-contained text, a standalone reproduction, no personal paths, hostnames, emails or this repository's name; a patch file carries the author `Downstream Contributor <noreply@example.invalid>`. The repository is `https://github.com/SimpleSoftwareOrg/ai_rules_dart` (public; the old `Mivr/ai_rules_dart` URLs redirect).
8. **Files:** edit only your own task file's Log and Outcome, your finding, your upstream drafts and code. `STATUS.md`, `BOARD.md`, the journal and the index files are the TL's. Stay inside your track's areas (each task file lists them); if you need something in another track's area, write it in your Log as a request.
9. **Working style:** commit after every green step with `T-01xx: <imperative summary>`; never push; put long work in one script and wait for it, do not poll; leave no background monitor running; never retry a flaky test until it passes.

## What happens after the hand-offs (TL)
1. Read the three findings, merge the candidate lists into one ranking, record it here.
2. Time the top candidates in windows on mains power (the invocations come from the tracks).
3. Decide per candidate: merge now (ours), file upstream and wait, backport as a temporary queue patch, or drop. Each decision gets its reason here.

## Log
Append-only, newest last.
- 2026-12-14: Created and dispatched (TL): three Opus engineers, one per track. The Mac is on battery at dispatch (100 %).

- 2026-12-14 (TL), **PO: "If you have identified and fixes any issues - report them upstream to the rules repository so they could be fixed."** Standing instruction for this goal: every rules-side issue a track identifies is filed on the rules repository by the TL as soon as its draft has a standalone reproduction (rule 7 stays: the tracks write drafts, only the TL posts). Checked the index for anything identified earlier and never sent: one, U-0001 (a body edit in a dependency re-runs `dart_build_runner`), filed today as #343.

## Outcome

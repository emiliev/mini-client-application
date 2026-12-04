# F-0090: Measuring app memory on the simulator, and edits that regenerate: what the harness had to learn

- **Date:** 2026-12-04
- **Author:** crew: Engineer (T-0089, phase 1)
- **Type:** Lesson
- **Related:** T-0089, F-0089, F-0082, F-0020, ADR-0019, P-132, P-133, P-135; plan 04 §3.2 (B5), §7; plan 06 delta 17

## Summary
- **Profile-mode app memory cannot be measured on a simulator.** The rules refuse a profile or `-c opt` simulator app ("The iOS simulator runs debug builds only"), as Flutter runs AOT on devices only. T-0089-AC4's profile half needs a physical device (Q-014, out of scope). The tool measures debug (JIT) builds.
- **A scripted journey needs no taps and no product code.** The Dart VM service of a Bazel-built debug app answers plain HTTP GET (`http://127.0.0.1:<port>/<token>/getVM`). `getInstances` finds the app's `GoRouter`, `invoke` calls `push` and `pop` on it, and builds the location Strings in the app's heap. The URL is in the device log (`simctl spawn <udid> log show`, by pid).
- **Tooling proof only, not a result** (shared machine, another engineer building). These are debug-mode figures: JIT, with the VM service and asserts on. They overstate what a release app uses. The debug app's `phys_footprint` was about 140 MiB at launch, 193 to 201 MiB after the journey and 193 to 202 MiB at idle (Dart heap 73 → 94 MiB). The Simulator's own processes (iOS 26.2, iPhone 17 Pro) summed to about **5.65 GiB (5,770 to 5,790 MiB) over 280 processes**. If that holds on a quiet machine, the Simulator, not the app, is the dev session's resident load, and it alone uses a third of a 16 GB laptop.
- **Edits to generator inputs now cost a generator run.** One `tool/gen.sh feature/trivia/trivia_quiz` took 24 to 34 s on a busy machine (87 s the first time, which compiles the build script). This is untimed, but it is far more than the old in-Bazel codegen action, so phase 2 times it separately for E07, E09 and E13.

## Evidence
- Profile refusal: [`profile-on-simulator-refused.txt`](../evidence/T-0089/profile-on-simulator-refused.txt).
- The run-time memory proof: [`appmem-proof-1/appmem.json`](../evidence/T-0089/appmem-proof-1/appmem.json). Three cold launches of `origin/main` `f9c92c37`, built from a private clone, on `mc-T-0089-perf` (created and deleted by the tool). `simctl list` is in the same directory, before and after. There are screenshots at each checkpoint. Every step reached its location: `/characters`, `/characters/100000`, `/search?q=man`, `/settings`, `/catalogue`, `/discovery-explore`, `/discovery-home`, `/discovery-trending`, then 8 pops back to `/`. `intruders_at_start` lists the other Bazel servers and the other agent's simulator, which is why it is a proof.
- Regeneration: [`AC1-regen-check-origin-main-f9c92c3.log`](../evidence/T-0089/AC1-regen-check-origin-main-f9c92c3.log).

## Gotchas met on the way
1. **VM service list parameters over HTTP** must be written `[a, b]`: unquoted, separated by a comma *and a space*. JSON (`["a","b"]`) and `[a,b]` with two items are both refused as "Invalid params". `[a]` and `[]` work either way.
2. **`const` static fields stay uninitialised** (`staticValue` is the `NotInitialized` sentinel), because the compiler inlines constants. `invoke` on the class calls the implicit getter and then tries to call the String it returns. So `appmem.py` builds a path from pieces: `n.toRadixString(36)` for each `[0-9a-z]` run, with `/` and `-` taken from `AppLocations.search()` and `(-1).toString()`, joined with `+`. Parameterised locations come from the app's own static helpers (`AppLocations.character(id)`, `AppLocations.search(q)`).
3. **`push` does not move `routeInformationProvider`**: it still says `/`. The router's real position is the uri of the last match in `routerDelegate.currentConfiguration` (an `ImperativeRouteMatch` carries its own match list).
4. **`simctl launch --stdout=<file>` wrote nothing** for a path under the scratch area, so the VM service URL is read from the device log.
5. **Process names under the simulator**: the runtime's path holds a space (`iOS 26.2.simruntime`), so names come from `proc_pidpath`, not from argv.
6. **After ADR-0019 a `.feature` file is no Bazel target.** `bazel query` on it fails, so E13's bounds name the generated test. An ARB is an input only to `//tool/l10n_check:workspace_gate_test`. E09's regeneration rewrites both `trivia_quiz_l10n_en.dart` and the template `trivia_quiz_l10n.dart`, whose doc comments quote the English string.
7. **A review can move a checkout under a run** (journal 2026-12-04). Every build now records the commit read from its tree before and after, and fails if the two differ. Timed runs build only private clones (`--tree`).

## `budget16` under the new pins (T-0089 step 0)
- `DartKernel` workers are now singleplex, so `--worker_max_multiplex_instances=DartKernel` has no effect. Neither does `--worker_max_instances=FlutterKernelCompile`: it no longer runs as a worker.
- The new `DartFormat` pool is uncapped on both trees: about 0.6 GiB on `NEW`, and about 1.35 GiB at the B3/B4 peak on `OLD`.
- **Proposal for plan 04 §7.2, not applied:**
  - drop the two dead flags;
  - add `--worker_max_instances=DartFormat=2`;
  - have the worker sweep vary the singleplex `--worker_max_instances=DartKernel`.
- For the old-against-new comparison each tree keeps its own `.bazelrc` (TL decision), so arm T means different caps on the two trees.
- Evidence: [`step0-budget16-on-new-pins.txt`](../evidence/T-0089/step0-budget16-on-new-pins.txt).

## Implications / actions
- AC4 as first written ("debug and profile") cannot be met on a simulator. **Decided (TL, 2026-12-04):** AC4 is the debug build on the simulator; profile and release need a device, and the TL has asked the PO (Q-014). Every table of app memory says that debug-mode memory overstates a release app's; `appmem.py` writes that caveat into every result.
- Phase 2 should measure the Simulator's resident set on a quiet machine before reading anything into the 5.65 GiB. If it holds, plan 04 §7's 16 GB budget for a dev session must count it, and a smaller device type or runtime may be a lever worth a card.
- The regeneration cost belongs in the dev-loop KPIs for E07, E09 and E13 (K3.1): edit-to-build time is now `regen_s + wall_s`.

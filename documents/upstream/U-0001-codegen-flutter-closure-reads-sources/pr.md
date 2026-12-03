# U-0001: PR draft for Mivr/ai_rules_dart

## Title

```
perf(codegen): report unread dependency sources as `unused_inputs_list`
```

## Body

> **What.** A `dart_codegen` action listed every transitive source of its deps as an input (`dart/private/dart_codegen.bzl`, `_transitive(cg.library_dep_srcs)`), also where an analyzer summary covered it, and every same-package file it stages as `--dep`. A body-only edit anywhere in the closure therefore re-ran the generator, with a byte-identical output.
>
> The builder shim now records the files the analyzer and the Builders really open, and writes the dependency sources it never opened to the action's `unused_inputs_list`:
> - `dart/ext/lib/input_recorder.dart` (new): an `IOOverrides` zone wraps every `File` and `Directory` constructed while the analysis context and the Builder pipeline run. Directory listings are wrapped as well, because the VM creates listed entities without going through `File(path)`. A read is content, length, timestamp or stat access, or `open`. Existence checks, path operations and listings are not reads. `unusedInputs()` maps a staged copy to its input and treats a symlink and its target as one input.
> - `builder_shim.dart`: `--prunable-inputs <file>` and `--unused-inputs-list <file>` (given together). The exec root is captured before the chdir into staging. Staging, which copies every `--dep`, is outside the recording zone.
> - `dart_codegen.bzl`: for generators built on the builder shim, under the new `//dart:codegen_prune_unused_inputs` (default on), the rule writes the prunable set (`--dep` files, `asset_deps`, `library_dep_srcs`) and declares `<name>.codegen_unused_inputs` as output and `unused_inputs_list`. The input, its parts, the package config, summaries, data and tools are never offered for pruning.
>
> **Why it is safe.** Only dependency sources can be pruned, and every read is recorded whichever API the read goes through. The list is a function of what was read, so a pruned input can only become needed through an edit to a file that was read. That edit re-runs the action and recomputes the list. A change in which files exist changes the command line (`--dep`) or the package config, whose staged roots are digest-named, so Bazel re-runs the action then too.
>
> **Tests.**
> - `//dart/ext:unused_inputs_test` covers:
>   - the recorder: reads, existence checks, listings, and reads outside the zone;
>   - the pure function: staged copies, links, directory inputs;
>   - four end-to-end shim runs: analyzer resolution, the AssetReader, plain `dart:io`, and a builder that reads nothing.
> - Analysis tests in `//dart/tests/analyzer_summary_fixture/codegen` cover a shim generator (reports), the flag off (does not), a plain generator (does not) and a Flutter closure (reports).
> - `//dart/ext:builder_shim_test` is unchanged and passes.
>
> **Verified on a downstream consumer** (69 packages, Bazel 9.3.0, macOS arm64):
> - every first-party build output is byte-identical with and without the change;
> - seven adversarial dependency edits each re-run the right generator and match a clean build;
> - a body-only edit in a core utility no longer re-runs the summarised codegen.
>
> **Not in this PR.** Flutter-closure codegen still gets no summaries, so it keeps the sources it resolves. Summaries are never pruned either: an API change re-runs every action that takes that package's summary.
>
> Changelog: `dart_codegen` no longer re-runs when only a function body changes in a dependency

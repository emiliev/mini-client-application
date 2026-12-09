<!-- U-0005 · repo: Mivr/ai_rules_dart (rules_flutter) · kind: feature · severity: S4 -->
# An `l10n.yaml` always means gen-l10n in the build; committed generated files cannot be used instead

## Summary
In a package whose `l10n.yaml` the `flutter` extension read, the `flutter_library`, `flutter_application` and `flutter_test` macros:
- declare a `flutter_gen_l10n` target (`_gen_l10n`) and a library of its outputs (`_l10n`);
- add that library to the target's `deps`;
- drop the copies of the generated files from a list `srcs`.

There is no attribute or flag to say "the generated files are committed; compile those". A repository that commits generated code and runs no generator in the build (to keep builds fast and reproducible without the generators) cannot keep an `l10n.yaml` next to its ARB files.

## Versions
ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), ai_rules_dart `rules_dart-v0.44.0`, Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon. Since `89d90571`.

## Reproduction
`repro/run.sh`: one package with `l10n.yaml`, an ARB file, and the output of `flutter gen-l10n` committed under `lib/l10n/`, globbed into the library's `srcs`. Nothing is built:

```
== committed by gen-l10n: lib/l10n/app_localizations.dart lib/l10n/app_localizations_en.dart
== implicit targets in //ui
  flutter_gen_l10n rule //ui:_gen_l10n
  flutter_library rule //ui:_l10n
== gen-l10n actions in the library's graph
  1 total action.
    FlutterGenL10n: 1
== committed generated files the library's srcs keep
  //ui:lib/ui.dart
```

## Expected and actual
| Flow | Expected | Actual |
|---|---|---|
| a package with `l10n.yaml` and committed gen-l10n output, opting out | the committed files are compiled, no `FlutterGenL10n` | no opt-out: gen-l10n runs in the build, and the committed files are dropped from `srcs` |

## Analysis
`flutter/private/flutter_gen_l10n.bzl` `l10n_attach` (245–) runs for every target in a project with localizations. It returns early only for a non-main repository, a package without an index entry, or a target outside `lib/` when not `always`. Neither the rule's attributes nor a build setting are consulted. Stock Flutter has no opt-out either: with an `l10n.yaml`, `flutter: generate: true` is required, and `flutter build` regenerates. But stock writes into the source tree, so the committed copies and the generated ones are the same files. Under Bazel they are two copies, and the committed one is silently dropped.

## Proposed change
Changelog: `gen_l10n = False` keeps committed l10n files instead of generating them in the build

An attribute that `l10n_attach` reads first (`gen_l10n = False`: leave `srcs` and `deps` as written), or a build setting for the whole repository. No patch: the shape (attribute, setting, or both) is upstream's choice; the macro change itself is a few lines.

**Our workaround:** no `l10n.yaml` next to the committed output. Our generator passes the options as flags, and CI gate 13 fails if a generator action appears in the build.

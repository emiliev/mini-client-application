<!-- U-0004 · repo: Mivr/ai_rules_dart (rules_flutter) · kind: bug (silent asset loss) · severity: S1 -->
# A `flutter_library` without its own `pubspec.yaml` in `data` silently drops the assets of every package behind it

## Summary
If a `flutter_library` between an app and an asset-declaring package does not list its own `pubspec.yaml` in `data`, the app's bundle loses the assets of every package reached only through it. The build passes with no error and no warning.

Downstream, an app built green with all 72 images of a fixture package missing: one wiring library had no pubspec in `data`. It was noticed only later.

## Versions
ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), ai_rules_dart `rules_dart-v0.44.0`, Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon. First seen on `rules_flutter-v0.42.0`.

## Reproduction
`repro/run.sh`: `media` (its pubspec declares `assets/logo.txt`) ← `mid` ← an app (`flutter_application` with its own pubspec, depending on `mid`). It builds the app twice:

```
== the app's bundle
  with_mid_pubspec: logo.txt in the app's bundle: 1; warnings in the build output: 0
  without_mid_pubspec: logo.txt in the app's bundle: 0; warnings in the build output: 0
```

## Expected and actual
| Flow | Expected | Actual |
|---|---|---|
| `mid` without `pubspec.yaml` in `data` | `logo.txt` bundled, or the build fails naming `mid` | not bundled; build green; no warning |

## Analysis
- **The asset tool builds pub's package graph from the package config** (`flutter/private/assets_tool/flutter_assets_tool.dart`, `_packageGraph`, about 497–560). A package that is not in the lock's graph takes its dependencies from its own `pubspec.yaml` under its root (line 535). A pubspec that is not an input does not exist in the sandbox, so `existsSync()` is false and the package gets an empty dependency list.
- **So the graph stops at `mid`.** The tool's asset collection walks the graph from the root, so it never reaches `media`, and `media`'s assets are not bundled.
- **Nothing reports it.** The check below the graph (`absent`) covers only the root's own dependencies.

## Proposed change
Changelog: A Flutter package without its `pubspec.yaml` among its files fails the bundle, naming it

Either:
- **(a)** in `_packageGraph`, fail with the package's name and the target to fix when a package of the config has no pubspec input and the root's graph would pass through it (a first-party package of the closure); or
- **(b)** have `flutter_library` add its package's `pubspec.yaml` to its own files when the macro finds one, as the project macros already do for tests.

(b) prevents the mistake, and (a) catches it for hand-written rules. No patch: which one is upstream's choice. A one-line fail in (a) would be easy to add.

**Our guard meanwhile:** CI gate 12 checks that every `flutter_library` lists its `pubspec.yaml` in `data`.

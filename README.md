# mini-client

[![CI](https://github.com/emiliev/mini-client-application/actions/workflows/ci.yml/badge.svg)](https://github.com/emiliev/mini-client-application/actions/workflows/ci.yml)

An enterprise Marvel app in the Tide "Project Miniclient" architecture, built with Bazel. Project knowledge lives in [`documents/`](documents/README.md); agents start with [`CLAUDE.md`](CLAUDE.md).

## Developing

Bazel builds, tests and CI; it runs no code generator. Generated code (freezed, json_serializable, retrofit, go_router_builder, injectable, gen-l10n and the BDD tests) is committed next to its inputs ([ADR-0019](documents/adr/0019-committed-generated-code.md)), so a fresh checkout analyses cleanly in the IDE. `tool/gen.sh` is the one way to write it.

### First run

```sh
fvm install                               # Flutter 3.47.7 (.fvmrc)
tool/ide_sync --env dev                   # config asset, Xcode project, pub get (what `flutter run` needs)
# open the repo in the IDE (Dart SDK / Flutter SDK path: .fvm/flutter_sdk)
cd app/mini_client
fvm flutter run -d <simulator id>         # `xcrun simctl list devices booted`
```

`flutter run` gives breakpoints and hot reload on the real checkout. `--env` picks `tool/bazel/config/<env>.json` (`dev`, `e2e`, `perf`) as `assets/app_config.json`; Bazel bundles the same file with `--//tool/bazel/config:env=<env>`. `tool/ide_sync --clean` removes what it wrote.

### Generated code

```sh
tool/gen.sh feature/characters/characters_list   # one package (or several)
tool/gen.sh --all                                 # every package (about 100 s)
tool/gen.sh --check --all                         # stale, missing or orphaned generated files: exit 1
tool/gen.sh --check -v <package dir>              # ... with the first lines of each stale diff
tool/gen.sh --scaffold <package dir>              # stubs for BDD steps no file defines
```

| You changed | Run |
|---|---|
| A freezed/json/retrofit/injectable/go_router source, an ARB, a `.feature` or a step file name | `tool/gen.sh <package dir>`, commit the result, then `r` in `flutter run` |
| A type another package's generated code uses (a DTO in a utility) | `tool/gen.sh --all` (it runs packages in dependency order) |
| Only function bodies, widgets, styles | Nothing: hot reload |
| `pubspec.yaml` of any package | `tool/ide_sync --env dev` (it runs `fvm flutter pub get`), then restart `flutter run` |

Before you hand off, `tool/gen.sh --check --all` must pass; the TL runs it as a merge gate. CI does not run it (the PO wants no code generation in CI).

gen-l10n options live in each package's `l10n.gen.yaml`, not `l10n.yaml`: with an `l10n.yaml` the next rules release would run gen-l10n inside Bazel, and `flutter pub get` would rewrite the committed files. A bare `fvm flutter gen-l10n` in a package therefore needs the options as flags; use `tool/gen.sh` instead.

### Bazel builds the committed sources

```sh
tool/bazelw test //...                    # all tests
tool/bazelw build --config=sim //app/mini_client:mini_client_ios
```

A library globs `lib/**/*.dart`, generated parts included; no BUILD rule generates code. `mcgen buildgen` writes this shape for feature packages and generated wiring groups. A BDD suite is `mc_bdd_tests(...)` (`//tool/bazel:defs.bzl`) over the committed `test/feature/*_test.dart` and `bdd_test_main.dart`. Generated files are excluded from the lint (`mc_analysis` excludes them; the BDD suite mains carry `ignore_for_file: type=lint`) and from the format gate; a library that holds gen-l10n output, and every `bdd_test`, carries `no-dart-format` because those outputs are not formatter-stable ([F-0086](documents/findings/F-0086-committed-generated-code.md)).

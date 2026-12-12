| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 1 |
| 2 | bazel test //... (affected: graph change) | PASS | 2 |
| 3 | bazel build lint //... (affected: graph change) | PASS | 1 |
| 4 | mc_arch_check | PASS | 1 |
| 5 | format gate | PASS | 5 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 28 |
| 7 | l10n_check | PASS | 0 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 13 |
| 10 | sim app build (affected: graph change) | PASS | 1 |
| 11 | app-tagged tests (affected: everything) | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 1 |
| 13 | no code generator in the build | PASS | 1 |
| 14 | Dart matches Flutter's Dart | PASS | 2 |
| 15 | one test asset tree | PASS | 2 |
| 16 | affected-mode unit tests | PASS | 10 |
| 17 | every .dart file analysed or allow-listed | PASS | 0 |
| | total | PASS | 69 |

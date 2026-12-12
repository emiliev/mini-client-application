| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 1 |
| 2 | bazel test //... | PASS | 6 |
| 3 | bazel build lint //... | PASS | 2 |
| 4 | mc_arch_check | PASS | 2 |
| 5 | format gate | PASS | 4 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 29 |
| 7 | l10n_check | PASS | 0 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 14 |
| 10 | sim app build | PASS | 6 |
| 11 | app-tagged tests | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 1 |
| 13 | no code generator in the build | PASS | 1 |
| 14 | Dart matches Flutter's Dart | PASS | 2 |
| 15 | one test asset tree | PASS | 3 |
| 16 | affected-mode unit tests | PASS | 9 |
| 17 | every .dart file analysed or allow-listed | PASS | 1 |
| | total | PASS | 82 |

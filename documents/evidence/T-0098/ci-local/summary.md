| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 0 |
| 2 | bazel test //... | PASS | 1 |
| 3 | bazel build lint //... | PASS | 1 |
| 4 | mc_arch_check | PASS | 3 |
| 5 | format gate | PASS | 7 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 47 |
| 7 | l10n_check | PASS | 0 |
| 8 | flow_builder provenance | PASS | 2 |
| 9 | no direct overlays | PASS | 17 |
| 10 | sim app build | PASS | 2 |
| 11 | app-tagged tests | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 1 |
| 13 | no code generator in the build | PASS | 1 |
| 14 | Dart matches Flutter's Dart | PASS | 1 |
| 15 | one test asset tree | PASS | 2 |
| 16 | affected-mode unit tests | PASS | 15 |
| 17 | every .dart file analysed or allow-listed | PASS | 4 |
| | total | PASS | 104 |

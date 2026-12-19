| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 0 |
| 2 | bazel test //... | PASS | 1 |
| 3 | bazel build lint //... | PASS | 1 |
| 4 | mc_arch_check | PASS | 1 |
| 5 | format gate | PASS | 5 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 32 |
| 7 | l10n_check | PASS | 0 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 14 |
| 10 | sim app build | PASS | 0 |
| 11 | app-tagged tests | PASS | 1 |
| 12 | flutter_library pubspec in data | PASS | 0 |
| 13 | no code generator in the build | PASS | 1 |
| 14 | Dart matches Flutter's Dart | PASS | 1 |
| 15 | one test asset tree | PASS | 2 |
| 16 | affected-mode unit tests | PASS | 13 |
| 17 | every .dart file analysed or allow-listed | PASS | 0 |
| | total | PASS | 73 |

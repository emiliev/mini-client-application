| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 5 |
| 2 | bazel test //... | PASS | 12 |
| 3 | bazel build lint //... | PASS | 3 |
| 4 | mc_arch_check | PASS | 5 |
| 5 | format gate | PASS | 27 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 92 |
| 7 | l10n_check | PASS | 1 |
| 8 | flow_builder provenance | PASS | 2 |
| 9 | no direct overlays | PASS | 29 |
| 10 | sim app build | PASS | 3 |
| 11 | app-tagged tests | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 1 |
| 13 | no code generator in the build | PASS | 3 |
| 14 | Dart matches Flutter's Dart | PASS | 2 |
| 15 | one test asset tree | PASS | 7 |
| | total | PASS | 192 |

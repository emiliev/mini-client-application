| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 0 |
| 2 | bazel test //... | PASS | 6 |
| 3 | bazel build lint //... | PASS | 0 |
| 4 | mc_arch_check | PASS | 2 |
| 5 | format gate | PASS | 4 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 28 |
| 7 | l10n_check | PASS | 1 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 13 |
| 10 | sim app build | PASS | 2 |
| 11 | app-tagged tests | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 1 |
| 13 | no code generator in the build | PASS | 4 |
| 14 | Dart matches Flutter's Dart | PASS | 2 |
| | total | PASS | 64 |

| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 3 |
| 2 | bazel test //... | PASS | 11 |
| 3 | bazel build lint //... | PASS | 4 |
| 4 | mc_arch_check | PASS | 3 |
| 5 | format gate | PASS | 21 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 76 |
| 7 | l10n_check | PASS | 2 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 24 |
| 10 | sim app build | PASS | 3 |
| 11 | app-tagged tests | PASS | 1 |
| 12 | flutter_library pubspec in data | PASS | 0 |
| 13 | no code generator in the build | PASS | 3 |
| 14 | Dart matches Flutter's Dart | PASS | 2 |
| 15 | one test asset tree | PASS | 5 |
| 16 | affected-mode unit tests | PASS | 12 |
| | total | PASS | 171 |

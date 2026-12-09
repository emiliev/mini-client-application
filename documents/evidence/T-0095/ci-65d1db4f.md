| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 2 |
| 2 | bazel test //... | PASS | 8 |
| 3 | bazel build lint //... | PASS | 3 |
| 4 | mc_arch_check | PASS | 1 |
| 5 | format gate | PASS | 7 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 38 |
| 7 | l10n_check | PASS | 1 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 15 |
| 10 | sim app build | PASS | 8 |
| 11 | app-tagged tests | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 0 |
| 13 | no code generator in the build | PASS | 2 |
| 14 | Dart matches Flutter's Dart | PASS | 1 |
| | total | PASS | 87 |
ci rc=0

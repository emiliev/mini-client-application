| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 3 |
| 2 | bazel test //... (affected: graph change) | PASS | 2 |
| 3 | bazel build lint //... (affected: graph change) | PASS | 2 |
| 4 | mc_arch_check | PASS | 3 |
| 5 | format gate | PASS | 20 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 77 |
| 7 | l10n_check | PASS | 1 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 27 |
| 10 | sim app build (affected: graph change) | PASS | 2 |
| 11 | app-tagged tests (affected: everything) | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 0 |
| 13 | no code generator in the build | PASS | 3 |
| 14 | Dart matches Flutter's Dart | PASS | 1 |
| 15 | one test asset tree | PASS | 5 |
| 16 | affected-mode unit tests | PASS | 10 |
| | total | PASS | 157 |

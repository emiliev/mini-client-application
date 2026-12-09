| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 0 |
| 2 | bazel test //... | PASS | 18 |
| 3 | bazel build lint //... | PASS | 2 |
| 4 | mc_arch_check | PASS | 5 |
| 5 | format gate | PASS | 9 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 53 |
| 7 | l10n_check | PASS | 5 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 26 |
| 10 | sim app build | PASS | 3 |
| 11 | app-tagged tests | PASS | 0 |
| 12 | flutter_library pubspec in data | PASS | 1 |
| 13 | no code generator in the build | PASS | 3 |
| | total | PASS | 126 |

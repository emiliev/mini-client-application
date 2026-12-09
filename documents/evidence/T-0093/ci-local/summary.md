| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 0 |
| 2 | bazel test //... | PASS | 7 |
| 3 | bazel build lint //... | PASS | 1 |
| 4 | mc_arch_check | PASS | 1 |
| 5 | format gate | PASS | 7 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 43 |
| 7 | l10n_check | PASS | 1 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 16 |
| 10 | sim app build | PASS | 1 |
| 11 | app-tagged tests | PASS | 1 |
| 12 | flutter_library pubspec in data | PASS | 0 |
| 13 | no code generator in the build | PASS | 3 |
| | total | PASS | 82 |

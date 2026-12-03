| 1 | rules_fork.sh check | PASS | 0 |
| 2 | bazel test //... | PASS | 5 |
| 3 | bazel build lint //... | PASS | 0 |
| 4 | mc_arch_check | PASS | 1 |
| 5 | format gate | PASS | 2 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 120 |
| 7 | l10n_check | PASS | 1 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 4 |
| 10 | sim app build | PASS | 1 |
| 11 | app-tagged tests | PASS | 0 |
| | total | PASS | 135 |

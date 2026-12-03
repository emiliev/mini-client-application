| # | Gate | Result | Seconds |
|---|---|---|---|
| 1 | rules_fork.sh check | PASS | 3 |
| 2 | bazel test //... | PASS | 126 |
| 3 | bazel build lint //... | PASS | 6 |
| 4 | mc_arch_check | PASS | 5 |
| 5 | format gate | PASS | 11 |
| 6 | mcgen analyze, test, wire and buildgen --check | PASS | 240 |
| 7 | l10n_check | PASS | 4 |
| 8 | flow_builder provenance | PASS | 1 |
| 9 | no direct overlays | PASS | 4 |
| 10 | sim app build | PASS | 80 |
| 11 | app-tagged tests | PASS | 1 |
| | total | PASS | 481 |

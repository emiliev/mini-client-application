# T-0086-AC7: the gates

Run by the Engineer on `fleet/T-0086-committed-generated-code` (first at `8a9e0494`; re-run after the review round at `60131e20`, the `origin/main` merge), output base `/tmp/mc-ob-T-0086-eng`.

| Gate | Result | Evidence |
|---|---|---|
| `tool/ci/ci.sh` (all 11 gates, locally) | PASS | `T-0086-AC7_ci_local.md` |
| `test --config=lint --lockfile_mode=error //...` | PASS, 247/247 (46 re-run after the `paged_state` change) | ci gate 2 and 3; F-0086 |
| `build --config=sim //app/mini_client:mini_client_ios` | PASS | ci gate 10 |
| `bazel run //tool/mc_arch_check:bin` | PASS (`mc_arch_check: OK`) | ci gate 4 |
| format gate (`tool/checks/lib/format_gate.sh`) | PASS (1,569 files, 0 changed) | ci gate 5 |
| `tool/rules_fork.sh check` | PASS (`1 patch(es) apply strictly on pin e7163aab8f91`, `ai_rules_flutter` queue empty) | ci gate 1 |
| `tool/checks/T-0065-AC5_gates.sh` | PASS: mcgen (421 tests) and tool/gen (36 tests) analyse and test clean; `pubspec.lock` is unchanged; `MODULE.bazel.lock` is reported as changed with the patch queue (expected) | `T-0086-AC7_T-0065-AC5_gates.md` |
| `tool/perf` unit tests (`python3 -I -m unittest discover -s tests`) | PASS, 86 tests (1 skipped, as before) | `T-0086-AC7_perf_unittest.log` |
| `tool/gen.sh --check --all` | PASS (`GEN_CHECK ok packages=78`) | `T-0086-AC1_check_all.log` |
| `cd tool/gen && fvm dart analyze --fatal-infos && fvm dart test` | PASS, 36 tests | |
| `cd tool/loc && fvm dart test` | PASS, 26 tests | |
| mcgen checks | PASS | `T-0086-AC5_mcgen_checks.txt` |
| The seven mcgen archetype probes (LD, SC, SR, FW, DB, ST, IX) | PASS | `probes/` (`scripts/run_probes.sh`) |
| The six seeded staleness edits | PASS | `T-0086-AC6_seeded_edits.log` |

No wall times or memory are reported (ADR-0019 brief: counts only).

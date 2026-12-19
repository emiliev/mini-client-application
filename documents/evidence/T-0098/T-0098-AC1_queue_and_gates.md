# T-0098-AC1: no queue patch remains, `rules_fork.sh check` passes, the gates pass

Given the release, when the tree is bumped, then no queue patch remains (or each one that remains is named in the
hand-off with the reason), `tool/rules_fork.sh check` passes and the TL merge gates pass.

| Claim | Evidence |
|---|---|
| No queue patch remains | `third_party/rules_patches/ai_rules_dart/` and `…/ai_rules_flutter/` hold only their `BUILD.bazel`; `MODULE.bazel` lists no `patches`. Each removed patch's upstream original is in the release: `upstream-originals-in-release.tsv` (GitHub compare against `bdb14f9e` / `f7406d15`: `ahead`, `behind_by=0` for #213, #242, #291, #295) |
| `rules_fork.sh check` passes | `step2/rules_fork_check_verified.txt` (with private clones of `SimpleSoftwareOrg/ai_rules_dart`: commit, subdir and url tag verified for both modules; then, cleaned up, the plain `check`), `ci-local/gate-1.log` |
| The CI script | `ci-local/summary.md`: 17 of 17 PASS (build, `test --config=ci //...`, lint, `mc_arch_check`, the format gate, gates 6 to 17), run on `c1811bf1`; the later commits change gate 13's list (re-run: `step9/gate13_no_generator.md`), three BUILD attribute names (`step8/minimum_os_version-sim-builds.log`) and documents; the final run on the handoff head is `ci-local-final/summary.md` |
| Flake check | `flake/test-all-runs3-nocache.log`: `test --config=ci //... --runs_per_test=3 --nocache_test_results`, "Executed 504 out of 504 tests: 504 tests pass" (1,512 runs, 0 failures, 0 flaky) |
| iOS simulator app | `boot/boot.txt`, `boot/boot-dev.png`: `//app/mini_client:mini_client_ios` (`--config=sim`) installed on `mc-T-0098-engineer`, running after 12 s, home with Inter and `env=dev`; the simulator deleted, `simctl list` identical |
| e2e | `e2e/e2e-summary.md`: 24 of 24 PASS on `mc-T-0098-engineer-85999` (created and deleted by `tool/e2e_ios.sh`), `e2e/simctl-diff.txt` identical |

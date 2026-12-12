# T-0097 step 2: the lint configs

Clone of HEAD `648c77c4`, package `//utility/mc_formatters/...`, own output base, no disk cache; seed `mcSeed() => 1;`.

| Step | Detail | Verdict |
|---|---|---|
| 1. build --config=lint, clean: passes, no kernel compiled | exit 0; DartKernel 0, DartKernelLink 0 | PASS |
| 2. build --config=lint_all, clean: passes, kernels compiled | exit 0; DartKernel 4 | PASS |
| 3. test --config=lint, clean: passes and the test ran | exit 0; test.xml found | PASS |
| 4. build --config=lint, analyzer seed in lib/: fails | exit 1 | PASS |
| 5. build --config=lint_all, analyzer seed in lib/: fails | exit 1 | PASS |
| 6. test --config=lint, analyzer seed in lib/: fails | exit 1 | PASS |
| 8. tool/analyze.sh --all, analyzer seed in lib/: exits 1 and prints the diagnostic | exit 1 | PASS |
| 7. test --config=lint, analyzer seed in test/: fails | exit 1 | PASS |

RESULT: PASS

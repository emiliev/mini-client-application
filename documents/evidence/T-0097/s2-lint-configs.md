# T-0097: the lint and analyze configs

Clone of HEAD `fbcf55fd`, package `//utility/mc_formatters/...`, own output base, no disk cache; seed `mcSeed() => 1;`.

| Step | Detail | Verdict |
|---|---|---|
| 1. build --config=analyze, clean: passes, no kernel compiled | exit 0; DartKernel 0, DartKernelLink 0 | PASS |
| 2. build --config=lint, clean: passes, kernels compiled | exit 0; DartKernel 4 | PASS |
| 3. test --config=lint, clean: passes and the test ran | exit 0; test.xml found | PASS |
| 4. build --config=analyze, analyzer seed in lib/: fails | exit 1 | PASS |
| 5. build --config=lint, analyzer seed in lib/: fails | exit 1 | PASS |
| 6. test --config=lint, analyzer seed in lib/: fails | exit 1 | PASS |
| 8. tool/analyze.sh //utility/mc_formatters/..., analyzer seed in lib/: exits 1 and prints the diagnostic | exit 1 | PASS |
| 7. test --config=lint, analyzer seed in test/: fails | exit 1 | PASS |
| 9. tool/analyze.sh --base HEAD, analyzer seed in an e2e journey: exits 1 and prints it | exit 1; Analyzing 1 affected target(s) and 1 target(s) a dart_analysis_test checks ... | PASS |

RESULT: PASS

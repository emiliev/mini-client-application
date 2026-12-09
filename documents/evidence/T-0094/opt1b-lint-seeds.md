# T-0094 OPT 1: the lint gate still catches seeded errors

Clone of HEAD `4a02ca88`, package `//utility/mc_formatters/...`, own output base; seeds: `mcPerfSeed() => 1;` (always_declare_return_types) and `int  mcPerfSeed( )=>1 ;` (format).

| step | want | got | verdict |
|---|---|---|---|
| 0. lint, no seed | expected pass | exit 0 | PASS |
| 1. lint, analyzer seed in lib/ | expected fail | exit 1 | PASS |
| 2. lint, format seed in lib/ | expected fail | exit 1 | PASS |
| 3. lint, analyzer seed in test/ | expected fail | exit 1 | PASS |
| 4. lint, format seed in test/ | expected fail | exit 1 | PASS |
| 5. test (no analysis), analyzer seed in test/ | expected pass | exit 0 | PASS |

RESULT: PASS

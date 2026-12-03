# T-0087 P-139 a: `tool/gen.sh --check --since` against `--check --all`

The tree after wave 3 (HEAD `15b7f6f0`, 123 workspace members, of them 114 packages). These are wall-clock times on a machine that was not quiet. Each case touches one file in one package and runs `--since HEAD`.

| case | time | exit | selection |
|---|---|---|---|
| nothing changed | 4 s | 0 | 0 changed, 0 with dependents, of 123 |
| one feature (teams_list) | 101 s | 0 | 1 changed, 4 with dependents, of 123 |
| a fixture package (mc_fixtures_comics) | 415 s | 0 | 1 changed, 51 with dependents, of 123 |
| the hottest utility (mc_prelude) | 561 s | 0 | 1 changed, 91 with dependents, of 123 |
| `--check --all` | 619 s | 0 | 123 |

A wave touches fixture packages, so its `--since` check covers about half the tree or more. The gain is large for a change to a leaf feature and small for a change to a shared utility.

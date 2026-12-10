# T-0094 OPT 3: tool/gen.sh alone leaves a buildable tree

clone of `5b8a56db`

## 1. feature/teams/teams_roster (buildgen owns the BUILD file)
`tool/gen.sh --check feature/teams/teams_roster` after the edit: exit 1
```
STALE feature/teams/teams_roster/test/feature/teams_roster_test.dart
GEN_CHECK FAILED packages=1 stale=1 missing=0 orphaned=0
```
`tool/gen.sh feature/teams/teams_roster`: exit 0
```
GEN feature/teams/teams_roster: wrote 1, unchanged 12, removed 0
feature/teams/teams_roster/BUILD.bazel: wrote
mcgen buildgen: 1 BUILD file(s), 1 written
```
- the BUILD file now lists `//utility/mc_test_steps:nothing_overflows`
- `tool/gen.sh --check feature/teams/teams_roster` passes
`bazel test //feature/teams/teams_roster:bdd_test`: exit 0

## 2. spike/bdd_sample (hand-written BUILD file)
`tool/gen.sh spike/bdd_sample`: exit 1
```
MISSING_DEP spike/bdd_sample/BUILD.bazel: add "//utility/mc_test_steps:nothing_overflows" to the deps of mc_bdd_tests(name = "bdd_test") (imported by test/feature/greeting_browse_test.dart; the BUILD file is hand-written, so mcgen buildgen does not add it)
```
- names the label to add
- with the label added, `tool/gen.sh spike/bdd_sample` passes
`bazel test //spike/bdd_sample:bdd_test`: exit 0

**PASS T-0094-OPT3**

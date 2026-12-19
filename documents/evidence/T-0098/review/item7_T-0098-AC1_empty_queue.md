# T-0098-AC1: the rules patch queue is empty

- queue directories: no `*.patch` under `third_party/rules_patches/`
- MODULE.bazel: no `patches =` and no queue patch label
- `tool/rules_fork.sh check`: exit 0
```
check ai_rules_dart: queue empty, OK
  (pin format valid; commit, subdir, url tag not verified: no local clone has pin bdb14f9e3e3a)
check ai_rules_flutter: queue empty, OK
  (pin format valid; commit, subdir, url tag not verified: no local clone has pin f7406d15450d)
```

**PASS T-0098-AC1_empty_queue**

## Negative control (2026-12-19)
An empty `third_party/rules_patches/ai_rules_dart/0001-negative-control.patch` (created, checked, deleted): exit 1, "queue directories: **patches present**" and `rules_fork.sh check` failed ("does not apply strictly on pin bdb14f9e3e3a").

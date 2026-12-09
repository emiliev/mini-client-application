"""T-0093: move MODULE.bazel's pins to rules_dart-v0.44.0 / rules_flutter-v0.49.0 (run from the repo root)."""
p = 'MODULE.bazel'
s = open(p).read()
reps = [
    ('version = "0.38.0", repo_name = "rules_dart"', 'version = "0.44.0", repo_name = "rules_dart"'),
    ('version = "0.42.0", repo_name = "rules_flutter"', 'version = "0.49.0", repo_name = "rules_flutter"'),
    ('commit=54e90085534562902d88a02af0ce07f019740198 subdir=rules_dart', 'commit=5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f subdir=rules_dart'),
    ('releases/download/rules_dart-v0.38.0/rules_dart-v0.38.0.tar.gz', 'releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz'),
    ('sha256-iIKjXYV51ZRqojJjNp2s8zlZZiXtVo/e2j0OAkpccig=', 'sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8='),
    ('strip_prefix = "rules_dart-0.38.0"', 'strip_prefix = "rules_dart-0.44.0"'),
    ('commit=9330ed6eb02f9671da6d0de656fd20d92e2eb858 subdir=rules_flutter', 'commit=234c191a826d3967808f4d3dad2a745d0ca479a6 subdir=rules_flutter'),
    ('releases/download/rules_flutter-v0.42.0/rules_flutter-v0.42.0.tar.gz', 'releases/download/rules_flutter-v0.49.0/rules_flutter-v0.49.0.tar.gz'),
    ('sha256-ccKLAvcuIqIkRV2CZHkNFS+HRTg7Czw/3RP3DEnXoiE=', 'sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30='),
    ('strip_prefix = "rules_flutter-0.42.0"', 'strip_prefix = "rules_flutter-0.49.0"'),
    ('# Pinned release archives (ADR-0020, T-0091).', '# Pinned release archives (ADR-0020; T-0091, bumped in T-0093).'),
]
for a, b in reps:
    assert s.count(a) == 1, a
    s = s.replace(a, b)
open(p, 'w').write(s)
print('ok')

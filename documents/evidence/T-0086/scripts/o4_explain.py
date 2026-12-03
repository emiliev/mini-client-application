"""Full O4 comparison of two staging_ab manifests, with every file classified.
usage: o4_explain.py <base.json> <after.json> <out.json>
A file only in base is expected when it is a retired codegen output (see
CODEGEN); everything else is listed for explanation."""
import json, re, sys
from collections import Counter

b = json.load(open(sys.argv[1]))
a = json.load(open(sys.argv[2]))

# Outputs of the retired codegen actions and their staging libraries.
CODEGEN = [
    (r'\.(json_serializable|retrofit|go_router)\.g\.part$', 'codegen part (DartCodegen)'),
    (r'\.injectable\.json$', 'injectable shard (DartCodegen)'),
    (r'/lib/.*\.(g|freezed)\.dart$', 'generated Dart in bazel-bin (now a source file)'),
    (r'/test/.*\.(g|freezed)\.dart$', 'generated Dart in bazel-bin (now a source file)'),
    (r'/lib/src/di/[^/]*\.config\.dart$', 'generated Dart in bazel-bin (now a source file)'),
    (r'/lib/src/l10n/[^/]*_l10n[^/]*\.dart$', 'generated Dart in bazel-bin (now a source file)'),
    (r'/test/feature/[^/]*_test\.dart$', 'generated Dart in bazel-bin (now a source file)'),
    (r'/test/feature/bdd_test_main\.dart$', 'generated Dart in bazel-bin (now a source file)'),
    (r'/_stage(_dto|_frz)?[./]', 'staging library of the generators (_stage*)'),
    (r'/(_[a-z0-9_]+_(freezed|json_part|retrofit_part|go_router_part|g)|[a-z_]+_(freezed|go_router_part|g)|di_config[a-z_]*|_l10n|bdd_test_gen_[a-z0-9_]+|bdd_test_main|_bdd_test_gen_[a-z0-9_]+)[./]', 'output of a retired codegen target'),
    (r'\.dart_analyze[^/]*\.(summary|source)\.proj', 'staged analysis project'),
    (r'_inj\.package_config\.json$', 'injectable shard package config (DartCodegen input)'),
    (r'/step_index\.bdd_steps\.json$', 'BDD step index (bdd_step_index, patch 0003)'),
    (r'/(bdd_test|[a-z0-9_]+)\.dart_analyze\.(format_manifest|formatted)$',
     'format check of a target now tagged no-dart-format (gen-l10n library or bdd_test; repo format gate checks its hand-written files)'),
    (r'^(darwin_arm64-opt|ios_sim[^/]*)/bin/.*\.dart_analyzer_summary\.(sum|package_config\.json)$',
     'analyzer summary in the device or simulator configuration, read only by codegen actions there'),
]


def why(p):
    for rx, reason in CODEGEN:
        if re.search(rx, p):
            return reason
    return None


common = sorted(set(a) & set(b))
differ = [p for p in common if a[p] != b[p]]
only_b = sorted(set(b) - set(a))
only_a = sorted(set(a) - set(b))
res = {
    'compared': len(common),
    'identical_common': len(common) - len(differ),
    'differing': differ,
    'only_in_base': {'count': len(only_b), 'by_reason': Counter(why(p) or 'UNEXPLAINED' for p in only_b),
                     'unexplained': [p for p in only_b if not why(p)]},
    'only_in_after': {'count': len(only_a), 'files': only_a},
}
json.dump(res, open(sys.argv[3], 'w'), indent=1, sort_keys=True)
print('compared', len(common), 'differing', len(differ), 'only_base', len(only_b), 'only_after', len(only_a))
print('only_base reasons', dict(res['only_in_base']['by_reason']))
for p in differ:
    print('DIFFER', p)
for p in only_a:
    print('ONLY_AFTER', p)
for p in res['only_in_base']['unexplained'][:80]:
    print('ONLY_BASE?', p)

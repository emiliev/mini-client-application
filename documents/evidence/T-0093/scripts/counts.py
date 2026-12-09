"""T-0093-AC6: actions per mnemonic before/after for `test //...` and the app build, plus the kernel anatomy.

usage: python3 -I counts.py <before dir> <after dir>  > markdown
"""
import collections
import sys

B, A = sys.argv[1], sys.argv[2]


def load(p):
    d = {}
    for l in open(p):
        if ':' in l:
            k, v = l.rsplit(':', 1)
            d[k.strip()] = int(v)
    return d


def table(title, query, f):
    o, n = load('%s/%s' % (B, f)), load('%s/%s' % (A, f))
    print('\n## %s\n\n%s\n\n| Mnemonic | Before | After | Change |\n|---|---|---|---|' % (title, query))
    print('| **total** | **%d** | **%d** | %+d |' % (sum(o.values()), sum(n.values()), sum(n.values()) - sum(o.values())))
    for k in sorted(set(o) | set(n), key=lambda k: (-max(o.get(k, 0), n.get(k, 0)), k)):
        a, b = o.get(k, 0), n.get(k, 0)
        print('| %s | %d | %d | %s |' % (k, a, b, '%+d' % (b - a) if b != a else ''))


def kernel(d):
    rows = [l.rstrip('\n').split('\t') for l in open('%s/kernel-actions.tsv' % d) if l.strip()]
    by_mc = collections.Counter((m, c.split('-ST-')[0] + ('-ST' if '-ST-' in c else '')) for m, c, _ in rows)
    labels = collections.defaultdict(set)
    for m, c, l in rows:
        if m.startswith('DartKernel') and m != 'DartKernelLink':
            labels[l].add(c)
    return by_mc, labels


print('# T-0093-AC6: action counts, before (`8da1b00d`, rules_dart 0.38.0 / rules_flutter 0.42.0) and after (this branch, rules_dart 0.44.0 / rules_flutter 0.49.0)')
print('\nThe configured action graph (aquery), not executed spawns; no timings. Raw lists: `before/` and `after/`.')
table('`test //...` (with the dart_analyze and dart_format output groups, as `.bazelrc` sets them under `test`)',
      '`aquery --output_groups=+dart_analyze,+dart_format \'deps(tests(//...))\'`', 'actions-test-all.txt')
table('The app build', '`aquery --config=sim \'deps(//app/mini_client:mini_client_ios)\'`', 'actions-app-sim.txt')
ob, ol = kernel(B)
nb, nl = kernel(A)
print('\n## Kernel-family actions in `deps(tests(//...))`, by configuration (for T-0094)\n')
print('Configuration names are shortened: `-ST` stands for the transitioned configuration of the pure-Dart tests (`darwin_arm64-fastbuild-ST-<hash>`, the same hash before and after).\n')
print('| Mnemonic | Configuration | Before | After |\n|---|---|---|---|')
for k in sorted(set(ob) | set(nb)):
    print('| %s | %s | %d | %d |' % (k[0], k[1], ob.get(k, 0), nb.get(k, 0)))
for name, labels in (('before', ol), ('after', nl)):
    multi = sorted(l for l, cs in labels.items() if len(cs) > 1)
    print('\n- %s: %d labels with a `DartKernel*` module action; **%d compiled in more than one configuration**'
          % (name, len(labels), len(multi)))
same = sorted(l for l, cs in nl.items() if len(cs) > 1) == sorted(l for l, cs in ol.items() if len(cs) > 1)
print('- the set of labels compiled in more than one configuration is %s before and after' % ('the same' if same else 'different'))
print('\nThe per-action list (mnemonic, configuration, label) is `after/kernel-actions.tsv`; per test target, count its rows over `deps(<test>)`.')

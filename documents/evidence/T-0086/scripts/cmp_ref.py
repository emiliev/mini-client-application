"""Compare the generated files in a tree against the Bazel reference tree.
usage: cmp_ref.py <ref dir> <tree> [<package dir>...]  (default: every package)
Prints EQUAL/DIFFER/MISSING(in tree)/EXTRA(in tree, not in ref) and a summary."""
import hashlib, os, re, sys
ref, co = sys.argv[1], sys.argv[2]
pk = sys.argv[3:]
GEN = [r'(^|/)[^/]*\.g\.dart$', r'(^|/)[^/]*\.freezed\.dart$', r'^lib/src/di/[^/]*\.config\.dart$',
       r'^lib/src/l10n/[^/]*_l10n[^/]*\.dart$', r'^test/feature/[^/]*_test\.dart$', r'^test/feature/bdd_test_main\.dart$']


def is_gen(rel):
    return any(re.search(g, rel) for g in GEN)


def files(base):
    out = set()
    for dp, dns, fns in os.walk(base):
        dns[:] = [d for d in dns if d not in ('.dart_tool', 'build', 'ios', '.mcgen')]
        for f in fns:
            out.add(os.path.relpath(os.path.join(dp, f), base))
    return out


def members(tree):
    out = []
    for line in open(os.path.join(tree, 'pubspec.yaml')):
        m = re.match(r'^  - (\S+)$', line)
        if m:
            out.append(m.group(1))
    return out


pkgs = pk or members(co)
n = {'EQUAL': 0, 'DIFFER': 0, 'MISSING': 0, 'EXTRA': 0}
for p in pkgs:
    r = {f for f in files(os.path.join(ref, p)) if is_gen(f)} if os.path.isdir(os.path.join(ref, p)) else set()
    c = {f for f in files(os.path.join(co, p)) if is_gen(f)}
    for f in sorted(r | c):
        if f not in c:
            k = 'MISSING'
        elif f not in r:
            k = 'EXTRA'
        else:
            a = open(os.path.join(ref, p, f), 'rb').read()
            b = open(os.path.join(co, p, f), 'rb').read()
            k = 'EQUAL' if a == b else 'DIFFER'
        n[k] += 1
        h = hashlib.sha256(open(os.path.join(ref if k == 'MISSING' else co, p, f), 'rb').read()).hexdigest()[:16]
        print('%-7s %s/%s %s' % (k, p, f, h))
print('SUMMARY', ' '.join('%s=%d' % kv for kv in n.items()))
sys.exit(0 if n['DIFFER'] == n['MISSING'] == n['EXTRA'] == 0 else 1)

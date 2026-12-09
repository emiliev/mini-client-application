"""JUnit cases from EVERY bazel-out/*/testlogs directory (T-0091 D2): pure-Dart tests write theirs
under another configuration than Flutter tests.

usage: python3 -I junit_reader.py <bazel output_path> <test-targets.txt>  > cases  2> per-directory summary
"""
import glob
import os
import sys
import xml.etree.ElementTree as ET

out_path, targets_file = sys.argv[1], sys.argv[2]
targets = set(l.strip() for l in open(targets_file) if l.strip())
rows, per_target, dirs = [], {}, {}
for root in sorted(glob.glob(os.path.join(out_path, '*', 'testlogs'))):
    cfg = os.path.basename(os.path.dirname(root))
    for d, _, fs in os.walk(root):
        if 'test.xml' not in fs:
            continue
        rel = os.path.relpath(d, root).replace(os.sep, '/')
        pkg, _, name = rel.rpartition('/')
        target = '//%s:%s' % (pkg, name)
        if target not in targets:
            continue
        per_target[target] = per_target.get(target, 0) + 1
        dirs[cfg] = dirs.get(cfg, 0) + 1
        for c in ET.parse(os.path.join(d, 'test.xml')).iter('testcase'):
            st = 'skipped' if c.find('skipped') is not None else (
                'failed' if (c.find('failure') is not None or c.find('error') is not None) else 'ok')
            rows.append('%s\t%s\t%s' % (target, c.get('name'), st))
for r in sorted(rows):
    print(r)
for cfg, n in sorted(dirs.items()):
    print('testlogs %s: %d target(s)' % (cfg, n), file=sys.stderr)
missing = sorted(targets - set(per_target))
dup = sorted(t for t, n in per_target.items() if n > 1)
print('targets with a test.xml: %d of %d; without: %d; in more than one testlogs dir: %d'
      % (len(per_target), len(targets), len(missing), len(dup)), file=sys.stderr)
for t in missing[:20] + dup[:20]:
    print('  check: %s' % t, file=sys.stderr)

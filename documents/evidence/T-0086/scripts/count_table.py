"""Markdown table of actions per mnemonic, base vs after, from aquery summaries.
usage: count_table.py <base dir> <after dir>   (each with B1.txt .. B4.txt)"""
import os, re, sys


def parse(path):
    total, mn, on = None, {}, False
    for line in open(path):
        m = re.match(r'^(\d+) total actions', line)
        if m:
            total = int(m.group(1))
        if line.startswith('Mnemonics:'):
            on = True
            continue
        if on:
            m = re.match(r'^\s+(\S+): (\d+)$', line)
            if m:
                mn[m.group(1)] = int(m.group(2))
            elif line.strip() == '':
                on = False
    return total, mn


GEN = {'DartCodegen', 'DartAggregateCodegen', 'DartSqlCodegen', 'FlutterGenL10n'}
base, after = sys.argv[1], sys.argv[2]
for b in ['B1', 'B2', 'B3', 'B4']:
    tb, mb = parse(os.path.join(base, b + '.txt'))
    ta, ma = parse(os.path.join(after, b + '.txt'))
    print('### %s: %d -> %d actions (%+d)\n' % (b, tb, ta, ta - tb))
    print('| Mnemonic | before | after | change |')
    print('|---|---:|---:|---:|')
    for k in sorted(set(mb) | set(ma), key=lambda k: -max(mb.get(k, 0), ma.get(k, 0))):
        x, y = mb.get(k, 0), ma.get(k, 0)
        star = ' (generator)' if k in GEN else ''
        print('| %s%s | %d | %d | %+d |' % (k, star, x, y, y - x))
    left = sorted(k for k in GEN if ma.get(k))
    print('\nGenerator mnemonics left after: %s\n' % (', '.join(left) or 'none'))

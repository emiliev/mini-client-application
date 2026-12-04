"""T-0091-AC3: every first-party flutter_library lists its OWN package's pubspec.yaml in `data`.

Reads `bazel query --output=build 'kind("flutter_library rule", //...)'` on stdin and checks, for each
library in a package that has a pubspec.yaml, that `data` holds exactly `//<pkg>:pubspec.yaml`. A
library that lists another package's pubspec, or none, fails, naming the target. Libraries in a
package without a pubspec.yaml are skipped (nothing for the asset tool to read).

    bazel query --output=build 'kind("flutter_library rule", //...)' \
      | python3 -I tool/checks/lib/library_pubspec_data.py <repo root>

Prints one line per checked library (OK / MISSING / WRONG) and a summary; exit 0 when every
checked library is OK and at least one was checked, else 1.
"""
import os
import re
import sys

RULE = re.compile(r'^flutter_library\(\n(.*?)^\)\n', re.S | re.M)
ATTR = re.compile(r'^  (name|generator_location|data) = (.*),$', re.M)
LABEL = re.compile(r'"([^"]+)"')


def libraries(text):
    """(package, name, [data labels]) for every flutter_library block of `--output=build` text."""
    for m in RULE.finditer(text):
        attrs = {k: v for k, v in ATTR.findall(m.group(1))}
        name = LABEL.findall(attrs.get('name', ''))
        loc = LABEL.findall(attrs.get('generator_location', ''))
        if not name or not loc:
            continue
        pkg = os.path.dirname(loc[0].split(':', 1)[0])
        yield pkg, name[0], LABEL.findall(attrs.get('data', ''))


def verdicts(text, has_pubspec):
    """(target, verdict, detail) per checked library; `has_pubspec(pkg)` says whether to check it."""
    for pkg, name, data in libraries(text):
        if not has_pubspec(pkg):
            continue
        target = '//%s:%s' % (pkg, name)
        own = '//%s:pubspec.yaml' % pkg
        others = [d for d in data if d.endswith(':pubspec.yaml') and d != own]
        if own in data:
            yield target, 'OK', ''
        elif others:
            yield target, 'WRONG', 'lists %s, not its own %s' % (', '.join(others), own)
        else:
            yield target, 'MISSING', 'no %s in data' % own


def main():
    root = sys.argv[1]
    rows = list(verdicts(sys.stdin.read(), lambda pkg: os.path.isfile(os.path.join(root, pkg, 'pubspec.yaml'))))
    bad = [r for r in rows if r[1] != 'OK']
    for target, verdict, detail in sorted(rows):
        print('%-8s %s%s' % (verdict, target, ('  (' + detail + ')') if detail else ''))
    print('checked %d flutter_library target(s) in packages with a pubspec.yaml; %d without their own '
          'pubspec.yaml in data' % (len(rows), len(bad)))
    return 0 if rows and not bad else 1


if __name__ == '__main__':
    sys.exit(main())

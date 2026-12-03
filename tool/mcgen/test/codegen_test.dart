// T-0086 review round: `mcgen gen` runs tool/gen.sh for every module of the
// call that is not ejected, also when its write plan is clean, so a module
// whose generated code an earlier run failed to write gets it on the rerun.

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/support.dart';

const _probe = 'feature/zz_probe/zz_ld_probe';

void main() {
  test('T-0086-AC1_codegen_rerun: a codegen failure, then a fixed rerun of a '
      'clean module, runs tool/gen.sh again', () {
    final root = tempRoot('codegen-rerun');
    addTearDown(() => root.deleteSync(recursive: true));
    for (final d in Directory(p.join(repoRoot, 'utility')).listSync()) {
      final pubspec = File(p.join(d.path, 'pubspec.yaml'));
      if (pubspec.existsSync()) {
        writeFile(
          root,
          'utility/${p.basename(d.path)}/pubspec.yaml',
          pubspec.readAsStringSync(),
        );
      }
    }
    writeFile(
      root,
      '$_probe/mcgen.yaml',
      readFixture('zz_ld_probe/mcgen.yaml'),
    );
    // A stand-in tool/gen.sh: logs its arguments, fails while `fail` exists.
    final log = File(p.join(root.path, 'gen.log'));
    final fail = File(p.join(root.path, 'fail'))..writeAsStringSync('');
    writeFile(root, 'tool/gen.sh', '''
#!/bin/bash
echo "\$*" >> "${log.path}"
if [ -e "${fail.path}" ]; then echo "generator failed" >&2; exit 1; fi
echo "GEN \$*: wrote 1"
''');
    Process.runSync('chmod', ['+x', p.join(root.path, 'tool', 'gen.sh')]);

    final first = mcgen([
      'gen',
      '--no-analyze',
      '--root',
      root.path,
      'zz_ld_probe',
    ]);
    expect(first.code, 1, reason: '$first');
    expect(first.err, contains('tool/gen.sh $_probe failed'));

    fail.deleteSync();
    final again = mcgen([
      'gen',
      '--no-analyze',
      '--root',
      root.path,
      'zz_ld_probe',
    ]);
    expect(again.code, 0, reason: '$again');
    expect(again.out, contains('$_probe: no changes'));
    expect(again.out, contains('GEN $_probe: wrote 1'));
    expect(log.readAsLinesSync(), [_probe, _probe]);

    // --no-codegen and --check never run it.
    mcgen([
      'gen',
      '--no-analyze',
      '--no-codegen',
      '--root',
      root.path,
      'zz_ld_probe',
    ]);
    mcgen(['gen', '--check', '--root', root.path, 'zz_ld_probe']);
    expect(log.readAsLinesSync(), hasLength(2));
  });
}

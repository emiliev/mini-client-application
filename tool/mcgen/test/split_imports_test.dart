import 'dart:io';

import 'package:mcgen/src/core/split_imports.dart';
import 'package:mcgen/src/core/split_libraries.dart';
import 'package:mcgen/src/emit/common/barrel_scan.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/support.dart';

/// T-0094 OPT 3: imports of the split test libraries' barrels become imports
/// of the libraries a file uses.
void main() {
  late Directory tmp;
  late Directory root;
  late SplitImports split;

  void write(String rel, String text) => File(p.join(root.path, rel))
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(text);

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('mc-split-');
    // A hidden directory above the root, as a worktree under `.claude/` has.
    root = Directory(p.join(tmp.path, '.claude', 'repo'))
      ..createSync(recursive: true);
    write('utility/mc_test_steps/lib/mc_test_steps.dart', "export 'x';\n");
    write(
      'utility/mc_test_steps/lib/interaction/i_tap.dart',
      'Future<void> iTap(Object t, String s) async {}\n',
    );
    write(
      'utility/mc_test_steps/lib/interaction/i_tap_twice.dart',
      'Future<void> iTapTwice(Object t) async {}\n',
    );
    write('utility/mc_test_steps/lib/data_table.dart', 'class DataTable {}\n');
    write('utility/mc_test_steps/lib/src/helper.dart', 'void helper() {}\n');
    write('utility/mc_test_utils/lib/mc_test_utils.dart', "export 'x';\n");
    write(
      'utility/mc_test_utils/lib/session.dart',
      'void mcTestWidgets(String d, Object b) {}\nfinal class McTestSession {}\n'
          // A private variable: its type is no name the library exports.
          'final Map<String, int> _sets = {};\n',
    );
    write(
      'utility/mc_test_utils/lib/init_flow.dart',
      'Future<void> initFlow(Object t) async {}\n',
    );
    split = SplitImports.scan(root.path);
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  test('T-0094-AC5: the split-library table covers each barrel\'s whole '
      'export closure', () {
    // A name the barrel exports but no table library declares would be lost
    // when its import is rewritten.
    for (final pkg in splitPackages) {
      final barrel = p.join(repoRoot, pkg.dir, 'lib', '${pkg.name}.dart');
      final inTable = {
        for (final names in splitLibraries[pkg.barrel]!.values) ...names,
      };
      expect(
        exportedNames(barrel, repoRoot).difference(inTable),
        isEmpty,
        reason:
            '${pkg.barrel} exports names no library in '
            'split_libraries.dart declares',
      );
    }
  });

  test('T-0094-AC5: the split-library table is the libraries on disk', () {
    final onDisk = SplitImports.scan(repoRoot).libraries;
    expect(onDisk.keys.toSet(), splitLibraries.keys.toSet());
    for (final barrel in onDisk.keys) {
      expect(
        onDisk[barrel],
        splitLibraries[barrel],
        reason:
            'tool/mcgen/lib/src/core/split_libraries.dart is stale for '
            '$barrel: list every public library and the names it exports',
      );
    }
  });

  test('T-0094-AC5: the public libraries of each split package, not lib/src '
      'or the barrel', () {
    expect(split.libraries.keys, [
      'package:mc_test_steps/mc_test_steps.dart',
      'package:mc_test_utils/mc_test_utils.dart',
    ]);
    expect(
      split
          .libraries['package:mc_test_utils/mc_test_utils.dart']!['package:mc_test_utils/session.dart'],
      {'mcTestWidgets', 'McTestSession'},
    );
    expect(
      split.libraries['package:mc_test_steps/mc_test_steps.dart']!.keys.toList()
        ..sort(),
      [
        'package:mc_test_steps/data_table.dart',
        'package:mc_test_steps/interaction/i_tap.dart',
        'package:mc_test_steps/interaction/i_tap_twice.dart',
      ],
    );
  });

  test('T-0094-AC5: a barrel import becomes the libraries the code uses, in '
      'its place and sorted; names in comments and strings do not count', () {
    const before = '''
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';
import 'package:mc_test_utils/mc_test_utils.dart';
import 'package:mocktail/mocktail.dart';

// initFlow is not called here.
void main() {
  mcTestWidgets('iTapTwice in a name', (t) async {
    await iTap(t, '\${McTestSession}');
  });
}
''';
    expect(split.rewrite(before), '''
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mocktail/mocktail.dart';

// initFlow is not called here.
void main() {
  mcTestWidgets('iTapTwice in a name', (t) async {
    await iTap(t, '\${McTestSession}');
  });
}
''');
  });

  test('T-0094-AC5: comments and strings are scanned in one pass: a // or '
      '/* inside a string does not hide the code after it', () {
    expect(
      codeOf("final g = 'test/**/*.dart'; initFlow(t);"),
      "final g = ''; initFlow(t);",
    );
    expect(
      codeOf("final u = 'https://x'; mcTestWidgets();"),
      "final u = ''; mcTestWidgets();",
    );
    expect(codeOf("// don't\nmcSettle();"), ' \nmcSettle();');
    expect(codeOf('/* a /* nested */ c */ initFlow();'), '  initFlow();');
    expect(
      codeOf("r'\$initFlow //x' mcSettle(); \"\"\"a // \${initFlow} b\"\"\" z"),
      "'' mcSettle(); '' initFlow z",
    );
    expect(codeOf("'''x\n'y' // \$mcSettle\n''' q"), "'' mcSettle q");
    expect(codeOf("'a\${f('}')}b' tail"), "'' f('') tail");
  });

  test('T-0094-AC5: a library used only after a string with // or /* is '
      'still imported', () {
    const before = '''
import 'package:mc_test_utils/mc_test_utils.dart';

final glob = 'test/**/*.dart';
void main() => initFlow(1);
''';
    expect(
      split.rewrite(before),
      startsWith("import 'package:mc_test_utils/init_flow.dart';\n"),
    );
  });

  test('T-0094-AC5: a prefixed import keeps its prefix; an unused barrel and '
      'other imports stay', () {
    const before = '''
import 'package:mc_test_steps/mc_test_steps.dart' as bdd;
import 'package:mc_test_utils/mc_test_utils.dart';

final t = bdd.DataTable();
''';
    expect(split.rewrite(before), '''
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_utils/mc_test_utils.dart';

final t = bdd.DataTable();
''');
  });

  test('T-0094-AC5: split-imports --check lists the files to change and '
      'leaves them; without --check it writes them', () {
    write(
      'feature/f/test/a_test.dart',
      "import 'package:mc_test_utils/mc_test_utils.dart';\n\n"
          'void main() => initFlow(1);\n',
    );
    write(
      'feature/f/.dart_tool/x.dart',
      "import 'package:mc_test_utils/mc_test_utils.dart';\n\n"
          'void main() => initFlow(1);\n',
    );
    write(
      'feature/f/test/feature/f_test.dart',
      "import 'package:mc_test_utils/mc_test_utils.dart';\n\n"
          'void main() => initFlow(1);\n',
    );
    final out = StringBuffer();
    final err = StringBuffer();
    final args = ['--root', root.path, p.join(root.path, 'feature')];
    expect(
      runSplitImports(['--check', ...args], out: out, err: err, cwd: root.path),
      1,
    );
    expect(out.toString(), 'feature/f/test/a_test.dart\n');
    expect(
      runSplitImports(args, out: StringBuffer(), err: err, cwd: root.path),
      0,
    );
    expect(
      File(p.join(root.path, 'feature/f/test/a_test.dart')).readAsStringSync(),
      startsWith("import 'package:mc_test_utils/init_flow.dart';\n"),
    );
    // The generated BDD test is tool/gen.sh's.
    expect(
      File(
        p.join(root.path, 'feature/f/test/feature/f_test.dart'),
      ).readAsStringSync(),
      startsWith("import 'package:mc_test_utils/mc_test_utils.dart';\n"),
    );
  });
}

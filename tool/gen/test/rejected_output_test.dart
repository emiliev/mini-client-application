// T-0086 review round: a generator output the patterns do not place is a
// failure naming it, never silently dropped. Runs the real injectable
// toolchain of this checkout (tool/build_runner_overlay/injectable, which
// tool/gen.sh resolves), so it takes as long as one build_runner run.
@Timeout(Duration(minutes: 5))
library;

import 'dart:convert';
import 'dart:io';

import 'package:mc_gen/src/gen.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

final _repo = p.normalize(p.join(Directory.current.path, '..', '..'));

void main() {
  final toolchain = p.join(
    _repo,
    'tool/build_runner_overlay/injectable/.dart_tool/package_config.json',
  );
  final rootConfig = p.join(_repo, '.dart_tool/package_config.json');
  final skip = !File(toolchain).existsSync() || !File(rootConfig).existsSync()
      ? 'needs the checkout resolved (run tool/gen.sh once)'
      : null;

  test(
    'T-0086-AC1_rejected_output: an @InjectableInit outside lib/src/di/ fails, naming its .config.dart',
    () async {
      final root = Directory.systemTemp.createTempSync('mc-gen-rejected-');
      addTearDown(() => root.deleteSync(recursive: true));
      void write(String rel, String text) => File(p.join(root.path, rel))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(text);
      void copy(String rel) => write(
        rel,
        File(p.join(_repo, rel)).readAsStringSync(),
      );
      write('pubspec.yaml', 'name: ws\nworkspace:\n  - pkg/di\n');
      copy(
        'tool/build_runner_overlay/injectable/.dart_tool/package_config.json',
      );
      copy(
        'tool/build_runner_overlay/injectable/.dart_tool/package_graph.json',
      );
      write(
        'pkg/di/pubspec.yaml',
        'name: di\nresolution: workspace\nenvironment:\n  sdk: ^3.13.0\n'
            'dependencies:\n  get_it: any\n  injectable: any\n',
      );
      write('pkg/di/lib/src/app/di.dart', '''
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';

@InjectableInit()
void configure(GetIt getIt) => getIt.init();

@injectable
class Clock {}
''');
      // The root resolution without the checkout's own packages (they are
      // not in this tree); last, so it is newer than every pubspec.
      final cfg = jsonDecode(
        File(rootConfig).readAsStringSync(),
      ) as Map<String, Object?>;
      final hosted = [
        for (final e in (cfg['packages']! as List).cast<Map<String, Object?>>())
          if ('${e['rootUri']}'.startsWith('file:')) e,
      ];
      final names = {for (final e in hosted) e['name']};
      final graph = jsonDecode(
        File(p.join(_repo, '.dart_tool/package_graph.json')).readAsStringSync(),
      ) as Map<String, Object?>;
      write(
        '.dart_tool/package_graph.json',
        jsonEncode({
          ...graph,
          'roots': <Object>[],
          'packages': [
            for (final e
                in (graph['packages']! as List).cast<Map<String, Object?>>())
              if (names.contains(e['name'])) e,
          ],
        }),
      );
      write(
        '.dart_tool/package_config.json',
        jsonEncode({...cfg, 'packages': hosted}),
      );
      File(p.join(root.path, '.dart_tool/package_config.json'))
          .setLastModifiedSync(DateTime.now().add(const Duration(hours: 1)));
      final errors = StringBuffer();
      final code = await runGen(
        GenOptions(
          root: root.path,
          dart: Platform.resolvedExecutable,
          flutter: 'unused',
          packages: const ['pkg/di'],
        ),
        log: _Null(),
        errors: _Buf(errors),
      );
      expect(code, 1);
      expect(
        '$errors',
        allOf(
          contains('lib/src/app/di.config.dart'),
          contains('outside the generated-file patterns'),
        ),
      );
      expect(
        File(p.join(root.path, 'pkg/di/lib/src/app/di.config.dart'))
            .existsSync(),
        isFalse,
      );
    },
    skip: skip,
  );
}

class _Buf implements IOSink {
  _Buf(this.b);
  final StringBuffer b;
  @override
  void writeln([Object? o = '']) => b.writeln(o);
  @override
  void write(Object? o) => b.write(o);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Null extends _Buf {
  _Null() : super(StringBuffer());
}

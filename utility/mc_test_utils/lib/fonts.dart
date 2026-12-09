/// The bundled fonts for tests: Inter and the Material icons, registered with
/// the engine (T-0094 OPT 3: moved out of `golden.dart`, so a test that only
/// starts a session does not depend on the golden harness).
///
/// Test-only (`testonly = True`): production packages must not depend on it.
library;

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';

/// Bazel `data` label every golden-testing package must list.
const String mcFontsDataLabel = '//utility/mc_ds_theme:fonts';

/// The family name the harness registers Inter under. It is the name the
/// app resolves for `McTypeScale` styles (`packages/mc_ds_theme/Inter`).
const String mcRegisteredFontFamily = mcResolvedFontFamily;

const _fontFiles = [
  'Inter-Regular.ttf',
  'Inter-Medium.ttf',
  'Inter-SemiBold.ttf',
  'Inter-Bold.ttf',
];

const _fontsRelDir = 'utility/mc_ds_theme/assets/fonts';

bool _fontsLoaded = false;

/// Directories that may hold the font files, in order of preference:
/// Bazel runfiles (cwd is the runfiles workspace root, `TEST_SRCDIR` is set)
/// then a plain `flutter test` run from a package or the repo root.
List<String> _candidateDirs() => [
  if (Platform.environment['TEST_SRCDIR'] case final src?)
    '$src/${Platform.environment['TEST_WORKSPACE'] ?? '_main'}/$_fontsRelDir',
  _fontsRelDir,
  '../mc_ds_theme/assets/fonts',
  'assets/fonts',
];

/// Where the SDK's MaterialIcons font may be: an explicit override, the
/// Bazel runfiles (any top-level repo dir ending in `flutter_material_fonts`,
/// so the canonical repo name is not hard-coded), or the Flutter SDK.
List<String> _materialIconsCandidates() {
  const file = 'MaterialIcons-Regular.otf';
  final env = Platform.environment;
  final src = env['TEST_SRCDIR'];
  return [
    if (env['MC_MATERIAL_ICONS'] case final override?) override,
    if (src != null && Directory(src).existsSync())
      for (final e in Directory(src).listSync())
        if (e.path.endsWith('flutter_material_fonts'))
          '${e.path}/material-fonts/$file',
    if (env['FLUTTER_ROOT'] case final root?)
      '$root/bin/cache/artifacts/material_fonts/$file',
  ];
}

/// Registers the bundled Inter family with the engine. Needed because the
/// tester runs with asset fonts disabled and would otherwise draw Ahem boxes
/// (F-0004 gotcha 1).
Future<void> mcLoadFonts() async {
  if (_fontsLoaded) {
    return;
  }
  final dir = _candidateDirs().firstWhere(
    (d) => File('$d/${_fontFiles.first}').existsSync(),
    orElse: () => throw StateError(
      'Inter fonts not found. Tried: ${_candidateDirs()} (cwd ${Directory.current.path}). '
      'Add $mcFontsDataLabel to the test target `data`.',
    ),
  );
  final loader = FontLoader(mcRegisteredFontFamily);
  for (final f in _fontFiles) {
    final bytes = File('$dir/$f').readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();

  // Icons: without this every Icon draws as an empty box.
  final icons = _materialIconsCandidates().where((f) => File(f).existsSync());
  if (icons.isEmpty) {
    throw StateError(
      'MaterialIcons font not found. Tried: ${_materialIconsCandidates()}',
    );
  }
  final iconLoader = FontLoader('MaterialIcons')
    ..addFont(
      Future.value(ByteData.sublistView(File(icons.first).readAsBytesSync())),
    );
  await iconLoader.load();
  _fontsLoaded = true;
}

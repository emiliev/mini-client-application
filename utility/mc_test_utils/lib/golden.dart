/// Golden-test harness: real fonts, iOS platform, theme x text-scale matrix.
///
/// Test-only (`testonly = True`): production packages must not depend on it.
/// Moved here from `mc_ds_testing` (P-033, T-0026), which re-exports it.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_ds_theme/mc_ds_theme.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/fonts.dart';

/// Wraps [child] in a themed, iOS-platform [MaterialApp] at [textScale].
Widget mcGoldenApp({
  required Widget child,
  McThemeVariant variant = McThemeVariant.light,
  double textScale = 1.0,
  AssetBundle? bundle,
}) {
  final theme = McTheme.of(variant).copyWith(platform: TargetPlatform.iOS);
  final app = MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: theme,
    builder: (context, app) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScale),
        highContrast:
            variant == McThemeVariant.highContrast ||
            variant == McThemeVariant.highContrastDark,
      ),
      child: app!,
    ),
    home: Scaffold(
      body: Align(alignment: Alignment.topCenter, child: child),
    ),
  );
  return bundle == null ? app : DefaultAssetBundle(bundle: bundle, child: app);
}

/// Sets a [width] x [height] logical surface at 2x and resets it afterwards.
void mcSetSurface(WidgetTester tester, double width, double height) {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = Size(width * 2, height * 2);
  addTearDown(tester.view.reset);
}

/// Registers one golden test per theme variant x text scale (1.0 and 2.0).
///
/// Test names carry [acId] for ADR-0006 traceability. Goldens are read from
/// `goldens/<component>.<variant>.x<scale>.png` next to the test file, which
/// under Bazel must be listed in `data`.
///
/// The test binding draws shadows as hard black outlines. Pass
/// [realShadows] for a golden of a surface with elevation (sheets, menus,
/// toasts): the shadows are then blurred as in the app. The flag is restored
/// before the binding checks its invariants. The default leaves every
/// existing golden as it was.
///
/// To draw fixture art, pass [assetBundle] (a [McFixtureAssetBundle]) and the
/// asset keys in [precache]; they are decoded before the first frame, so the
/// golden shows the pictures, not placeholders.
void mcGoldenMatrix({
  required String acId,
  required String component,
  required Widget Function(BuildContext context) builder,
  double width = 375,
  double height = 480,
  double heightAtScale2 = 800,
  Duration settle = Duration.zero,
  AssetBundle? assetBundle,
  Iterable<String> precache = const [],
  bool realShadows = false,
}) {
  for (final variant in McThemeVariant.values) {
    for (final scale in const [1.0, 2.0]) {
      final label = 'x${scale.toStringAsFixed(0)}';
      testWidgets('$acId $component golden ${variant.name} $label', (
        tester,
      ) async {
        await mcLoadFonts();
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        debugDisableShadows = !realShadows;
        try {
          mcSetSurface(tester, width, scale > 1 ? heightAtScale2 : height);
          if (precache.isNotEmpty) {
            await mcPrecacheFixtureImages(tester, assetBundle!, precache);
          }
          await tester.pumpWidget(
            mcGoldenApp(
              variant: variant,
              textScale: scale,
              bundle: assetBundle,
              child: Builder(builder: builder),
            ),
          );
          await tester.pump();
          // A fixed fake-clock advance gives animations a deterministic frame.
          if (settle > Duration.zero) {
            await tester.pump(settle);
          }
          expect(tester.takeException(), isNull);
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('goldens/$component.${variant.name}.$label.png'),
          );
        } finally {
          debugDisableShadows = true;
          debugDefaultTargetPlatformOverride = null;
        }
      });
    }
  }
}

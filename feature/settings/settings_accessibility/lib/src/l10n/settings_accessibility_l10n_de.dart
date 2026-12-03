// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_accessibility_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SettingsAccessibilityL10nDe extends SettingsAccessibilityL10n {
  SettingsAccessibilityL10nDe([String locale = 'de']) : super(locale);

  @override
  String get settingsAccessibilityTitle => 'Barrierefreiheit';

  @override
  String get settingsAccessibilityDensityHeader => 'Dichte';

  @override
  String get settingsAccessibilityDensityComfortable => 'Großzügig';

  @override
  String get settingsAccessibilityDensityCompact => 'Kompakt';

  @override
  String get settingsAccessibilityReduceMotionHeader => 'Bewegung';

  @override
  String get settingsAccessibilityReduceMotion => 'Bewegung reduzieren';
}

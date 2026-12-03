// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_accessibility_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SettingsAccessibilityL10nEn extends SettingsAccessibilityL10n {
  SettingsAccessibilityL10nEn([String locale = 'en']) : super(locale);

  @override
  String get settingsAccessibilityTitle => 'Accessibility';

  @override
  String get settingsAccessibilityDensityHeader => 'Density';

  @override
  String get settingsAccessibilityDensityComfortable => 'Comfortable';

  @override
  String get settingsAccessibilityDensityCompact => 'Compact';

  @override
  String get settingsAccessibilityReduceMotionHeader => 'Motion';

  @override
  String get settingsAccessibilityReduceMotion => 'Reduce motion';
}

/// The translations for English (`en_XA`).
class SettingsAccessibilityL10nEnXa extends SettingsAccessibilityL10nEn {
  SettingsAccessibilityL10nEnXa(): super('en_XA');

  @override
  String get settingsAccessibilityTitle => '[Àççéššíƀíļíţý ~~~~~~]';

  @override
  String get settingsAccessibilityDensityHeader => '[Ðéñšíţý ~~~]';

  @override
  String get settingsAccessibilityDensityComfortable => '[Çóɱfóŕţàƀļé ~~~~~]';

  @override
  String get settingsAccessibilityDensityCompact => '[Çóɱþàçţ ~~~]';

  @override
  String get settingsAccessibilityReduceMotionHeader => '[Móţíóñ ~~~]';

  @override
  String get settingsAccessibilityReduceMotion => '[Réðúçé ɱóţíóñ ~~~~~~]';
}

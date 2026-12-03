// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_home_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SettingsHomeL10nDe extends SettingsHomeL10n {
  SettingsHomeL10nDe([String locale = 'de']) : super(locale);

  @override
  String get settingsHomeTitle => 'Einstellungen';

  @override
  String get settingsHomeAccountHeader => 'Konto';

  @override
  String get settingsHomeNotSignedIn => 'Nicht angemeldet';

  @override
  String settingsHomeSignedInAs(String name) {
    return 'Angemeldet als $name';
  }

  @override
  String get settingsHomeSignIn => 'Anmelden';

  @override
  String get settingsHomeSignOut => 'Abmelden';

  @override
  String get settingsHomeAppearance => 'Darstellung';

  @override
  String get settingsHomeThemeSystem => 'System';

  @override
  String get settingsHomeThemeLight => 'Hell';

  @override
  String get settingsHomeThemeDark => 'Dunkel';

  @override
  String get settingsHomeAboutHeader => 'Info';

  @override
  String get settingsHomeAboutVersion => 'Version';

  @override
  String settingsHomeAboutVersionValue(String version, String build) {
    return '$version (Build $build)';
  }

  @override
  String get settingsHomeAboutBuild => 'Build';

  @override
  String get settingsHomeAboutSeed => 'Seed des simulierten Backends';
}

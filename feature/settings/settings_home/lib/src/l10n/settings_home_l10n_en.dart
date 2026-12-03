// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_home_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SettingsHomeL10nEn extends SettingsHomeL10n {
  SettingsHomeL10nEn([String locale = 'en']) : super(locale);

  @override
  String get settingsHomeTitle => 'Settings';

  @override
  String get settingsHomeAccountHeader => 'Account';

  @override
  String get settingsHomeNotSignedIn => 'Not signed in';

  @override
  String settingsHomeSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get settingsHomeSignIn => 'Sign in';

  @override
  String get settingsHomeSignOut => 'Sign out';

  @override
  String get settingsHomeAppearance => 'Appearance';

  @override
  String get settingsHomeThemeSystem => 'System';

  @override
  String get settingsHomeThemeLight => 'Light';

  @override
  String get settingsHomeThemeDark => 'Dark';

  @override
  String get settingsHomeAboutHeader => 'About';

  @override
  String get settingsHomeAboutVersion => 'Version';

  @override
  String settingsHomeAboutVersionValue(String version, String build) {
    return '$version (build $build)';
  }

  @override
  String get settingsHomeAboutBuild => 'Build';

  @override
  String get settingsHomeAboutSeed => 'Mocked backend seed';
}

/// The translations for English (`en_XA`).
class SettingsHomeL10nEnXa extends SettingsHomeL10nEn {
  SettingsHomeL10nEnXa(): super('en_XA');

  @override
  String get settingsHomeTitle => '[Šéţţíñĝš ~~~]';

  @override
  String get settingsHomeAccountHeader => '[Àççóúñţ ~~~]';

  @override
  String get settingsHomeNotSignedIn => '[Ńóţ šíĝñéð íñ ~~~~~]';

  @override
  String settingsHomeSignedInAs(String name) {
    return '[Šíĝñéð íñ àš $name ~~~~~]';
  }

  @override
  String get settingsHomeSignIn => '[Šíĝñ íñ ~~~]';

  @override
  String get settingsHomeSignOut => '[Šíĝñ óúţ ~~~]';

  @override
  String get settingsHomeAppearance => '[Àþþéàŕàñçé ~~~~]';

  @override
  String get settingsHomeThemeSystem => '[Šýšţéɱ ~~]';

  @override
  String get settingsHomeThemeLight => '[Ļíĝĥţ ~~]';

  @override
  String get settingsHomeThemeDark => '[Ðàŕķ ~~]';

  @override
  String get settingsHomeAboutHeader => '[Àƀóúţ ~~]';

  @override
  String get settingsHomeAboutVersion => '[Ṽéŕšíóñ ~~~]';

  @override
  String settingsHomeAboutVersionValue(String version, String build) {
    return '[$version (ƀúíļð $build) ~~~~]';
  }

  @override
  String get settingsHomeAboutBuild => '[Ɓúíļð ~~]';

  @override
  String get settingsHomeAboutSeed => '[Ṁóçķéð ƀàçķéñð šééð ~~~~~~~~]';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_language_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SettingsLanguageL10nEn extends SettingsLanguageL10n {
  SettingsLanguageL10nEn([String locale = 'en']) : super(locale);

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsLanguageRowEnglish => 'English';

  @override
  String get settingsLanguageRowGerman => 'German';
}

/// The translations for English (`en_XA`).
class SettingsLanguageL10nEnXa extends SettingsLanguageL10nEn {
  SettingsLanguageL10nEnXa(): super('en_XA');

  @override
  String get settingsLanguageTitle => '[Ļàñĝúàĝé ~~~~]';

  @override
  String get settingsLanguageRowEnglish => '[Éñĝļíšĥ ~~~]';

  @override
  String get settingsLanguageRowGerman => '[Ĝéŕɱàñ ~~~]';
}

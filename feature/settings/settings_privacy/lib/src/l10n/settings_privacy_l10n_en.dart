// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_privacy_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SettingsPrivacyL10nEn extends SettingsPrivacyL10n {
  SettingsPrivacyL10nEn([String locale = 'en']) : super(locale);

  @override
  String get settingsPrivacyTitle => 'Privacy';

  @override
  String get settingsPrivacyRowConsent => 'Analytics consent';

  @override
  String get settingsPrivacyRowExport => 'Export my data';

  @override
  String get settingsPrivacyRowDeletion => 'Delete my account';
}

/// The translations for English (`en_XA`).
class SettingsPrivacyL10nEnXa extends SettingsPrivacyL10nEn {
  SettingsPrivacyL10nEnXa(): super('en_XA');

  @override
  String get settingsPrivacyTitle => '[Pŕíṽàçý ~~~]';

  @override
  String get settingsPrivacyRowConsent => '[Àñàļýţíçš çóñšéñţ ~~~~~~~]';

  @override
  String get settingsPrivacyRowExport => '[Éẋþóŕţ ɱý ðàţà ~~~~~~]';

  @override
  String get settingsPrivacyRowDeletion => '[Ðéļéţé ɱý àççóúñţ ~~~~~~~]';
}

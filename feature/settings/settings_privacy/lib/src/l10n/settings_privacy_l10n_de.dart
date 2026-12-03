// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_privacy_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SettingsPrivacyL10nDe extends SettingsPrivacyL10n {
  SettingsPrivacyL10nDe([String locale = 'de']) : super(locale);

  @override
  String get settingsPrivacyTitle => 'Datenschutz';

  @override
  String get settingsPrivacyRowConsent => 'Einwilligung zur Analyse';

  @override
  String get settingsPrivacyRowExport => 'Meine Daten exportieren';

  @override
  String get settingsPrivacyRowDeletion => 'Mein Konto löschen';
}

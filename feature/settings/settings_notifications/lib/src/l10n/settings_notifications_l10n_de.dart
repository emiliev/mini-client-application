// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_notifications_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SettingsNotificationsL10nDe extends SettingsNotificationsL10n {
  SettingsNotificationsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get settingsNotificationsTitle => 'Benachrichtigungen';

  @override
  String get settingsNotificationsRowNewIssues => 'Neue Ausgaben';

  @override
  String get settingsNotificationsRowEvents => 'Ereignis-News';

  @override
  String get settingsNotificationsRowQuietHours => 'Ruhezeiten';
}

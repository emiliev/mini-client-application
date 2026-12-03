// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_notifications_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SettingsNotificationsL10nEn extends SettingsNotificationsL10n {
  SettingsNotificationsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get settingsNotificationsTitle => 'Notifications';

  @override
  String get settingsNotificationsRowNewIssues => 'New issues';

  @override
  String get settingsNotificationsRowEvents => 'Event news';

  @override
  String get settingsNotificationsRowQuietHours => 'Quiet hours';
}

/// The translations for English (`en_XA`).
class SettingsNotificationsL10nEnXa extends SettingsNotificationsL10nEn {
  SettingsNotificationsL10nEnXa(): super('en_XA');

  @override
  String get settingsNotificationsTitle => '[Ñóţífíçàţíóñš ~~~~~~]';

  @override
  String get settingsNotificationsRowNewIssues => '[Ñéŵ íššúéš ~~~~]';

  @override
  String get settingsNotificationsRowEvents => '[Éṽéñţ ñéŵš ~~~~]';

  @override
  String get settingsNotificationsRowQuietHours => '[Qúíéţ ĥóúŕš ~~~~~]';
}

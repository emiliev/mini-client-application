// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'notifications_inbox_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class NotificationsInboxL10nDe extends NotificationsInboxL10n {
  NotificationsInboxL10nDe([String locale = 'de']) : super(locale);

  @override
  String get notificationsInboxTitle => 'Posteingang';

  @override
  String get notificationsInboxLoading => 'Benachrichtigungen werden geladen';

  @override
  String get notificationsInboxEmptyTitle => 'Noch keine Benachrichtigungen';

  @override
  String get notificationsInboxEmptyMessage => 'Neue Benachrichtigungen erscheinen hier.';

  @override
  String get notificationsInboxErrorTitle => 'Benachrichtigungen konnten nicht geladen werden';

  @override
  String get notificationsInboxLoadMoreFailed => 'Weitere Benachrichtigungen konnten nicht geladen werden.';

  @override
  String get notificationsInboxPreviewOpenDetails => 'Details öffnen';
}

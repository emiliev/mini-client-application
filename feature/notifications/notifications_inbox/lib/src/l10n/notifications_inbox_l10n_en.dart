// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'notifications_inbox_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class NotificationsInboxL10nEn extends NotificationsInboxL10n {
  NotificationsInboxL10nEn([String locale = 'en']) : super(locale);

  @override
  String get notificationsInboxTitle => 'Inbox';

  @override
  String get notificationsInboxLoading => 'Loading alerts';

  @override
  String get notificationsInboxEmptyTitle => 'No alerts yet';

  @override
  String get notificationsInboxEmptyMessage => 'New alerts will show up here.';

  @override
  String get notificationsInboxErrorTitle => 'Alerts could not be loaded';

  @override
  String get notificationsInboxLoadMoreFailed => 'Could not load more alerts.';

  @override
  String get notificationsInboxPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class NotificationsInboxL10nEnXa extends NotificationsInboxL10nEn {
  NotificationsInboxL10nEnXa(): super('en_XA');

  @override
  String get notificationsInboxTitle => '[Íñƀóẋ ~~]';

  @override
  String get notificationsInboxLoading => '[Ļóàðíñĝ àļéŕţš ~~~~~~]';

  @override
  String get notificationsInboxEmptyTitle => '[Ñó àļéŕţš ýéţ ~~~~~~]';

  @override
  String get notificationsInboxEmptyMessage => '[Ñéŵ àļéŕţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get notificationsInboxErrorTitle => '[Àļéŕţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get notificationsInboxLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé àļéŕţš. ~~~~~~~~~~~]';

  @override
  String get notificationsInboxPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}

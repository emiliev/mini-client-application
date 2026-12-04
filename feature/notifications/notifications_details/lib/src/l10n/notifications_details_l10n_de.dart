// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'notifications_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class NotificationsDetailsL10nDe extends NotificationsDetailsL10n {
  NotificationsDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get notificationsDetailsTitle => 'Benachrichtigung';

  @override
  String get notificationsDetailsLoading => 'Benachrichtigung: wird geladen';

  @override
  String get notificationsDetailsErrorTitle => 'Benachrichtigung konnte nicht geladen werden';

  @override
  String get notificationsDetailsNotFoundTitle => 'Benachrichtigung nicht gefunden';

  @override
  String get notificationsDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get notificationsDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get notificationsDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get notificationsDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get notificationsDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

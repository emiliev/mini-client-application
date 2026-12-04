// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'system_status_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SystemStatusL10nDe extends SystemStatusL10n {
  SystemStatusL10nDe([String locale = 'de']) : super(locale);

  @override
  String get systemStatusTitle => 'Systemstatus';

  @override
  String get systemStatusLoading => 'Dienst: wird geladen';

  @override
  String get systemStatusErrorTitle => 'Dienst konnte nicht geladen werden';

  @override
  String get systemStatusNotFoundTitle => 'Dienst nicht gefunden';

  @override
  String get systemStatusNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get systemStatusFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get systemStatusFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get systemStatusFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get systemStatusFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

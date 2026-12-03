// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_timeline_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CharactersTimelineL10nDe extends CharactersTimelineL10n {
  CharactersTimelineL10nDe([String locale = 'de']) : super(locale);

  @override
  String get charactersTimelineTitle => 'Schlüsselmoment';

  @override
  String get charactersTimelineLoading => 'Moment: wird geladen';

  @override
  String get charactersTimelineErrorTitle => 'Moment konnte nicht geladen werden';

  @override
  String get charactersTimelineNotFoundTitle => 'Moment nicht gefunden';

  @override
  String get charactersTimelineNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get charactersTimelineFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get charactersTimelineFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get charactersTimelineFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get charactersTimelineFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoriesDetailsL10nDe extends StoriesDetailsL10n {
  StoriesDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storiesDetailsTitle => 'Geschichte';

  @override
  String get storiesDetailsLoading => 'Geschichte: wird geladen';

  @override
  String get storiesDetailsErrorTitle => 'Geschichte konnte nicht geladen werden';

  @override
  String get storiesDetailsNotFoundTitle => 'Geschichte nicht gefunden';

  @override
  String get storiesDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get storiesDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get storiesDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get storiesDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get storiesDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

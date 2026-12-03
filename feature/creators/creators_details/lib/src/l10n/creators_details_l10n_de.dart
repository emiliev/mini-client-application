// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CreatorsDetailsL10nDe extends CreatorsDetailsL10n {
  CreatorsDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get creatorsDetailsTitle => 'Kreativer';

  @override
  String get creatorsDetailsLoading => 'Kreativer: wird geladen';

  @override
  String get creatorsDetailsErrorTitle => 'Kreativer konnte nicht geladen werden';

  @override
  String get creatorsDetailsNotFoundTitle => 'Kreativer nicht gefunden';

  @override
  String get creatorsDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get creatorsDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get creatorsDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get creatorsDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get creatorsDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

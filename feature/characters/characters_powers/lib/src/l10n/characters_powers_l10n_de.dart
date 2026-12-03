// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_powers_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CharactersPowersL10nDe extends CharactersPowersL10n {
  CharactersPowersL10nDe([String locale = 'de']) : super(locale);

  @override
  String get charactersPowersTitle => 'Kraft';

  @override
  String get charactersPowersLoading => 'Kraft: wird geladen';

  @override
  String get charactersPowersErrorTitle => 'Kraft konnte nicht geladen werden';

  @override
  String get charactersPowersNotFoundTitle => 'Kraft nicht gefunden';

  @override
  String get charactersPowersNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get charactersPowersFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get charactersPowersFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get charactersPowersFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get charactersPowersFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CharacterDetailsL10nDe extends CharacterDetailsL10n {
  CharacterDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get characterDetailsTitle => 'Figur';

  @override
  String get characterDetailsLoading => 'Figur wird geladen';

  @override
  String get characterDetailsErrorTitle => 'Die Figur konnte nicht geladen werden';

  @override
  String get characterDetailsNotFoundTitle => 'Figur nicht gefunden';

  @override
  String get characterDetailsNotFoundMessage => 'Diese Figur gibt es nicht oder nicht mehr.';

  @override
  String characterDetailsPortraitLabel(String name) {
    return 'Porträt von $name';
  }

  @override
  String characterDetailsAliases(String aliases) {
    return 'Auch bekannt als $aliases';
  }

  @override
  String get characterDetailsBio => 'Biografie';

  @override
  String get characterDetailsFacts => 'Angaben';

  @override
  String get characterDetailsFactOrigin => 'Herkunft';

  @override
  String get characterDetailsFactTeam => 'Team';

  @override
  String get characterDetailsFactFirstAppearance => 'Erster Auftritt';

  @override
  String get characterDetailsFactPowers => 'Kräfte';

  @override
  String get characterDetailsStats => 'Kraftwerte';

  @override
  String characterDetailsStatsLabel(String name) {
    return 'Kraftwerte von $name';
  }

  @override
  String get characterDetailsStatsEmpty => 'Keine Werte verfügbar.';

  @override
  String get characterDetailsStatIntelligence => 'Intelligenz';

  @override
  String get characterDetailsStatStrength => 'Stärke';

  @override
  String get characterDetailsStatSpeed => 'Tempo';

  @override
  String get characterDetailsStatDurability => 'Robustheit';

  @override
  String get characterDetailsStatEnergy => 'Energie';

  @override
  String get characterDetailsStatCombat => 'Kampfkraft';

  @override
  String get characterDetailsComics => 'Comics';

  @override
  String get characterDetailsComicsEmpty => 'Noch keine Comics.';

  @override
  String get characterDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get characterDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get characterDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get characterDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}

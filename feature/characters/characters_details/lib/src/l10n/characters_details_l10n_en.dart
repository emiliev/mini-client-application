// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CharacterDetailsL10nEn extends CharacterDetailsL10n {
  CharacterDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get characterDetailsTitle => 'Character';

  @override
  String get characterDetailsLoading => 'Loading the character';

  @override
  String get characterDetailsErrorTitle => 'The character could not be loaded';

  @override
  String get characterDetailsNotFoundTitle => 'Character not found';

  @override
  String get characterDetailsNotFoundMessage => 'This character does not exist or is no longer available.';

  @override
  String characterDetailsPortraitLabel(String name) {
    return 'Portrait of $name';
  }

  @override
  String characterDetailsAliases(String aliases) {
    return 'Also known as $aliases';
  }

  @override
  String get characterDetailsBio => 'Biography';

  @override
  String get characterDetailsFacts => 'Details';

  @override
  String get characterDetailsFactOrigin => 'Origin';

  @override
  String get characterDetailsFactTeam => 'Team';

  @override
  String get characterDetailsFactFirstAppearance => 'First appeared';

  @override
  String get characterDetailsFactPowers => 'Powers';

  @override
  String get characterDetailsStats => 'Power stats';

  @override
  String characterDetailsStatsLabel(String name) {
    return 'Power stats of $name';
  }

  @override
  String get characterDetailsStatsEmpty => 'No stats available.';

  @override
  String get characterDetailsStatIntelligence => 'Intelligence';

  @override
  String get characterDetailsStatStrength => 'Strength';

  @override
  String get characterDetailsStatSpeed => 'Speed';

  @override
  String get characterDetailsStatDurability => 'Durability';

  @override
  String get characterDetailsStatEnergy => 'Energy';

  @override
  String get characterDetailsStatCombat => 'Combat';

  @override
  String get characterDetailsComics => 'Comics';

  @override
  String get characterDetailsComicsEmpty => 'No comics yet.';

  @override
  String get characterDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get characterDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get characterDetailsFavouriteSaveFailed => 'Your favourites could not be updated. Please try again.';

  @override
  String get characterDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class CharacterDetailsL10nEnXa extends CharacterDetailsL10nEn {
  CharacterDetailsL10nEnXa(): super('en_XA');

  @override
  String get characterDetailsTitle => '[Çĥàŕàçţéŕ ~~~~]';

  @override
  String get characterDetailsLoading => '[Ļóàðíñĝ ţĥé çĥàŕàçţéŕ ~~~~~~~~]';

  @override
  String get characterDetailsErrorTitle => '[Ţĥé çĥàŕàçţéŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get characterDetailsNotFoundTitle => '[Çĥàŕàçţéŕ ñóţ ƒóúñð ~~~~~~~~]';

  @override
  String get characterDetailsNotFoundMessage => '[Ţĥíš çĥàŕàçţéŕ ðóéš ñóţ éxíšţ óŕ íš ñó ļóñĝéŕ àvàíļàƀļé. ~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String characterDetailsPortraitLabel(String name) {
    return '[Þóŕţŕàíţ óƒ $name ~~~~~]';
  }

  @override
  String characterDetailsAliases(String aliases) {
    return '[Àļšó ķñóŵñ àš $aliases ~~~~~~]';
  }

  @override
  String get characterDetailsBio => '[Ɓíóĝŕàþĥý ~~~~]';

  @override
  String get characterDetailsFacts => '[Ðéţàíļš ~~~]';

  @override
  String get characterDetailsFactOrigin => '[Óŕíĝíñ ~~]';

  @override
  String get characterDetailsFactTeam => '[Ţéàɱ ~~]';

  @override
  String get characterDetailsFactFirstAppearance => '[Ƒíŕšţ àþþéàŕéð ~~~~~~]';

  @override
  String get characterDetailsFactPowers => '[Þóŵéŕš ~~]';

  @override
  String get characterDetailsStats => '[Þóŵéŕ šţàţš ~~~~]';

  @override
  String characterDetailsStatsLabel(String name) {
    return '[Þóŵéŕ šţàţš óƒ $name ~~~~~~]';
  }

  @override
  String get characterDetailsStatsEmpty => '[Ñó šţàţš àvàíļàƀļé. ~~~~~~~~]';

  @override
  String get characterDetailsStatIntelligence => '[Íñţéļļíĝéñçé ~~~~~]';

  @override
  String get characterDetailsStatStrength => '[Šţŕéñĝţĥ ~~~]';

  @override
  String get characterDetailsStatSpeed => '[Šþééð ~~]';

  @override
  String get characterDetailsStatDurability => '[Ðúŕàƀíļíţý ~~~~]';

  @override
  String get characterDetailsStatEnergy => '[Éñéŕĝý ~~]';

  @override
  String get characterDetailsStatCombat => '[Çóɱƀàţ ~~]';

  @override
  String get characterDetailsComics => '[Çóɱíçš ~~]';

  @override
  String get characterDetailsComicsEmpty => '[Ñó çóɱíçš ýéţ. ~~~~~~]';

  @override
  String get characterDetailsFavouriteAdd => '[Àðð ţó ƒàvóúŕíţéš ~~~~~~~]';

  @override
  String get characterDetailsFavouriteRemove => '[Ŕéɱóvé ƒŕóɱ ƒàvóúŕíţéš ~~~~~~~~~]';

  @override
  String get characterDetailsFavouriteSaveFailed => '[Ýóúŕ ƒàvóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. Þļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get characterDetailsFavouriteLoadFailed => '[Ýóúŕ ƒàvóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
